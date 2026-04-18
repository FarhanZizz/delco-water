# 💧 Delco Water — Business Management App

A simple, mobile-first web app built for a small water bottle business in Chattogram, Bangladesh. Designed to be used by a non-technical user entirely in Bengali.

---

## Features

### 🏠 Home Screen

- Shows current month's total earnings across all dealers combined
- Per-dealer breakdown with piece count and money
- Quick-access buttons to all sections of the app

### 🏪 Dealer Management (`dealers.html`)

- Add and remove water dealers
- Daily entry of pieces sold per dealer
- Same-day entries are automatically merged in the report view
- Monthly report per dealer showing total pieces, rate, and total money owed
- Delete individual entries
- Supports multiple dealers with different per-piece rates

### 👥 Customer Directory (`customers.html`)

- Add, edit, and remove customers
- Fields: name, address, phone number, price per piece, bottle deposit count
- One-tap call button and WhatsApp button per customer
- Search by name
- Always sorted by price descending (highest paying customer first)
- Summary bar showing total customers and total bottles out in the field

### 🔒 Aminul's Deposit (`deposit.html`)

- Tracks security deposit taken from and returned to the employee Aminul
- Big total shown at the top (net: taken minus given)
- Two tabs — নেওয়া (taken) and দেওয়া (given)
- Taken tab defaults to 100৳ per entry, editable
- Month-based history view to keep things compact
- Delete any entry with confirmation

---

## Tech Stack

| Layer    | Technology                                     |
| -------- | ---------------------------------------------- |
| Frontend | Vanilla HTML, CSS, JavaScript                  |
| Database | [Supabase](https://supabase.com) (PostgreSQL)  |
| Hosting  | [Netlify](https://netlify.com) (drag and drop) |

No frameworks, no build step, no dependencies. Four HTML files and a database.

---

## Project Structure

```
delco-water/
├── index.html       # Home screen with monthly summary
├── dealers.html     # Dealer entry and reporting
├── customers.html   # Customer directory
├── deposit.html     # Aminul's deposit tracking
├── schema.sql       # Supabase database schema
└── README.md
```

---

## Setup

### 1. Supabase

1. Create a free account at [supabase.com](https://supabase.com)
2. Create a new project called **delco-water**
3. Go to **SQL Editor** and run the contents of `schema.sql`
4. Go to **Project Settings → API** and copy:
   - Project URL
   - Anon/public key

### 2. Add your Supabase credentials

In each of the HTML files, find this block near the bottom and replace with your own values:

```js
const SUPABASE_URL = "https://your-project.supabase.co";
const SUPABASE_KEY = "your-anon-key";
```

### 3. Deploy to Netlify

1. Go to [netlify.com/drop](https://netlify.com/drop)
2. Drag and drop all four HTML files at once
3. Done — you get a live URL instantly

---

## Database Schema

See [`schema.sql`](./schema.sql) for the full schema. Summary:

| Table            | Purpose                                         |
| ---------------- | ----------------------------------------------- |
| `dealers`        | Dealer names and per-piece rates                |
| `entries`        | Daily piece count entries per dealer            |
| `customers`      | Customer directory with contact and bottle info |
| `aminul_deposit` | Aminul's security deposit taken and given log   |

---

## Design Decisions

- **Bengali UI** — the primary user is non-technical and reads only Bengali
- **No login** — the app is internal and accessed by one person on her phone
- **No framework** — kept intentionally simple for easy maintenance
- **Supabase over localStorage** — data needed to persist across devices and phone restarts reliably
- **Netlify Drop** — zero-config deployment, no CLI or GitHub Actions needed
- **Separate pages over tabs** — each section is distinct enough to warrant its own page, keeping every screen focused and simple
- **Month-based history views** — avoids long scrolling lists, shows only what's needed at a time
- **Same-day entry merging** — duplicate entries on the same date are merged in the report view for cleaner reading
