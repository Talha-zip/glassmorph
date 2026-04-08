-- Run this in Supabase SQL Editor to add the expenses table

CREATE TABLE IF NOT EXISTS expenses (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  category TEXT NOT NULL, -- 'Utility', 'Salary', 'Rent', 'Maintenance', 'Supplies', 'Other'
  amount DECIMAL NOT NULL,
  description TEXT NOT NULL,
  date DATE DEFAULT CURRENT_DATE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE expenses ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Allow all for authenticated" ON expenses FOR ALL TO authenticated USING (true);