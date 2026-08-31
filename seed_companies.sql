-- ============================================
-- SAMPLE COMPANY DATA
-- ============================================

insert into public.companies
(
    symbol,
    company_name,
    sector,
    exchange,
    current_price,
    previous_close,
    fno_enabled
)

values

(
    'RELIANCE',
    'Reliance Industries',
    'Energy',
    'NSE',
    1400,
    1400,
    true
),

(
    'TCS',
    'Tata Consultancy Services',
    'IT',
    'NSE',
    3200,
    3200,
    true
),

(
    'INFY',
    'Infosys',
    'IT',
    'NSE',
    1500,
    1500,
    true
),

(
    'HDFCBANK',
    'HDFC Bank',
    'Banking',
    'NSE',
    1700,
    1700,
    true
)

on conflict (symbol)
do nothing;
