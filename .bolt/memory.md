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
- Loading strategy (Home, Shop, category pages): localStorage cache key `scott_products_cache`. On load, render cached products immediately — no logo loader/spinner if cache exists. Logo loader (centered `/logo.png`, soft pulse) only on first-ever visit with no cache. Background refetch from Supabase updates UI silently (no reload, loader never reappears) and rewrites the cache when data differs. Offline/failure keeps cached products. "No products yet" only when not loading AND cache empty AND Supabase returns 0 products.
- Product detail: 4-view gallery (Front, Side left, Detail 200% zoom, Full padded zoom-out); labeled thumbnails; click swaps with smooth zoom; mobile swipe; fullscreen zoom.
- Homepage hero: Supabase-driven slideshow of real products only (no hardcoded/demo/Unsplash). Prefers `featured == true`; falls back to latest 5; skips products without `image_url`. Slide: full-width photo, category, name, KES price, yellow "Shop Now" → `/product/{id}`, small "Featured" badge. Auto-play 4s, dots + arrows, mobile swipe, pause on hover. Logo panel only when loading/zero products with images.
- Cart/checkout: quantity controls; Name/Phone/Location form; M-PESA Paybill 247247 Account 560559 with Copy + "I Have Paid"; full cart details to WhatsApp.
- Footer: dark brown, white text; logo, links, categories, contacts, M-PESA details, Facebook/Instagram/TikTok, `/admin` link.
- Admin uses same brown/white/yellow theme.

## Decisions, constraints & rationale

- Exact 23-product catalog with fixed KES prices; two items "Call for Price" (3-Seater Waiting Bench Silver Mesh, Glass Display Cabinet). Do not invent prices or phone numbers.
- Supabase tables: products, orders, quotes, settings. Products schema: integer stock flag (1/0), no `stock_status`; admin payloads match. Optional `site_content` table not yet created in Supabase — harmless console error until its SQL is run. `featured` column drives the hero slideshow; admin editor has "Feature on homepage" checkbox.
- Product routes use clean `/product/{supabase-id}`.
- Standardized WhatsApp order message (product pages + hero): `Hello Scott Furniture Enterprises, I would like to order: *Product:* {name} *Price:* KSh {price} *Link:* https://www.scottsfurniture.co.ke/product/{id}` — exactly one URL, at the very end. Target number: 254112560559.
- Netlify Edge Function `netlify/edge-functions/product-og.ts` (`/product/*` in `netlify.toml`): bot User-Agents get lightweight HTML with OG/Twitter tags (og:image from image_url); humans pass through. Uses `VITE_SUPABASE_URL` / `VITE_SUPABASE_ANON_KEY` (fallbacks present; proper env vars needed in Netlify).
- Canonical domain: `https://www.scottsfurniture.co.ke`; OG previews work only once domain is live on Netlify.
- `index.html`: Bolt meta removed; favicon `/logo.png`; title/OG/Twitter tags present.
- Placeholder product images (same photo, different crops); real photos pending upload.
- Admin demo login: `director@scottfurniture.co.ke` / `Scott2026`; only via footer `/admin`.
- Bulk quote emails: `help@` + `director@scottfurniture.co.ke`.
- Never mention Eldoret.
- SEO: "Office Furniture Nairobi, Executive Desk Kenya, Furniture Ruaraka, Recliner Kenya."
- Social: Facebook `profile.php?id=61577391937996`, Instagram `scott_furniture_enteprises`, TikTok `https://www.tiktok.com/@scottenterprise7`.
- Admin product saves also refresh the `scott_products_cache` so changes appear instantly on next visit.
- User handles GitHub/domain publishing; no workspace GitHub connection. Build verified passing (including TikTok, hero slideshow, and product-cache changes).

## Open questions & assumptions

- Admin: 4-photo replacement, quote management, and settings editing still to be implemented; analytics status unclear.
- `site_content` SQL not yet run — hero/banner admin pending (hero is Supabase-product-driven instead).
- Which products the user marks `featured` unknown until they use the admin checkbox; fallback to latest 5 meanwhile.
- WhatsApp handoff, bulk-quote email routing, hero slideshow on live data, cache invalidation vs stale prices, and OG previews not runtime-verified end-to-end (OG blocked until domain live).
- Real product photos pending user upload.
- Supabase credentials assumed configured; edge function relies on env vars set in Netlify.