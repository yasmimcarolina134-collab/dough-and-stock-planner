DROP POLICY IF EXISTS catalog_read ON public.categories;
CREATE POLICY catalog_read ON public.categories FOR SELECT TO authenticated
USING (EXISTS (SELECT 1 FROM public.user_roles ur WHERE ur.user_id = auth.uid()));