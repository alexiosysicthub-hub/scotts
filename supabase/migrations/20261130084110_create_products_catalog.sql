/*
# Create the shared Scott Furniture products catalog

1. New Table
- `products` stores the customer-facing catalog shared by the shop and admin panel.
- `id` is a stable text identifier so the existing 23 products can be migrated without changing their product identity.
- `name`, `price`, `old_price`, `description`, and `category` store product content and pricing.
- `images` stores four image URLs in order: Front, Side, Detail, Full.
- `stock` stores whether the item is available.
- `featured` controls featured catalog placement.
- `created_at` records when the product was created.
2. Security
- Enable RLS because the table is exposed through the Data API.
- This single-store app allows public catalog reads and admin demo writes through the existing application flow.
- Grant only CRUD verbs needed by the app to anon and authenticated roles.
3. Important Notes
- The browser performs the first-load migration from the current 23-product catalog when this table is empty.
- Existing rows are never deleted by this migration.
*/

CREATE TABLE IF NOT EXISTS products (
  id text PRIMARY KEY,
  name text NOT NULL,
  price integer,
  old_price integer,
  description text NOT NULL DEFAULT '',
  category text NOT NULL,
  images text[] NOT NULL DEFAULT '{}',
  stock boolean NOT NULL DEFAULT true,
  featured boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE products ENABLE ROW LEVEL SECURITY;

GRANT SELECT, INSERT, UPDATE, DELETE ON products TO anon, authenticated;

DROP POLICY IF EXISTS "Public can read products catalog" ON products;
CREATE POLICY "Public can read products catalog" ON products FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "Admin can insert products catalog" ON products;
CREATE POLICY "Admin can insert products catalog" ON products FOR INSERT TO anon, authenticated WITH CHECK (true);
DROP POLICY IF EXISTS "Admin can update products catalog" ON products;
CREATE POLICY "Admin can update products catalog" ON products FOR UPDATE TO anon, authenticated USING (true) WITH CHECK (true);
DROP POLICY IF EXISTS "Admin can delete products catalog" ON products;
CREATE POLICY "Admin can delete products catalog" ON products FOR DELETE TO anon, authenticated USING (true);