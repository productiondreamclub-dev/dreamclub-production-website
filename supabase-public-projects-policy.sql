-- Allow public website visitors to view only projects approved for public display.
-- Admin-only insert, update and delete policies remain unchanged.
create policy "Public can view released projects"
on public.production_projects
for select
to anon, authenticated
using (status in ('Released', 'Completed'));
