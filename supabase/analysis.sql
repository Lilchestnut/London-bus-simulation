-- Request Stop · example analysis queries
-- Run these in Supabase → SQL Editor once you have sessions.

-- 1. Overview: how many testers got on, and how long it took
select count(*)                                              as sessions,
       count(*) filter (where success)                       as got_on,
       round(100.0 * count(*) filter (where success) / nullif(count(*), 0)) as pct_got_on,
       percentile_cont(0.5) within group (order by total_time_s) filter (where success) as median_time_to_board_s,
       round(avg(buses_passed), 1)                           as avg_buses_missed
from sessions;

-- 2. Does experience with London buses change behaviour?
select coalesce(bus_familiarity, 'not answered')            as london_buses,
       count(*)                                              as testers,
       count(*) filter (where success)                       as got_on,
       round(avg(buses_passed), 1)                           as avg_buses_missed,
       percentile_cont(0.5) within group (order by first_hand_raise_s) as median_first_hand_s,
       count(*) filter (where sign_opens > 0)                as opened_sign
from sessions
group by 1
order by 1;

-- 3. Did reading the stop sign help?
select sign_opens > 0                                        as opened_sign,
       count(*)                                              as testers,
       round(avg(buses_passed), 1)                           as avg_buses_missed,
       percentile_cont(0.5) within group (order by total_time_s) filter (where success) as median_time_to_board_s
from sessions
group by 1;

-- 4. Remote vs in-person (is the remote data comparable?)
select source, count(*) as testers,
       count(*) filter (where success) as got_on,
       round(avg(total_time_s), 1)     as avg_time_s
from sessions
group by source;

-- 5. Every hand raise, from the event log
select s.tester,
       (e->>'t')::numeric               as at_s,
       e->>'detail'                     as detail
from sessions s,
     jsonb_array_elements(s.log) as e
where e->>'event' = 'Raised hand'
order by s.tester, at_s;

-- 6. The open answers, side by side
select tester, bus_familiarity, result, answer_hand, answer_sign
from sessions
where answer_hand is not null or answer_sign is not null
order by created_at;
