-- KO - Negative wait times are not supported
SELECT * FROM grab_spinlock(-1);

-- NULL input returns no row (function is STRICT)
SELECT * FROM grab_spinlock(NULL);

-- Timings are not deterministic, so check only plausibility. Without a
-- concurrent session holding the lock, it is acquired immediately.
SELECT acquire_time < interval '1 second' AS acquired_fast,
       total_time >= interval '0' AS total_non_negative
    FROM grab_spinlock(0);

SELECT total_time >= interval '100 ms' AS waited,
       total_time >= acquire_time AS total_includes_acquire
    FROM grab_spinlock(100);
