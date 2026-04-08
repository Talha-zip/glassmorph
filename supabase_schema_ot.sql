-- OT Inventory Table
CREATE TABLE IF NOT EXISTS public.ot_inventory (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  barcode TEXT UNIQUE,
  name TEXT NOT NULL,
  cost_price NUMERIC DEFAULT 0,
  sale_price NUMERIC NOT NULL,
  stock INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- OT Sales Table
CREATE TABLE IF NOT EXISTS public.ot_sales (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  staff_id UUID REFERENCES auth.users(id) ON DELETE SET NULL,
  total_amount NUMERIC DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- OT Sale Items Table
CREATE TABLE IF NOT EXISTS public.ot_sale_items (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  sale_id UUID REFERENCES public.ot_sales(id) ON DELETE CASCADE,
  inventory_id UUID REFERENCES public.ot_inventory(id) ON DELETE CASCADE,
  quantity INTEGER NOT NULL,
  price NUMERIC NOT NULL
);

-- Enable RLS
ALTER TABLE public.ot_inventory ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ot_sales ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ot_sale_items ENABLE ROW LEVEL SECURITY;

-- Policies
CREATE POLICY "Allow all for authenticated" ON public.ot_inventory FOR ALL TO authenticated USING (true);
CREATE POLICY "Allow all for authenticated" ON public.ot_sales FOR ALL TO authenticated USING (true);
CREATE POLICY "Allow all for authenticated" ON public.ot_sale_items FOR ALL TO authenticated USING (true);