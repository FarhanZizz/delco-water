# 💧 Delco Water — Business Management App

A mobile-first web app built for a small water bottle business in Chattogram, Bangladesh. Simple enough for non-technical daily use, with a full analytics dashboard for desktop and tablet.

---

> ## ⚠️ IMPORTANT — LIVE PRODUCTION APP
>
> **This is a real, actively used business application.** A real business in Chattogram, Bangladesh relies on this app daily to track sales, dealers, and customers.
> Built for a hardworking mom running a local water business in Chattogram, Bangladesh — every feature was designed to be simple, fast, and stress-free to use.
> 
> **If you are a recruiter, developer, or anyone reviewing this project:**
> - ✅ You are welcome to browse the code, read the schema, and explore the UI
> - ✅ You may add test data to see how things work
> - ❌ **DO NOT edit, delete, or tamper with any existing data**
> - ❌ **DO NOT delete dealers, customers, or entries that are already there**
> - ❌ **DO NOT wipe or reset the database**
>
> Any data you add for testing, please delete it yourself before leaving. The live site is at **[delco-water.netlify.app](https://delco-water.netlify.app)** and is used by a real person every day.
>
> **Treat it like you would someone else's production database — with respect.**

---

## Features

### 🏠 Home Screen (Mobile — `index.html`)

- Current month's total earnings across all dealers combined
- Per-dealer breakdown with piece count and money
- Today's and yesterday's sales at a glance
- Quick-access buttons to dealer accounts and customer list
- Auto-redirects to dashboard on screens ≥ 1024px

### 🖥️ Desktop / Tablet Dashboard (`dashboard.html`)

- Sidebar navigation — collapsible with hamburger menu on tablet
- Fully responsive across Tablets and Desktop
- **Home** — 4 stat cards, 6-month bar chart, dealer share pie chart, dealer comparison table, recent entries with delete
- **Entry** — add daily sales entries per dealer
- **Report** — monthly report per dealer with merged same-day entries and per-entry delete
- **Manage Dealers** — add and remove dealers
- **Customer List** — searchable table with call, WhatsApp, edit, delete

### 🏪 Dealer Accounts (`dealers.html`)

- Add and remove dealers with custom per-piece rates
- Daily piece count entry — defaults to today's date
- Same-day entries automatically merged in report view
- Monthly report per dealer — total pieces, rate, total money owed
- Delete individual entries

### 👥 Customer Directory (`customers.html`)

- Add, edit, and remove customers
- Fields: name, address, phone, price per piece, bottle deposit count
- One-tap call and WhatsApp buttons
- Search by name
- Always sorted by price descending (highest-paying customer first)
- Summary bar showing total customers and total bottles out in the field

---

## Tech Stack

| Layer    | Technology                                     |
| -------- | ---------------------------------------------- |
| Frontend | Vanilla HTML, CSS, JavaScript                  |
| Charts   | [Chart.js 4.4](https://www.chartjs.org/)       |
| Database | [Supabase](https://supabase.com) (PostgreSQL)  |
| Hosting  | [Netlify](https://netlify.com) (drag and drop) |

No frameworks, no build step, no dependencies beyond Chart.js. Four HTML files and a database.

---

## Project Structure

```
delco-water/
├── index.html        # Mobile home — auto-redirects desktop to dashboard
├── dashboard.html    # Desktop/tablet analytics dashboard
├── dealers.html      # Mobile dealer entry and reporting
├── customers.html    # Mobile customer directory
├── schema.sql        # Supabase database schema
└── README.md
```

---

## Database Schema

See [`schema.sql`](./schema.sql) for the full schema.

| Table       | Purpose                                         |
| ----------- | ----------------------------------------------- |
| `dealers`   | Dealer names and per-piece rates                |
| `entries`   | Daily piece count entries per dealer            |
| `customers` | Customer directory with contact and bottle info |

---

## Design Decisions

- **No login** — internal app used by a wholesome mom who can't bother to remember id passwords :D
- **No framework** — vanilla JS kept simple for easy maintenance and zero build tooling
- **Supabase** — reliable cloud Postgres, free tier sufficient for this scale
- **Netlify Drop** — zero-config deployment, no CLI or CI pipeline needed
