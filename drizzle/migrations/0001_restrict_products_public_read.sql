DROP POLICY IF EXISTS products_read_all ON public.products;

CREATE POLICY products_read_signed_in ON public.products
  FOR SELECT TO authenticated
  USING ((select auth.uid()) IS NOT NULL);

CREATE POLICY products_read_public_active ON public.products
  FOR SELECT TO anon
  USING (active);

REVOKE SELECT ON public.products FROM anon;
GRANT SELECT (id, code, name, main_image_url, active, sort_order) ON public.products TO anon;