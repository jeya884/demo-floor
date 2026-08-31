-- ============================================
-- CREATE 175 STUDENTS
-- ============================================

insert into public.students
(
    roll_number,
    name,
    password
)

select

    '25MBA' ||
    lpad(n::text, 2, '0'),

    'MBA Student ' ||
    lpad(n::text, 2, '0'),

    '25MBA' ||
    lpad(n::text, 2, '0')

from generate_series(1,175) n

on conflict (roll_number)
do nothing;


-- ============================================
-- CREATE PORTFOLIOS
-- ============================================

insert into public.student_portfolios
(
    student_id,
    cash,
    total_value
)

select

    id,
    1000000,
    1000000

from public.students

on conflict (student_id)
do nothing;
