# 💧 Delco Water — Business Management System

A full-stack business management application built for a small water bottle distribution business in Chattogram, Bangladesh. Designed for daily use by a non-technical business owner, with a companion analytics dashboard for desktop and tablet use.

---

> ## ⚠️ Live Production Application
>
> This is a real application, actively used daily by a real business.
>
> - ✅ Feel free to browse the code, explore the UI, and read the architecture
> - ❌ Please do not attempt to modify, delete, or tamper with existing data
> - ❌ Please do not attempt to bypass the write-access controls
>
> All write operations are gated behind authentication and a server-side Edge Function — see [Security](#security) below for how this is enforced.

---

## Overview

Delco Water replaced a paper ledger system with a lightweight web app that requires no installation, no accounts to manage, and works entirely from a phone browser. It has since grown into a small suite of tools covering sales tracking, customer management, inventory, and analytics — while staying simple enough for a non-technical owner to use unassisted.

---

## Features

### 📱 Mobile App (primary interface)

**Home (`index.html`)**

- Current month's total earnings across all dealers
- Per-dealer breakdown — pieces sold and money earned
- Today's and yesterday's sales at a glance
- Auto-redirects desktop-sized screens to the dashboard

**Dealer Accounts (`dealers.html`)**

- Add/remove dealers with individual per-piece rates
- Daily sales entry, defaults to today's date
- Same-day entries automatically merge in reports
- Monthly report per dealer with per-entry delete

**Customer Directory (`customers.html`)**

- Full CRUD — name, address, phone, price per piece, bottle deposit count
- One-tap call and WhatsApp actions
- Search by name, sorted by price (highest-paying first)
- Live totals for customer count and bottles deployed in the field

### 🖥️ Desktop / Tablet Dashboard (`dashboard.html`)

- Collapsible sidebar navigation, responsive down to tablet width (tested on Galaxy Z Fold 4 unfolded)
- Stat cards: monthly total, today/yesterday sales, customer count
- 6-month sales trend chart and a dealer-share pie chart (Chart.js)
- Full dealer comparison table and a live recent-entries feed with delete
- Same login-gated write protections as the mobile app

### 🔐 Authentication (`login.html`)

- Single shared password, SHA-256 hashed client-side, verified server-side
- No accounts, no session expiry — session persists via localStorage so the primary user never has to re-login
- The site itself is fully public and browsable; only write operations require authentication

---

## Security

This app has no traditional backend server, so protecting real data required a specific architecture:

- **Reads are public** — anyone can view live data through the Supabase anon key, same as any client-side app
- **Writes are gated** — every insert, update, and delete request is routed through a **Supabase Edge Function** (`supabase/functions/secure-write`), which:
  - Runs entirely server-side
  - Holds the Supabase **service role key**, which is never exposed to the browser or committed to the repo
  - Verifies a password against a server-side environment secret before performing any write
- **Row Level Security (RLS)** is enabled on every table, restricting the public anon key to read-only access at the database level — independent of anything the frontend does
- The result: even if someone extracts the anon key from this public repo, they can only read data, never modify it. Only requests that pass through the Edge Function with the correct password can write.

---

## Tech Stack

| Layer    | Technology                                                  |
| -------- | ----------------------------------------------------------- |
| Frontend | Vanilla HTML, CSS, JavaScript — no framework, no build step |
| Charts   | [Chart.js 4.4](https://www.chartjs.org/)                    |
| Database | [Supabase](https://supabase.com) (PostgreSQL)               |
| Backend  | Supabase Edge Functions (Deno)                              |
| Hosting  | [Netlify](https://netlify.com)                              |

---

## Project Structure

```
delco-water/
├── index.html                          # Mobile home — auto-redirects desktop to dashboard
├── dashboard.html                      # Desktop/tablet analytics dashboard
├── dealers.html                        # Dealer entry and reporting
├── customers.html                      # Customer directory
├── login.html                          # Password authentication
├── _headers                            # Netlify cache-control headers
├── schema.sql                          # Supabase database schema for fresh projects
├── migration_historical_dealer_rates.sql # Existing-project migration
├── supabase/
│   └── functions/
│       └── secure-write/
│           ├── index.ts                # Edge Function — gates all writes
│           └── DEPLOY.md               # Deployment instructions
└── README.md
```

## Design Decisions

- **No framework** — kept the stack minimal for fast iteration and zero build tooling, appropriate for the app's scope
- **No login for reads** — the owner shouldn't need an account to check her own numbers; only mutations are protected
- **Edge Function over exposing service keys** — the only way to safely gate writes without a traditional server
- **In-memory caching for dealer data** — dealer records rarely change but were being re-fetched on every navigation; caching cut redundant API calls significantly
- **Parallel data fetching** — dashboard and home screen combine multiple queries into single `Promise.all` calls rather than sequential requests
- **Month-scoped views throughout** — avoids long scrolling lists and keeps every report digestible for daily use
- **Same-day entry merging** — duplicate entries on one date collapse into a single row in reports, matching how the business actually thinks about a day's sales

---

## Background

Originally built to digitize a paper-based sales ledger, this project evolved iteratively based on direct feedback from the business owner — features were added, removed, and reshaped multiple times based on real daily usage rather than upfront specification. The jar cap inventory system and authentication layer were both added after the core app had already been in production use for weeks.

## Historical Dealer Rates

Dealer sales entries store `rate_per_piece` as a snapshot. New entries receive the dealer's current rate through a Supabase trigger, and reports calculate earnings from each entry's saved rate. Updating a dealer's current rate therefore affects new entries only.

### Existing Supabase project migration

1. Open the Supabase SQL Editor.
2. Run `migration_historical_dealer_rates.sql` once. The script creates `entries_rate_migration_backup` before backfilling existing entries.
3. Confirm the verification query at the end returns zero rows.
4. Deploy the updated frontend files from this repository.

Existing entries are backfilled using each dealer's rate at migration time. Earlier rate changes cannot be reconstructed unless separately recorded. The backup table preserves the pre-migration entry data and the rate used for the backfill.
