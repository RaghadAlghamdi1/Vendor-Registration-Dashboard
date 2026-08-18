SELECT
    table_name,
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name IN ('vendor_events', 'customer_events')
ORDER BY table_name, ordinal_position;
SELECT *
FROM public.vendor_events
LIMIT 10;
SELECT *
FROM public.customer_events
LIMIT 10;