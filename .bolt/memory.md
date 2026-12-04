# Project memory

## Product intent & audience

- Scott Furniture Enterprises — premium office, home & executive furniture e-commerce in Nairobi, Kenya.
- Location: KenAfric Business Park, Ruaraka, Nairobi. Delivery across Nairobi & Kenya.
- Customers: offices, schools, hospitals, churches, and home buyers; bulk quote flow targets institutional buyers.
- Core actions: browse/shop 23 products, checkout via M-PESA + WhatsApp order handoff, request bulk quotes, contact/about/help pages.
- Hidden admin dashboard at `/admin` for product, order, quote, and settings management.

## Brand personality & voice

- Elegant, premium, luxury furniture tone — "Office Furniture That Means Business."
- Professional and trustworthy; warm but not playful.
- Kenya-localized: KES pricing, M-PESA, WhatsApp ordering, Nairobi/Ruaraka emphasis.

## Visual design & UX direction

- Palette: Dark Brown `#2B1A12` (header/footer/headings), Warm Brown `#5C3A21` (buttons/accents), Cream White `#F9F5F0` (page bg), Pure White `#FFFFFF` (product cards), Yellow `#F5B301` used sparingly (price tags, small highlights, WhatsApp button). Gold/brown tones dominate; never a yellow-themed site.
- `/logo.png` used in navbar (next to wordmark), as circular gold-bordered badge on hero, and as favicon.
- Mobile-first, Android-optimized; lots of white space, clean typography.
- Shop: grid with category filters, search, price sort (low→high / high→low).
- Product detail: 4-view gallery (Front full, Side left crop, Detail 200% center zoom, Full padded zoom-out); labeled thumbnails; click swaps main image with smooth zoom; swipe on mobile; fullscreen zoom.
- Homepage hero: auto-playing 5s product slideshow (desktop; hero text layout kept on mobile) pulling featured items from Supabase — starts with 3-Link Visitors Chair, has prev/next arrows, dot indicators, product name, KSh price, WhatsApp Order CTA; tapping photo opens product page.
- Cart + checkout: quantity controls; checkout form (Name/Phone/Location in Nairobi); shows M-PESA Paybill 247247 Account 560559 with Copy button + "I Have Paid" button; sends full cart details to WhatsApp `wa.me/254112560559`.
- Footer: dark brown bg, white text; logo, quick links, categories, full contact, M-PESA details, social icons (Facebook/Instagram), `/admin` link.
- Header/hero: dark brown bg, white text; social icons; hero CTA buttons (Shop Now = warm brown, Request Bulk Quote = white outline).
- Admin dashboard uses same elegant brown/white/yellow theme.

## Decisions, constraints & rationale

- Exact 23-product catalog with fixed KES prices; two products are "Call for Price" (3-Seater Waiting Bench Silver Mesh, Glass Display Cabinet). Do not invent other prices or phone numbers.
- Persistent data via Supabase tables: products, orders, quotes, settings. Live products table schema: integer stock flag (1/0), no `stock_status` column; admin save payloads match this exactly.
- Shareable product URLs: `/product/:slug` (slug = product name), with `?product=:id` also supported; server rewrite rule so shared links open directly.
- WhatsApp "Order on WhatsApp" buttons pre-fill: product name, KSh price, live product URL (`window.location.origin` + product path), and public Supabase image URL so WhatsApp renders photo preview. Applies to product pages and hero slideshow.
- `index.html`: all Bolt.new meta/icons removed; favicon `/logo.png`; title "Scott Furniture Enterprises | Office & Home Furniture Nairobi"; OG/Twitter tags with og:url `https://scottsfurniture.co.ke` (og:image/twitter:image currently set to that origin URL, not an actual image file), twitter:card `summary_large_image`.
- Placeholder product images used for now (same photo, different crops per view); user will upload real photos later.
- Admin demo login: `director@scottfurniture.co.ke` / `Scott2026` (changeable later); only via footer `/admin`.
- Bulk quote requests route to both `help@scottfurniture.co.ke` and `director@scottfurniture.co.ke`.
- Do not mention Eldoret anywhere.
- SEO targets: "Office Furniture Nairobi, Executive Desk Kenya, Furniture Ruaraka, Recliner Kenya."
- Social: Facebook `profile.php?id=61577391937996`, Instagram `scott_furniture_enteprises`.
- Publishing to GitHub/domain is done by the user; workspace has no GitHub connection. Build (type check + production) verified passing.

## Open questions & assumptions

- Admin: login, stock updates, order viewing, and product add/edit/delete work; 4-photo replacement, quote management, and settings editing (WhatsApp number, M-PESA, emails, password change) still to be implemented.
- Admin analytics (Total Sales, Total Orders, Top Products) specified but implementation status unclear.
- WhatsApp order handoff, bulk-quote email routing, and WhatsApp image preview not runtime-verified end-to-end.
- OG/Twitter `og:image`/`twitter:image` point to `https://scottsfurniture.co.ke` (a page URL, not an image asset) — a proper image file may be needed for rich previews.
- Real product photos pending user upload; placeholder crops used for all 4 gallery views.
- Assumed Supabase project/credentials configured; no explicit schema migration details captured.