# Performance Optimization Notes

## Issue Identified
Doctor appointment lookup queries were slow due to full table scans.

## Root Cause
No composite index existed on:
- doctor_id
- appointment_time

## Optimization Applied
Created composite index:
appointments(doctor_id, appointment_time)

## Result
- Full table scan eliminated
- Index range scan used
- Faster appointment conflict checks

## Conclusion
Indexes were added based on real query patterns
to balance read performance and write overhead.
