<h1 align="center">BusyRealtor</h1>

<p align="center"><strong>Real estate websites for modern agents — launch in minutes, not months.</strong></p>

<p align="center">
A multi-tenant website builder for real estate agents and brokers: property listings,
an interactive map, appointment booking, and an AI assistant that can manage your
listings for you — all with no developer required.
</p>

![BusyRealtor](docs/screenshots/marketing-home.png)

<p align="center"><a href="https://busyrealtor.com/demo-realty"><strong>View the live demo →</strong></a></p>

---

## What it is

BusyRealtor is a Laravel app that gives each agent or brokerage their own branded
real estate website, spun up from a setup wizard rather than a codebase. Every tenant
gets a public-facing site — listings, gallery, interactive map, contact form — plus an
admin dashboard to manage it, without touching code.

## Features

- **A full website per agent** — home, gallery, interactive map, property detail
  pages, and a contact form, all under your own branding.
- **Listings management** — create, edit, and photograph properties from the admin
  dashboard; drag to reorder photos, set a primary image, mark sold/pending.
- **Interactive map search** — every listing plotted on Google Maps, filterable by
  type, price, beds/baths, square footage, and features (pool, waterfront, etc).
- **Rich listing pages** — photo carousel, key facts, a mortgage calculator with
  estimated monthly costs, nearby schools, healthcare, and shopping, a map and Street
  View, the listing agent's profile, share links, and similar properties.
- **Appointment booking** — visitors request showings from any listing; confirmations
  email the visitor and agent and sync to Google Calendar; admins confirm or decline
  from a queue.
- **AI assistant (BYOK)** — bring your own Anthropic or OpenAI key. A chat-driven
  assistant in the admin dashboard that can look up and update your listings,
  messages, and appointments through tool calls, plus a visitor-facing chatbot
  widget that can answer questions and book appointments on your behalf.
- **AI-generated listing descriptions** — draft property copy from the same
  BYOK provider instead of writing it by hand.
- **Staff accounts** — add team members to a tenant with their own logins.
- **Social auto-posting** — push new and sold listings to Facebook and X (Twitter)
  automatically.
- **Dashboard and messages** — an action-items summary, stat cards you can
  rearrange, charts of listings and views, and an inbox for contact-form leads.
- **Your own mail server** — send site email through the agent's own SMTP account.
- **Dark mode** — on the public site and the admin dashboard.
- **Billing built in** — Stripe subscriptions (via Laravel Cashier) for Starter
  and Pro plans, 14-day free trial, no card required to start.
- **SEO out of the box** — JSON-LD structured data, sitemap.xml, and an
  `llms.txt` for AI crawlers.
- **Platform console** — a super-admin area for managing tenants, impersonating
  an account for support, activity logs, nightly backups with restore, and
  platform-wide settings, behind an emailed sign-in code.

## The public site

Every tenant gets a search-friendly listings site out of the box.

<table>
<tr>
<td width="50%"><img src="docs/screenshots/demo-home.png" alt="Tenant homepage"><br><sub>Homepage — search, hero, quick links</sub></td>
<td width="50%"><img src="docs/screenshots/demo-gallery.png" alt="Property gallery"><br><sub>Gallery — filterable listing grid</sub></td>
</tr>
</table>

![Interactive map](docs/screenshots/demo-map.png)
<p align="center"><sub>Every listing plotted on an interactive map, filterable the same way as the gallery.</sub></p>

<table>
<tr>
<td width="50%"><img src="docs/screenshots/demo-property.png" alt="Listing page"><br><sub>Listing page — photo carousel, price, share links</sub></td>
<td width="50%"><img src="docs/screenshots/demo-property-details.png" alt="Listing details"><br><sub>Listing details — key facts, mortgage calculator, nearby places</sub></td>
</tr>
</table>

## The admin dashboard

Manage the whole site without touching code.

![Admin dashboard](docs/screenshots/admin-dashboard.png)

<p align="center"><sub>Action items up top, then stat cards you can rearrange, and charts below.</sub></p>

<table>
<tr>
<td width="50%"><img src="docs/screenshots/admin-properties.png" alt="Property management"><br><sub>Listings — status, views, and quick actions</sub></td>
<td width="50%"><img src="docs/screenshots/admin-property-edit.png" alt="Listing editor"><br><sub>Listing editor — details, location, and photos in tabs</sub></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/admin-appointments.png" alt="Appointments"><br><sub>Appointments — confirm or decline, email and calendar in one step</sub></td>
<td width="50%"><img src="docs/screenshots/admin-assistant.png" alt="AI assistant"><br><sub>AI assistant — a daily briefing, and it can act on listings, messages, and appointments</sub></td>
</tr>
</table>

## Pricing

| | Starter | Pro |
|---|---|---|
| **Price** | $29.99/mo | $59.99/mo |
| Active listings | Up to 10 | Unlimited |
| Public website with gallery & map | ✓ | ✓ |
| Contact forms, lead capture & messaging | ✓ | ✓ |
| Admin dashboard & analytics | ✓ | ✓ |
| Custom branding & your own SMTP | ✓ | ✓ |
| AI chatbot & assistant (Claude / OpenAI) | — | ✓ |
| Appointment scheduling | — | ✓ |
| Social auto-posting (Facebook & X) | — | ✓ |
| Google Maps & Analytics integration | — | ✓ |
| Staff accounts & profiles | — | ✓ |
| Support | Email | Priority |

14-day free trial with full Pro features, no credit card required.

## Built with

Laravel · Blade · Alpine.js · Tailwind CSS · MySQL/MariaDB · Laravel Cashier
(Stripe) · Laravel Socialite · Google Maps & Calendar APIs · Anthropic & OpenAI
(BYOK)

## Contributors

- [rocketskatesninja](https://github.com/rocketskatesninja): creator and maintainer
- Claude, by [Anthropic](https://www.anthropic.com): code, tests and documentation,
  written with [Claude Code](https://claude.com/claude-code)

## License

**All rights reserved.** This repository is public for demonstration and
reference purposes only — it is not open source. You may not copy, reuse,
redeploy, or redistribute this code, in whole or in part, without prior
written permission. See [LICENSE](LICENSE) for the full terms.

---

<p align="center"><sub>© 2026 Punchlist Labs. All rights reserved.</sub></p>
