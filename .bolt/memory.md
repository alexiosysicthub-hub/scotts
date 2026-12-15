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
- Flip logo everywhere: `public/logo.png` and `public/logo1.png` only (no other logo files, never create new logos). 3D flip/fade: 0.5s per face, infinite loop, fixed size, no layout jump. Applied in header, footer, loader, admin login, hero badge area, mobile menu.
- Mobile-first, Android-optimized; generous white space, clean typography.
- Shop: grid with category filters, search, price sort.
- Social icons: custom Lucide-style TikTok logo component matching Facebook/Instagram size/spacing; TikTok opens in new tab; in header, footer, and Contact page "Follow us" row.
- Loading strategy (Home, Shop, category pages): localStorage cache key `scott_products_cache`. Render cached products immediately — no loader if cache exists. Logo loader (flip animation, centered) only when cache is empty AND Supabase has 0 products. Background refetch updates UI silently and rewrites the cache when data differs. Never show skeleton grey boxes or "No products yet" while loading; that message only when not loading AND cache empty AND Supabase returns 0 products.
- Homepage hero slideshow: always starts with a logo slide — full-width `/logo.png` centered on white, "SCOTT ENTERPRISES" text, yellow "Shop Now" button. Product slides sourced only from Supabase `products` (never hardcoded/demo/Unsplash); prefers `featured == true`, falls back to latest 5; skips products without `image_url`. Slide: photo, category, name, KES price, "Shop Now" → `/product/{id}`, "Featured" badge. Auto-play 4s, dots + arrows, mobile swipe, pause on hover.
- Product detail: 4-view gallery (Front, Side left, Detail 200% zoom, Full padded zoom-out); labeled thumbnails; click swaps with smooth zoom; mobile swipe; fullscreen zoom.
- Cart/checkout: quantity controls; Name/Phone/Location form; M-PESA Paybill 247247 Account 560559 with Copy + "I Have Paid"; full cart details to WhatsApp.
- Footer: dark brown, white text; flip logo, links, categories, contacts, M-PESA details, Facebook/Instagram/TikTok, `/admin` link.
- Admin uses same brown/white/yellow theme, flip logo on login.

## Decisions, constraints & rationale

- Exact 23-product catalog with fixed KES prices; two items "Call for Price" (3-Seater Waiting Bench Silver Mesh, Glass Display Cabinet). Do not invent prices or phone numbers.
- Supabase: products, orders, quotes, settings tables + auth. Products schema: integer stock flag (1/0), no `stock_status`. Optional `site_content` table not yet created in Supabase — harmless console error until its SQL is run. `featured` column drives hero product slides; admin editor has "Feature on homepage" checkbox.
- **Image hosting migration to Cloudflare R2 (requested, NOT yet implemented — see Open questions):** product image base URL via env var `VITE_R2_PUBLIC_URL` (public R2 bucket URL `https://pub-86ee5ce0537a45afbcd3be229b414b7c.r2.dev/`); save only the filename in `image_url` on admin upload; when displaying, build `VITE_R2_PUBLIC_URL + '/' + filename`; legacy `image_url` values that already start with `http` are displayed as-is. Supabase Storage must not be used for images — Supabase remains for products/orders/quotes/auth only.
- Product routes use clean `/product/{supabase-id}`.
- Standardized WhatsApp order message: `Hello Scott Furniture Enterprises, I would like to order: *Product:* {name} *Price:* KSh {price} *Link:* https://www.scottsfurniture.co.ke/product/{id}` — exactly one URL, at the very end. Target number: 254112560559.
- Netlify Edge Function `netlify/edge-functions/product-og.ts` (`/product/*` in `netlify.toml`): bot User-Agents get lightweight HTML with OG/Twitter tags (og:image from image_url); humans pass through. Uses `VITE_SUPABASE_URL` / `VITE_SUPABASE_ANON_KEY`; R2 migration may require updating OG image URL logic too.
- Canonical domain: `https://www.scottsfurniture.co.ke`; OG previews work only once domain is live on Netlify.
- `index.html`: Bolt meta removed; favicon `/logo.png`; title/OG/Twitter tags present.
- Admin login (email `director@scottfurniture.co.ke`) only via footer `/admin`; credentials must never be stored in memory — user manages them.
- Bulk quote emails: `help@` + `director@scottfurniture.co.ke`.
- Never mention Eldoret.
- SEO: "Office Furniture Nairobi, Executive Desk Kenya, Furniture Ruaraka, Recliner Kenya."
- Social: Facebook `profile.php?id=61577391937996`, Instagram `scott_furniture_enteprises`, TikTok `https://www.tiktok.com/@scottenterprise7`.
- Admin product saves also refresh the `scott_products_cache` so changes appear instantly on next visit.
- User handles GitHub/domain publishing; no workspace GitHub connection.

## Open questions & assumptions

- **CRITICAL: app source folder (all pages/screens) is missing from disk; dev server fails to start; no restorable backup on Bolt's side. User must restore an earlier version via Version History, then re-request the R2 image migration.** Until then, treat prior implementation details as pending re-verification after restore.
- R2 migration (filename-only `image_url`, `VITE_R2_PUBLIC_URL` display logic, legacy full-URL handling) not yet implemented; also affects product gallery (4 views), hero slideshow, and OG edge function image URLs — confirm whether all image consumers should use the R2 resolver.
- Admin: 4-photo replacement, quote management, settings editing still to be implemented; analytics status unclear.
- `site_content` SQL not yet run — hero/banner admin pending (hero is Supabase-product-driven instead).
- Which products the user marks `featured` unknown until they use the admin checkbox; fallback to latest 5 meanwhile.
- WhatsApp handoff, bulk-quote email routing, hero slideshow on live data, cache invalidation vs stale prices, and OG previews not runtime-verified end-to-end.
- Real product photos pending upload; R2 may be the intended home for them — confirm upload path once implemented.
- Supabase credentials assumed configured in Netlify env vars; `VITE_R2_PUBLIC_URL` must also be set in Netlify after restore.