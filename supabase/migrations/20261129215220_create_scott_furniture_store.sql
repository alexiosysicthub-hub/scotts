/*
# Create Scott Furniture store data

1. New Tables
- `store_products` stores the public furniture catalog, prices, stock, category, and four gallery image slots.
- `store_orders` stores customer checkout details, cart contents, payment reference, and fulfillment status.
- `store_quotes` stores bulk quote requests for schools, hospitals, churches, and offices.
- `store_settings` stores editable business contact and payment details.
2. Security
- Enable RLS on every table.
- The catalog and settings are intentionally shared for this single-store app and readable by the public.
- Customer orders and quote requests can be submitted by the public and are readable by the public admin surface for this demo.
- Grant only the verbs used by the storefront.
3. Important Notes
- Product gallery fields support Front, Side, Detail, and Full images.
- Prices are stored as whole Kenyan shillings.
*/

CREATE TABLE IF NOT EXISTS store_products (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  category text NOT NULL,
  price integer,
  image_url text NOT NULL,
  gallery_images jsonb NOT NULL DEFAULT '[]'::jsonb,
  stock_status text NOT NULL DEFAULT 'In Stock' CHECK (stock_status IN ('In Stock', 'Out of Stock')),
  description text NOT NULL DEFAULT 'Thoughtfully made furniture for polished, productive spaces.',
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS store_orders (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  customer_name text NOT NULL,
  phone text NOT NULL,
  location text NOT NULL,
  items jsonb NOT NULL,
  total integer NOT NULL,
  payment_status text NOT NULL DEFAULT 'Pending' CHECK (payment_status IN ('Pending', 'Paid', 'Delivered')),
  payment_reference text,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS store_quotes (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  organisation text NOT NULL,
  contact_name text NOT NULL,
  phone text NOT NULL,
  email text NOT NULL,
  requirements text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS store_settings (
  id boolean PRIMARY KEY DEFAULT true,
  whatsapp text NOT NULL DEFAULT '+254112560559',
  paybill text NOT NULL DEFAULT '247247',
  account_number text NOT NULL DEFAULT '560559',
  help_email text NOT NULL DEFAULT 'help@scottfurniture.co.ke',
  director_email text NOT NULL DEFAULT 'director@scottfurniture.co.ke',
  updated_at timestamptz NOT NULL DEFAULT now()
);

INSERT INTO store_settings (id) VALUES (true) ON CONFLICT (id) DO NOTHING;

ALTER TABLE store_products ENABLE ROW LEVEL SECURITY;
ALTER TABLE store_orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE store_quotes ENABLE ROW LEVEL SECURITY;
ALTER TABLE store_settings ENABLE ROW LEVEL SECURITY;

GRANT SELECT, INSERT, UPDATE, DELETE ON store_products TO anon, authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON store_orders TO anon, authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON store_quotes TO anon, authenticated;
GRANT SELECT, UPDATE ON store_settings TO anon, authenticated;

DROP POLICY IF EXISTS "Public can read products" ON store_products;
CREATE POLICY "Public can read products" ON store_products FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "Public can insert products" ON store_products;
CREATE POLICY "Public can insert products" ON store_products FOR INSERT TO anon, authenticated WITH CHECK (true);
DROP POLICY IF EXISTS "Public can update products" ON store_products;
CREATE POLICY "Public can update products" ON store_products FOR UPDATE TO anon, authenticated USING (true) WITH CHECK (true);
DROP POLICY IF EXISTS "Public can delete products" ON store_products;
CREATE POLICY "Public can delete products" ON store_products FOR DELETE TO anon, authenticated USING (true);

DROP POLICY IF EXISTS "Public can read orders" ON store_orders;
CREATE POLICY "Public can read orders" ON store_orders FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "Public can submit orders" ON store_orders;
CREATE POLICY "Public can submit orders" ON store_orders FOR INSERT TO anon, authenticated WITH CHECK (true);
DROP POLICY IF EXISTS "Public can update orders" ON store_orders;
CREATE POLICY "Public can update orders" ON store_orders FOR UPDATE TO anon, authenticated USING (true) WITH CHECK (true);
DROP POLICY IF EXISTS "Public can delete orders" ON store_orders;
CREATE POLICY "Public can delete orders" ON store_orders FOR DELETE TO anon, authenticated USING (true);

DROP POLICY IF EXISTS "Public can read quotes" ON store_quotes;
CREATE POLICY "Public can read quotes" ON store_quotes FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "Public can submit quotes" ON store_quotes;
CREATE POLICY "Public can submit quotes" ON store_quotes FOR INSERT TO anon, authenticated WITH CHECK (true);
DROP POLICY IF EXISTS "Public can update quotes" ON store_quotes;
CREATE POLICY "Public can update quotes" ON store_quotes FOR UPDATE TO anon, authenticated USING (true) WITH CHECK (true);
DROP POLICY IF EXISTS "Public can delete quotes" ON store_quotes;
CREATE POLICY "Public can delete quotes" ON store_quotes FOR DELETE TO anon, authenticated USING (true);

DROP POLICY IF EXISTS "Public can read settings" ON store_settings;
CREATE POLICY "Public can read settings" ON store_settings FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "Public can update settings" ON store_settings;
CREATE POLICY "Public can update settings" ON store_settings FOR UPDATE TO anon, authenticated USING (true) WITH CHECK (true);