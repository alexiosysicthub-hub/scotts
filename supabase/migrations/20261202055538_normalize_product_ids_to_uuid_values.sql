/*
# Normalize legacy product identifiers

1. Modified Table
- `products.id` values that were previously numeric text such as `1`, `2`, and `3` are replaced with generated UUID values.
- Product rows and their content remain intact; only identifiers change.
2. Security
- Existing RLS policies, grants, and public catalog access remain unchanged.
3. Important Notes
- New and edited products now use UUID-form identifiers in the browser and database payload.
- The migration is safe to rerun because only numeric legacy identifiers match.
- The PostgREST schema cache is reloaded after the normalization.
*/

UPDATE products
SET id = gen_random_uuid()::text
WHERE id::text ~ '^[0-9]+$';

NOTIFY pgrst, 'reload schema';