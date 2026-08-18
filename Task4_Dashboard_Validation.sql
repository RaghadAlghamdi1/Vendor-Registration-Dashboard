-- 1. Total Vendors
SELECT
    COUNT(DISTINCT vendor_id) AS total_vendors
FROM public.vendor_events;


-- 2. Pending Vendors
SELECT
    COUNT(DISTINCT vendor_id) AS pending_vendors
FROM public.vendor_events
WHERE is_closed = false;


-- 3. Registered Vendors
SELECT
    COUNT(DISTINCT vendor_id) AS registered_vendors
FROM public.vendor_events
WHERE is_closed = true;


-- 4. Average TAT (days) per vendor
SELECT
    SUM(event_specific_tat_days) / COUNT(DISTINCT vendor_id) AS average_tat_per_vendor
FROM public.vendor_events
WHERE
    closed_on >= TO_TIMESTAMP(
        '2025-08-17 00:00:00.000000',
        'YYYY-MM-DD HH24:MI:SS.US'
    )
    AND closed_on < TO_TIMESTAMP(
        '2026-08-17 00:00:00.000000',
        'YYYY-MM-DD HH24:MI:SS.US'
    )
LIMIT 50000;


-- 5. BU Team - Average TAT (days)
SELECT
    SUM(event_specific_tat_days) / COUNT(DISTINCT vendor_id) AS bu_team_average_tat
FROM public.vendor_events
WHERE
    closed_on >= TO_TIMESTAMP(
        '2025-08-17 00:00:00.000000',
        'YYYY-MM-DD HH24:MI:SS.US'
    )
    AND closed_on < TO_TIMESTAMP(
        '2026-08-17 00:00:00.000000',
        'YYYY-MM-DD HH24:MI:SS.US'
    )
    AND team = 'BUSINESS_TEAM'
LIMIT 50000;


-- 6. Validation Team - Average TAT (days)
SELECT
    SUM(event_specific_tat_days) / COUNT(DISTINCT vendor_id) AS validation_team_average_tat
FROM public.vendor_events
WHERE
    closed_on >= TO_TIMESTAMP(
        '2025-08-17 00:00:00.000000',
        'YYYY-MM-DD HH24:MI:SS.US'
    )
    AND closed_on < TO_TIMESTAMP(
        '2026-08-17 00:00:00.000000',
        'YYYY-MM-DD HH24:MI:SS.US'
    )
    AND team = 'VALIDATION_TEAM'
LIMIT 50000;


-- 7. Exceptional Approvals Count
SELECT
    COUNT(DISTINCT vendor_id) AS exceptional_approvals_count
FROM public.vendor_events
WHERE approval_type_normalized = 'Exceptional';


-- 8. Vendors Status Share
SELECT
    current_state,
    COUNT(DISTINCT vendor_id) AS vendor_count
FROM public.vendor_events
GROUP BY current_state
ORDER BY vendor_count DESC
LIMIT 100;


-- 9. Pending Vendor Count By Cluster By Period
SELECT
    business_unit,
    COUNT(DISTINCT vendor_id) AS pending_vendor_count
FROM public.vendor_events
WHERE is_closed IS FALSE
GROUP BY business_unit
ORDER BY pending_vendor_count DESC
LIMIT 10000;


-- 10. Registered Vendor Count By Cluster By Period
SELECT
    business_unit,
    COUNT(DISTINCT vendor_id) AS registered_vendor_count
FROM public.vendor_events
WHERE
    closed_on >= TO_TIMESTAMP(
        '2025-08-17 00:00:00.000000',
        'YYYY-MM-DD HH24:MI:SS.US'
    )
    AND closed_on < TO_TIMESTAMP(
        '2026-08-17 00:00:00.000000',
        'YYYY-MM-DD HH24:MI:SS.US'
    )
    AND is_closed IS TRUE
GROUP BY business_unit
ORDER BY registered_vendor_count DESC
LIMIT 10000;


-- 11. Exceptional Approvals By Cluster By Period
SELECT
    business_unit,
    COUNT(DISTINCT vendor_id) AS exceptional_approvals
FROM public.vendor_events
WHERE
    closed_on >= TO_TIMESTAMP(
        '2025-08-17 00:00:00.000000',
        'YYYY-MM-DD HH24:MI:SS.US'
    )
    AND closed_on < TO_TIMESTAMP(
        '2026-08-17 00:00:00.000000',
        'YYYY-MM-DD HH24:MI:SS.US'
    )
    AND approval_type_normalized = 'Exceptional'
GROUP BY business_unit
ORDER BY exceptional_approvals DESC
LIMIT 10000;