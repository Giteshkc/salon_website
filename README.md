# Maison Beauty Studio

A responsive salon site with a React/Vite frontend, Express API, and SQLite booking database. The starter content is intentionally editable: “Maison”, Kathmandu, Nepal, contact details, sample prices, photos, and hours are placeholders.

## Run locally

1. Install Node.js 22.5 or newer (the API uses Node's built-in SQLite module).
2. Copy `.env.example` to `.env` and set a private `ADMIN_PASSWORD`.
3. Run `npm install` and then `npm run dev`.
4. Open `http://localhost:5173`. The API runs on `http://localhost:4000`; SQLite creates `salon.sqlite` on first start.

For a production build, run `npm run build` then `npm start`. Express serves the built site and API from the same origin. Put the app behind HTTPS and use a persistent disk for `salon.sqlite`; serverless hosts such as Vercel do not provide persistent local SQLite storage. For serverless or multiple app instances, move the database to managed Postgres/Supabase and replace SQLite transactions with a database transaction or exclusion constraint before deployment.

### Cloudflare Pages frontend

Cloudflare Pages static hosting does not run this Express server or provide persistent SQLite storage. Deploy the Node API and database separately (on a Node host with a persistent disk, or migrate the API to Cloudflare Workers with D1). Set `VITE_API_URL` in the Pages build environment to the API origin, such as `https://api.example.com` (or the API base ending in `/api`), and rebuild/redeploy Pages. On the API host, set `ALLOWED_ORIGINS` to the exact Pages domain and `PUBLIC_URL` to the public salon website URL. The API must be running and seeded; setting frontend variables alone does not create the backend.

## Content and settings

- Edit the seed lists in `server/index.js` to change the initial 12 services, 4 stylists, their working hours, and sample reviews. Seeds run only when the relevant table is empty. Prices are stored and displayed in Nepalese rupees.
- Replace placeholder copy, phone, email, address, WhatsApp number, booking policy, map, and photos in `src/main.jsx` and `index.html`.
- Replace the Unsplash image URLs with salon-owned images before launch. Keep descriptive `alt` text.
- Configure SMTP variables in `.env` for booking email confirmations and contact form delivery. Without SMTP, bookings still save and the confirmation screen works, but email delivery is not enabled.
- If the browser frontend is hosted on a different origin than the API, list its exact origin(s) in `ALLOWED_ORIGINS` separated by commas. Same-origin deployment needs no CORS setting.
- The admin entry is in the footer under “Studio sign in”. Change the temporary password before exposing the site. Configure `PUBLIC_URL` to your canonical HTTPS URL so cancellation links point to the live site.
- Admin tools include day/week/month appointment lists, appointment status changes, customer visit history, basic aggregate metrics, service price/duration edits, stylist working-day/hour edits, and salon/stylist time-off blocks. Appointment rescheduling is not yet available from the dashboard. Create custom admin access before giving staff credentials to more than one person.

## Booking behavior

Guest bookings accept one or more services. The API sums service duration, generates 30-minute start increments within each stylist’s hours, excludes past times and overlapping reservations/blocked times, and inserts under a SQLite `BEGIN IMMEDIATE` transaction so concurrent requests cannot claim one stylist/time twice. “Any available” chooses the first eligible stylist at submission. Each appointment has a random reference and cancellation token. The current seed hours are 10:00–19:00, Sunday through Friday (SQLite/JavaScript weekday numbering); Saturday is closed in seed data.

## Database model

The database schema is created automatically in `server/index.js`:

- `services`: category, description, duration, price and active flag.
- `stylists`: profile, working days and daily hours.
- `customers`: guest contact details and visit history via appointments.
- `appointments`: guest, stylist, service IDs, start/end, status and cancellation token.
- `blocks`: stylist-specific or salon-wide unavailable periods.
- `reviews`: public ratings and testimonials.
- `gallery`: image URL, category and caption.

## Deploy

Deploy to a Node host that supports a persistent volume (for example Render, Railway, or a small VPS), set the environment variables in `.env.example`, set `PUBLIC_URL`, and attach a durable volume for the SQLite file. Configure SMTP with a verified sender. Configure automated backups for the database volume. For a Vercel/Netlify frontend, deploy the API/database separately and point the Vite `API` base URL at it; use managed Postgres for production rather than local SQLite.

## Current scope

Public pages include home, services with category filters, guest booking, team, gallery, about, reviews, contact/map, and FAQ. Admin includes appointment lists and status updates, customer visit history, summary metrics, service editing, stylist schedule editing, and time-off blocks. Stripe deposits, SMS/WhatsApp reminders, automated 24-hour reminders, multi-language translation, image upload management, appointment rescheduling, and a graphical calendar are not wired up in this starter and need provider credentials or additional admin workflows before launch.
