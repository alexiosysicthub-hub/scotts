/*
# Ensure product stock columns and schema cache

1. Modified Table
- `products.stock_quantity` is ensured as an integer with a default of 10 and a non-negative check.
- `products.stock_status` is ensured as text with a default of `In Stock`.
2. Data consistency
- Existing product rows receive a stock status derived from their quantity.
3. Security
- Existing RLS policies and Data API grants remain unchanged.
4. Important Notes
- The PostgREST schema cache is explicitly reloaded after the columns are ensured.
- The migration is idempotent and does not remove existing product data.
*/

ALTER TABLE products ADD COLUMN IF NOT EXISTS stock_quantity integer NOT NULL DEFAULT 10 CHECK (stock_quantity >= 0);
ALTER TABLE products ADD COLUMN IF NOT EXISTS stock_status text NOT NULL DEFAULT 'In Stock';

UPDATE products
SET stock_status = CASE WHEN stock_quantity = 0 THEN 'Out of Stock' ELSE 'In Stock' END;

NOTIFY pgrst, 'reload schema';