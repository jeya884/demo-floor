-- ============================================
-- PAPERFLOOR DATABASE
-- SUPABASE SQL
-- ============================================

create extension if not exists pgcrypto;


-- ============================================
-- STUDENTS
-- ============================================

create table if not exists public.students (

    id uuid
    primary key
    default gen_random_uuid(),

    roll_number text
    unique
    not null,

    name text,

    password text
    not null,

    created_at timestamptz
    default now()
);


-- ============================================
-- STUDENT PORTFOLIOS
-- ============================================

create table if not exists public.student_portfolios (

    id uuid
    primary key
    default gen_random_uuid(),

    student_id uuid
    unique
    references public.students(id)
    on delete cascade,

    cash numeric(18,2)
    default 1000000,

    total_value numeric(18,2)
    default 1000000,

    updated_at timestamptz
    default now()
);


-- ============================================
-- COMPANIES
-- ============================================

create table if not exists public.companies (

    id uuid
    primary key
    default gen_random_uuid(),

    symbol text
    unique
    not null,

    company_name text
    not null,

    sector text,

    exchange text
    default 'NSE',

    current_price numeric(18,2),

    previous_close numeric(18,2),

    fno_enabled boolean
    default false,

    lot_size integer,

    strike_step numeric(18,2),

    volatility numeric(10,6),

    active boolean
    default true,

    created_at timestamptz
    default now(),

    updated_at timestamptz
    default now()
);


-- ============================================
-- COMPANY PRICE HISTORY
-- ============================================

create table if not exists public.company_prices (

    id uuid
    primary key
    default gen_random_uuid(),

    company_id uuid
    references public.companies(id)
    on delete cascade,

    price numeric(18,2)
    not null,

    previous_close numeric(18,2),

    bid_price numeric(18,2),

    ask_price numeric(18,2),

    recorded_at timestamptz
    default now()
);


-- ============================================
-- ORDERS
-- ============================================

create table if not exists public.orders (

    id uuid
    primary key
    default gen_random_uuid(),

    student_id uuid
    references public.students(id)
    on delete cascade,

    symbol text
    not null,

    company_name text,

    side text
    not null
    check (
        side in ('BUY','SELL')
    ),

    quantity integer
    not null
    check(quantity > 0),

    price numeric(18,2)
    not null,

    total_value numeric(18,2)
    not null,

    status text
    default 'COMPLETED',

    ordered_at timestamptz
    default now()
);


-- ============================================
-- TRADE HISTORY
-- ============================================

create table if not exists public.trade_history (

    id uuid
    primary key
    default gen_random_uuid(),

    student_id uuid
    references public.students(id)
    on delete cascade,

    symbol text
    not null,

    company_name text,

    side text
    not null
    check (
        side in ('BUY','SELL')
    ),

    quantity integer
    not null,

    price numeric(18,2)
    not null,

    profit numeric(18,2)
    default 0,

    trade_date timestamptz
    default now()
);


-- ============================================
-- TEACHER ACTIONS
-- ============================================

create table if not exists public.teacher_actions (

    id uuid
    primary key
    default gen_random_uuid(),

    action_type text
    not null,

    student_id uuid
    references public.students(id)
    on delete set null,

    description text,

    created_at timestamptz
    default now()
);


-- ============================================
-- INDEXES
-- ============================================

create index if not exists
idx_orders_student
on public.orders(student_id);

create index if not exists
idx_trade_history_student
on public.trade_history(student_id);

create index if not exists
idx_companies_symbol
on public.companies(symbol);

create index if not exists
idx_company_prices_company
on public.company_prices(company_id);


-- ============================================
-- ROW LEVEL SECURITY
-- ============================================

alter table public.companies
enable row level security;

alter table public.company_prices
enable row level security;


-- ============================================
-- PUBLIC COMPANY READ
-- ============================================

drop policy if exists
"Public company read"
on public.companies;

create policy
"Public company read"
on public.companies

for select

to anon, authenticated

using (
    active = true
);


-- ============================================
-- PUBLIC PRICE READ
-- ============================================

drop policy if exists
"Public price read"
on public.company_prices;

create policy
"Public price read"
on public.company_prices

for select

to anon, authenticated

using (true);
