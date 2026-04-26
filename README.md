# 💧 Delco Water — Business Management App

A mobile-first web app built for a small water bottle business in Chattogram, Bangladesh. Designed to be used by a non-technical user entirely in Bengali, with a separate desktop dashboard for analytics and management.

---

## Features

### 🏠 Home Screen (Mobile)
- Current month's total earnings across all dealers combined
- Per-dealer breakdown with piece count and money
- Today's and yesterday's sales at a glance
- Quick-access buttons to all sections

### 🖥️ Desktop Dashboard (`dashboard.html`)
- Auto-redirected to from `index.html` on screens ≥ 1024px
- Fully responsive — works on tablets also
- Collapsible sidebar with hamburger menu on tablet
- **Home** — 4 stat cards, 6-month bar chart, dealer share pie chart, dealer comparison table, recent entries with delete
- **এন্ট্রি** — add daily sales entries
- **রিপোর্ট** — monthly report per dealer with delete per entry
- **ডিলার ম্যানেজ** — add and remove dealers
- **কাস্টমার** — full searchable table with call, WhatsApp, edit, delete

### 🏪 Dealer Management (`dealers.html`)
- Add and remove water dealers
- Daily piece count entry per dealer
- Same-day entries automatically merged in report view
- Monthly report per dealer — total pieces, rate, total money owed
- Delete individual entries
- Multiple dealers with different per-piece rates

### 👥 Customer Directory (`customers.html`)
- Add, edit, and remove customers
- Fields: name, address, phone, price per piece, bottle deposit count
- One-tap call and WhatsApp buttons
- Search by name
- Always sorted by price descending
- Summary bar showing total customers and bottles out

---

## Tech Stack

| Layer    | Technology |
|----------|------------|
| Frontend | Vanilla HTML, CSS, JavaScript |
| Charts   | [Chart.js 4.4](https://www.chartjs.org/) |
| Database | [Supabase](https://supabase.com) (PostgreSQL) |
| Hosting  | [Netlify](https://netlify.com) (drag and drop) |

No frameworks, no build step, no dependencies beyond Chart.js. Five HTML files and a database.

---

## Project Structure

```
delco-water/
├── index.html        # Mobile home screen — auto-redirects desktop to dashboard
├── dashboard.html    # Desktop/tablet analytics dashboard
├── dealers.html      # Mobile dealer entry and reporting
├── customers.html    # Mobile customer directory
├── schema.sql        # Supabase database schema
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

In each HTML file, find this block and replace with your values:

```js
const SUPABASE_URL = 'https://your-project.supabase.co';
const SUPABASE_KEY = 'your-anon-key';
```

### 3. Deploy to Netlify

1. Go to [netlify.com/drop](https://netlify.com/drop)
2. Drag and drop all HTML files at once
3. Done — you get a live URL instantly

---

## Database Schema

See [`schema.sql`](./schema.sql) for the full schema.

| Table       | Purpose                                         |
|-------------|-------------------------------------------------|
| `dealers`   | Dealer names and per-piece rates                |
| `entries`   | Daily piece count entries per dealer            |
| `customers` | Customer directory with contact and bottle info |

---

## Design Decisions

- **Bengali UI** — the primary user is non-technical and reads only Bengali
- **No login** — internal app accessed by a trusted small team
- **No framework** — kept simple for easy maintenance and zero build tooling
- **Supabase** — reliable cloud Postgres, free tier sufficient for this scale
- **Netlify Drop** — zero-config deployment, no CLI or CI needed
- **Separate pages over tabs** — each section is distinct, keeps every screen focused
- **Month-based history views** — avoids long scrolling, shows only what's needed
- **Same-day entry merging** — duplicate entries on the same date merge in report view
