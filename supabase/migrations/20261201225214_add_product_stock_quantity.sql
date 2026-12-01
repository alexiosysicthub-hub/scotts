/*
# Add live product stock quantities

1. Modified Table
- `products.stock_quantity` stores the exact number of units currently available.
- Existing products default to 10 units so the current in-stock catalog remains available.
2. Security
- Existing RLS policies and grants remain active for public catalog reads and admin demo writes.
3. Important Notes
- The storefront maps 0 to Out of Stock, 1–5 to Only X Left, and values above 5 to In Stock.
- The existing boolean `stock` column is preserved for compatibility with earlier data.
*/

ALTER TABLE products ADD COLUMN IF NOT EXISTS stock_quantity integer NOT NULL DEFAULT 10 CHECK (stock_quantity >= 0);

GRANT SELECT, INSERT, UPDATE, DELETE ON products TO anon, authenticated;