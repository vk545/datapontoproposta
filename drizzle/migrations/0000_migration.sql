DROP POLICY IF EXISTS views_insert_any ON public.proposal_views;
CREATE POLICY views_insert_published ON public.proposal_views FOR INSERT TO anon, authenticated
WITH CHECK (EXISTS (SELECT 1 FROM public.proposals p WHERE p.id = proposal_id AND p.status <> 'rascunho'));

DROP POLICY IF EXISTS approvals_insert_any ON public.proposal_approvals;
CREATE POLICY approvals_insert_published ON public.proposal_approvals FOR INSERT TO anon, authenticated
WITH CHECK (EXISTS (SELECT 1 FROM public.proposals p WHERE p.id = proposal_id AND p.status <> 'rascunho'));

DROP POLICY IF EXISTS profiles_select ON public.profiles;
CREATE POLICY profiles_select_own_or_admin ON public.profiles FOR SELECT TO authenticated
USING (id = auth.uid() OR EXISTS (SELECT 1 FROM public.user_roles r WHERE r.user_id = auth.uid() AND r.role = 'admin'));

DROP POLICY IF EXISTS settings_read ON public.company_settings;
CREATE POLICY settings_read_singleton ON public.company_settings FOR SELECT TO anon, authenticated
USING (id = true);