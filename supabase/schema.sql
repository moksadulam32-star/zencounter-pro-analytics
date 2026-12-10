-- Database Schema for ZenCounter Pro

CREATE TABLE IF NOT EXISTS counters (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  count_value INTEGER DEFAULT 0,
  target_value INTEGER DEFAULT 100,
  category TEXT DEFAULT 'general',
  color TEXT DEFAULT '#3b82f6',
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS counter_history (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  counter_id UUID REFERENCES counters(id) ON DELETE CASCADE,
  change_amount INTEGER NOT NULL,
  timestamp TIMESTAMPTZ DEFAULT now()
);

ALTER TABLE counters ENABLE ROW LEVEL SECURITY;
ALTER TABLE counter_history ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "public_rw_counters" ON counters;
CREATE POLICY "public_rw_counters" ON counters FOR ALL TO anon, authenticated USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "public_rw_history" ON counter_history;
CREATE POLICY "public_rw_history" ON counter_history FOR ALL TO anon, authenticated USING (true) WITH CHECK (true);