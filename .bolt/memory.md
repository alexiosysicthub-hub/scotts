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
- Mobile-first, Android-optimized; lots of white space, clean typography.
- Shop: grid with category filters, search, price sort (low→high / high→low).
- Product detail: 4-view gallery (Front full, Side left crop, Detail 200% center zoom, Full padded zoom-out); thumbnails labeled; click swaps main image with smooth zoom; swipe on mobile; click main image opens fullscreen zoom.
- Cart + checkout: quantity controls; checkout form (Name/Phone/Location in Nairobi); shows M-PESA Paybill 247247 Account 560559 with Copy button + "I Have Paid" button; sends full cart details to WhatsApp `wa.me/254112560559`.
- Footer: dark brown bg, white text; logo, quick links, categories, full contact, M-PESA details, social icons (Facebook/Instagram), `/admin` link.
- Header/hero: dark brown bg, white text; social icons; hero CTA buttons (Shop Now = warm brown, Request Bulk Quote = white outline).
- Admin dashboard uses same elegant brown/white/yellow theme.

## Decisions, constraints & rationale

- Exact 23-product catalog with fixed KES prices; two products are "Call for Price" (3-Seater Waiting Bench Silver Mesh, Glass Display Cabinet). Do not invent other prices or phone numbers.
- Persistent data via Supabase tables: products, orders, quotes, settings.
- Placeholder product images used for now (same photo, different crops per view); admin will replace real photos later — user will upload own.
- Admin demo login: `director@scottfurniture.co.ke` / `Scott2026` (changeable later); not in main menu, only via footer `/admin`.
- Bulk quote requests route to both `help@scottfurniture.co.ke` and `director@scottfurniture.co.ke`.
- Do not mention Eldoret anywhere.
- SEO targets: "Office Furniture Nairobi, Executive Desk Kenya, Furniture Ruaraka, Recliner Kenya."
- Social: Facebook `profile.php?id=61577391937996`, Instagram `scott_furniture_enteprises`.
- Build verified: type checking + production build pass.

## Open questions & assumptions

- Admin currently supports login, stock updates, and order viewing; full product add/edit/delete, 4-photo replacement, quote management, and settings editing (WhatsApp number, M-PESA, emails, password change) still to be implemented.
- WhatsApp order handoff and bulk-quote email routing assumed functional but not runtime-verified end-to-end.
- Real product photos pending user upload; placeholder crops used for all 4 gallery views.
- Admin analytics (Total Sales, Total Orders, Top Products) specified but implementation status unclear.
- Assumed Supabase project/credentials are configured; no explicit schema migration details captured yet.