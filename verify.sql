-- Verification queries; expected results are recorded below.
SELECT COUNT(*) AS dark_store_count FROM dark_stores; -- 13
SELECT COUNT(*) AS hour_band_count FROM hour_bands; -- 17
SELECT COUNT(*) AS order_count FROM orders; -- 6000
SELECT status, COUNT(*) AS order_count FROM orders GROUP BY status ORDER BY status;
-- Expected: Cancelled 384; Delivered 5616.
