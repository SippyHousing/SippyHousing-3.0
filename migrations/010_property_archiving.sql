-- Archived properties remain available to authenticated admins but are hidden from visitors.
ALTER TABLE properties
  ADD COLUMN IF NOT EXISTS is_archived boolean NOT NULL DEFAULT false;

DROP POLICY IF EXISTS "properties_select_public" ON properties;
CREATE POLICY "properties_select_public"
  ON properties
  FOR SELECT
  TO anon
  USING (is_archived = false);

DROP POLICY IF EXISTS "properties_select_authenticated" ON properties;
CREATE POLICY "properties_select_authenticated"
  ON properties
  FOR SELECT
  TO authenticated
  USING (true);
