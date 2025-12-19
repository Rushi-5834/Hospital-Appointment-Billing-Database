# Performance Optimization Notes

## Issue Identified
Doctor appointment lookup queries were slow due to full table scans
when checking appointment conflicts for a given doctor and time.

## Root Cause
No composite index existed on the columns used in the WHERE clause:
- doctor_id
- appointment_time

As a result, MySQL performed a full table scan on the appointments table.

## Optimization Applied
A composite index was created on:

appointments(doctor_id, appointment_time)

This index matches the query access pattern used for:
- Appointment booking
- Doctor availability checks
- Conflict prevention triggers

## Verification Using EXPLAIN

### Before Optimization
- EXPLAIN showed: Full table scan
- Access type: ALL
- Higher estimated row count

(see: explain_plan_before.sql and related screenshot)

### After Optimization
- EXPLAIN showed: Index range scan
- Access type: range
- Reduced rows examined
- Optimizer used the composite index

(see: explain_plan_after.sql and related screenshot)

## Result
- Full table scans eliminated
- Faster appointment conflict checks
- Improved read performance with minimal write overhead

## Conclusion
Indexes were added based on real query patterns observed in the system.
The optimization balances read performance and write cost and reflects
a production-oriented database design approach.
