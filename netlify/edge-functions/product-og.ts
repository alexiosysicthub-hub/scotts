import type { Context } from "https://edge.netlify.com";

const BOT_AGENTS = ["WhatsApp", "facebookexternalhit", "Twitterbot", "bot"];

const escapeHtml = (value: string) =>
  value
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");

export default async (request: Request, context: Context) => {
  const userAgent = request.headers.get("user-agent") ?? "";
  if (!BOT_AGENTS.some((agent) => userAgent.includes(agent))) {
    return context.next();
  }

  const productId = new URL(request.url).pathname.split("/").filter(Boolean).pop() ?? "";
  if (!productId) return context.next();

  try {
    const supabaseUrl = Deno.env.get("VITE_SUPABASE_URL") ?? "https://ubxepqzyggcsscnjnrgc.supabase.co";
    const supabaseKey = Deno.env.get("VITE_SUPABASE_ANON_KEY") ?? "sb_publishable_C6T-dWUFucJ1DTpOPzy24Q_S9E8PW5S";

    const response = await fetch(
      `${supabaseUrl}/rest/v1/products?id=eq.${encodeURIComponent(productId)}&select=name,price,images&limit=1`,
      { headers: { apikey: supabaseKey, Authorization: `Bearer ${supabaseKey}` } },
    );
    if (!response.ok) return context.next();

    const rows = await response.json();
    const product = Array.isArray(rows) ? rows[0] : null;
    if (!product?.name) return context.next();

    const rawImage = Array.isArray(product.images) ? product.images.find(Boolean) : null;
    const imageUrl = rawImage?.startsWith("http")
      ? rawImage
      : `https://scottsfurniture.co.ke${rawImage ?? "/logo.png"}`;
    const price = product.price === null ? "Call for Price" : `KSh ${Number(product.price).toLocaleString("en-KE")}`;
    const productUrl = `https://scottsfurniture.co.ke/product/${encodeURIComponent(productId)}`;

    const html = `<!doctype html><html lang="en"><head><meta charset="UTF-8" />
<meta property="og:title" content="${escapeHtml(product.name)} - ${escapeHtml(price)}" />
<meta property="og:description" content="Order from Scott Furniture Enterprises Nairobi. Free delivery within Nairobi." />
<meta property="og:image" content="${escapeHtml(imageUrl)}" />
<meta property="og:url" content="${escapeHtml(productUrl)}" />
<meta name="twitter:card" content="summary_large_image" />
<title>${escapeHtml(product.name)} - Scott Furniture Enterprises</title></head>
<body><script>window.location.replace("/product/${encodeURIComponent(productId)}");</script></body></html>`;

    return new Response(html, {
      headers: { "content-type": "text/html; charset=utf-8", "cache-control": "public, max-age=300" },
    });
  } catch (error) {
    console.error("product-og error", error);
    return context.next();
  }
};
