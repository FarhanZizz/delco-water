// supabase/functions/secure-write/index.ts
//
// This function is the ONLY way the frontend can INSERT, UPDATE, or DELETE data.
// It runs on Supabase's servers, not in the browser, so the service role key
// and the password never reach the client.
//
// Deploy with:
//   supabase functions deploy secure-write
//
// Set secrets with:
//   supabase secrets set APP_PASSWORD=Runa0303*
//   (SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY are auto-injected by Supabase)

import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const ALLOWED_TABLES = [
  "dealers",
  "entries",
  "customers",
  "aminul_sales",
  "baki_entries",
];

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

Deno.serve(async (req) => {
  // Handle CORS preflight
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  try {
    const { table, action, payload, filter, password } = await req.json();

    // ── 1. Check password server-side ──
    const APP_PASSWORD = Deno.env.get("APP_PASSWORD");
    if (!password || password !== APP_PASSWORD) {
      return new Response(
        JSON.stringify({ error: "Unauthorized" }),
        { status: 401, headers: { ...corsHeaders, "Content-Type": "application/json" } },
      );
    }

    // ── 2. Validate table is allowed ──
    if (!ALLOWED_TABLES.includes(table)) {
      return new Response(
        JSON.stringify({ error: "Invalid table" }),
        { status: 400, headers: { ...corsHeaders, "Content-Type": "application/json" } },
      );
    }

    // ── 3. Validate action ──
    if (!["insert", "update", "delete"].includes(action)) {
      return new Response(
        JSON.stringify({ error: "Invalid action" }),
        { status: 400, headers: { ...corsHeaders, "Content-Type": "application/json" } },
      );
    }

    // ── 4. Create Supabase client with SERVICE ROLE key (server-side only) ──
    const supabase = createClient(
      Deno.env.get("SUPABASE_URL")!,
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!,
    );

    let result;

    if (action === "insert") {
      result = await supabase.from(table).insert(payload).select();
    } else if (action === "update") {
      if (!filter || !filter.column || filter.value === undefined) {
        return new Response(
          JSON.stringify({ error: "Update requires a filter { column, value }" }),
          { status: 400, headers: { ...corsHeaders, "Content-Type": "application/json" } },
        );
      }
      result = await supabase.from(table).update(payload).eq(filter.column, filter.value).select();
    } else if (action === "delete") {
      if (!filter || !filter.column || filter.value === undefined) {
        return new Response(
          JSON.stringify({ error: "Delete requires a filter { column, value }" }),
          { status: 400, headers: { ...corsHeaders, "Content-Type": "application/json" } },
        );
      }
      // Support "in" filter for bulk delete (e.g. merged same-day entries)
      if (Array.isArray(filter.value)) {
        result = await supabase.from(table).delete().in(filter.column, filter.value).select();
      } else {
        result = await supabase.from(table).delete().eq(filter.column, filter.value).select();
      }
    }

    if (result.error) {
      return new Response(
        JSON.stringify({ error: result.error.message }),
        { status: 400, headers: { ...corsHeaders, "Content-Type": "application/json" } },
      );
    }

    return new Response(
      JSON.stringify({ data: result.data }),
      { status: 200, headers: { ...corsHeaders, "Content-Type": "application/json" } },
    );

  } catch (e) {
    return new Response(
      JSON.stringify({ error: e.message || "Unknown error" }),
      { status: 500, headers: { ...corsHeaders, "Content-Type": "application/json" } },
    );
  }
});