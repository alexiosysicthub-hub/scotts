# Project memory

## Product intent & audience

- Scott Furniture Enterprises — premium office, home & executive furniture e-commerce in Nairobi, Kenya.
- Location: KenAfric Business Park, Ruaraka, Nairobi. Delivery across Nairobi & Kenya.
- Customers: offices, schools, hospitals, churches, home buyers; bulk quote flow targets institutional buyers.
- Core actions: browse 23 products, checkout via M-PESA + WhatsApp handoff, bulk quotes, contact/about/help pages.
- Hidden admin dashboard at `/admin` for products, orders, quotes, settings.

## Brand personality & voice

- Elegant, premium, luxury tone — "Office Furniture That Means Business."
- Professional, trustworthy; warm but not playful.
- Kenya-localized: KES pricing, M-PESA, WhatsApp ordering, Nairobi/Ruaraka emphasis.

## Visual design & UX direction

- Palette: Dark Brown `#2B1A12` (header/footer/headings), Warm Brown `#5C3A21` (buttons/accents), Cream `#F9F5F0` (page bg), White (product cards), Yellow `#F5B301` sparingly (price tags, WhatsApp button). Never a yellow-themed site.
- `/logo.png` in navbar, circular gold-bordered hero badge, favicon.
- Mobile-first, Android-optimized; generous white space, clean typography.
- Shop: grid with category filters, search, price sort.
- Social icons: custom Lucide-style TikTok logo component matching Facebook/Instagram size/spacing; TikTok opens in new tab; present in header, footer, and Contact page "Follow us" row.
- Loading states: while products load, show centered `/logo.png` on white with soft pulse animation; never flash "No products yet" during loading. Logo fades out over 300ms when data arrives; empty-state message only after loading truly finishes with 0 products. Also masks slow/timing-out Supabase fetches.
- Product detail: 4-view gallery (Front, Side left, Detail 200% zoom, Full padded zoom-out); labeled thumbnails; click swaps with smooth zoom; mobile swipe; fullscreen zoom.
- Homepage hero: photo side is a Supabase-driven slideshow of real products only (no hardcoded/demo/Unsplash). Prefers `featured == true` products; falls back to latest 5; skips products without `image_url`. Each slide: full-width photo, category, product name, KES price, yellow "Shop Now" button linking to `/product/{id}`, small "Featured" badge. Auto-play 4s, dots + arrows, mobile swipe, pause on hover. While loading or if 0 products with images, show logo panel instead — never "No products yet".
- Cart/checkout: quantity controls; Name/Phone/Location form; M-PESA Paybill 247247 Account 560559 with Copy + "I Have Paid"; full cart details to WhatsApp.
- Footer: dark brown, white text; logo, links, categories, contacts, M-PESA details, Facebook/Instagram/TikTok, `/admin` link.
- Admin uses same brown/white/yellow theme.

## Decisions, constraints & rationale

- Exact 23-product catalog with fixed KES prices; two items "Call for Price" (3-Seater Waiting Bench Silver Mesh, Glass Display Cabinet). Do not invent prices or phone numbers.
- Supabase tables: products, orders, quotes, settings. Products schema: integer stock flag (1/0), no `stock_status`; admin payloads match. Optional `site_content` table (hero/banner storage) not yet created in Supabase — harmless console error until its SQL is run. Products table also has a `featured` column used to drive the hero slideshow.
- Admin product editor has a "Feature on homepage" checkbox mapped to the `featured` column — the user's mechanism for choosing hero products.
- Product routes use clean `/product/{supabase-id}`; `/product/*` links open the product directly.
- Standardized WhatsApp order message (product pages + hero): `Hello Scott Furniture Enterprises, I would like to order: *Product:* {name} *Price:* KSh {price} *Link:* https://www.scottsfurniture.co.ke/product/{id}` — exactly one URL, at the very end. Target number: 254112560559.
- Netlify Edge Function `netlify/edge-functions/product-og.ts` (`/product/*` in `netlify.toml`): for bot User-Agents returns lightweight HTML with OG/Twitter tags (og:image from product image_url); humans pass through. Fetches product via Supabase REST using `VITE_SUPABASE_URL` / `VITE_SUPABASE_ANON_KEY` (with fallbacks; proper env vars needed in Netlify).
- Canonical domain: `https://www.scottsfurniture.co.ke`; OG preview cards only work once domain is live on Netlify.
- `index.html`: Bolt meta removed; favicon `/logo.png`; title/OG/Twitter tags present.
- Placeholder product images (same photo, different crops); real photos pending upload.
- Admin demo login: `director@scottfurniture.co.ke` / `Scott2026`; only via footer `/admin`.
- Bulk quote emails: `help@` + `director@scottfurniture.co.ke`.
- Never mention Eldoret.
- SEO: "Office Furniture Nairobi, Executive Desk Kenya, Furniture Ruaraka, Recliner Kenya."
- Social: Facebook `profile.php?id=61577391937996`, Instagram `scott_furniture_enteprises`, TikTok `https://www.tiktok.com/@scottenterprise7`.
- User handles GitHub/domain publishing; no workspace GitHub connection. Build verified passing (including after TikTok + hero slideshow changes).

## Open questions & assumptions

- Admin: 4-photo replacement, quote management, and settings editing still to be implemented; analytics (Total Sales/Orders, Top Products) status unclear.
- `site_content` SQL not yet run by user — hero/banner admin pending (hero is Supabase-product-driven instead).
- Which products the user will mark `featured` is unknown until they use the new admin checkbox; fallback to latest 5 applies meanwhile.
- WhatsApp handoff, bulk-quote email routing, hero slideshow on live Supabase data, and OG previews not runtime-verified end-to-end (OG blocked until domain is live on Netlify).
- Real product photos pending user upload.
- Supabase credentials assumed configured; edge function relies on env vars being set in Netlify.