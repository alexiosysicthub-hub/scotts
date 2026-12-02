/*
# Products save type-safety hardening

1. Purpose
- Admin "Save Product" previously failed with `invalid input syntax for type uuid: "1"`
  (legacy numeric text ids) and `invalid input syntax for type integer: "true"`
  (stale PostgREST schema cache / wrong-typed payload values).
- This migration makes the table itself defensive so both failure modes cannot recur.

2. Modified Tables
- `products`
  - Any remaining id value that is NOT a UUID-format string is replaced with a
    freshly generated UUID (as text, because `id` is a text primary key).
  - `id` gets a database default of `gen_random_uuid()::text`, so an INSERT that
    omits `id` (the new "Add Product" path) automatically receives a UUID.
  - `stock_status` is normalized so it only ever holds 'In Stock' / 'Out of Stock'
    derived from `stock_quantity` (0 => Out of Stock, otherwise In Stock).
  - Any NULL `stock_quantity` is backfilled to 0.

3. Security
- No RLS or grant changes; the existing permissive single-tenant policies remain.

4. Notes
- `NOTIFY pgrst, 'reload schema'` forces the Data API to refresh its schema cache,
  which fixes stale-cache type mismatch errors on save.
*/

UPDATE products
SET id = gen_random_uuid()::text
WHERE id !~ '^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$';

ALTER TABLE products ALTER COLUMN id SET DEFAULT gen_random_uuid()::text;

UPDATE products SET stock_quantity = 0 WHERE stock_quantity IS NULL;

UPDATE products
SET stock_status = CASE WHEN stock_quantity = 0 THEN 'Out of Stock' ELSE 'In Stock' END,
    stock = stock_quantity > 0;

NOTIFY pgrst, 'reload schema';
