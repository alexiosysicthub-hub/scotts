import type { Context } from "https://edge.netlify.com";

export default async (_request: Request, context: Context) => {
  try {
    const supabaseUrl = Deno.env.get("VITE_SUPABASE_URL") ?? "https://ubxepqzyggcsscnjnrgc.supabase.co";
    const supabaseKey = Deno.env.get("VITE_SUPABASE_ANON_KEY") ?? "sb_publishable_C6T-dWUFucJ1DTpOPzy24Q_S9E8PW5S";

    const response = await fetch(
      `${supabaseUrl}/rest/v1/products?select=id,created_at&order=created_at.asc&limit=1000`,
      { headers: { apikey: supabaseKey, Authorization: `Bearer ${supabaseKey}` } },
    );
    const rows = response.ok ? await response.json() : [];

    const staticPages = ["", "shop", "about", "contact", "help", "faq"];
    const urls = staticPages.map(
      (p) => `  <url><loc>https://scottsfurniture.co.ke/${p}</loc><changefreq>weekly</changefreq></url>`,
    );
    for (const row of rows) {
      urls.push(
        `  <url><loc>https://scottsfurniture.co.ke/product/${row.id}</loc><lastmod>${String(row.created_at ?? "").slice(0, 10)}</lastmod><changefreq>weekly</changefreq></url>`,
      );
    }

    return new Response(`<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${urls.join("\n")}\n</urlset>`, {
      headers: { "content-type": "application/xml; charset=utf-8", "cache-control": "public, max-age=3600" },
    });
  } catch (error) {
    console.error("sitemap error", error);
    return new Response(`<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n  <url><loc>https://scottsfurniture.co.ke/</loc></url>\n</urlset>`, {
      headers: { "content-type": "application/xml; charset=utf-8" },
    });
  }
};
