create database ipl_roi_2024;
use ipl_roi_2024;


SELECT 'dim_players' AS table_name, COUNT(*) AS row_count FROM dim_players
UNION ALL
SELECT 'dim_teams', COUNT(*) FROM dim_teams
UNION ALL
SELECT 'fact_auction_roi', COUNT(*) FROM fact_auction_roi
UNION ALL
SELECT 'fact_batting_phase', COUNT(*) FROM fact_batting_phase
UNION ALL
SELECT 'fact_bowling_phase', COUNT(*) FROM fact_bowling_phase;


select t.team, t.players_bought, t.total_spend_cr,
round(sum(r.total_runs),0) as total_hist_runs,
round(sum(r.total_wickets),0) as total_hist_wickets
from dim_teams t
join dim_players p on
t.team = p.team
left join fact_auction_roi r on p.match_key = r.match_key
group by t.team, t.players_bought, t.total_spend_cr
order by t.total_spend_cr desc;



-- 2. Categorize Auction Buys into ROI Tiers (CASE WHEN)
SELECT
    players,
    team,
    type,
    price_cr,
    total_runs,
    total_wickets,
    CASE
        WHEN has_ipl_history = 0 THEN 'No History / Rookie'
        WHEN price_cr >= 10 THEN 'Premium Gamble'
        WHEN price_cr <= 2 AND (COALESCE(total_runs, 0) >= 500 OR COALESCE(total_wickets, 0) >= 25) THEN 'Potential Value Pick'
        ELSE 'Standard Buy'
    END AS roi_tier
FROM fact_auction_roi
ORDER BY price_cr DESC;

-- 3. Top Death-Overs Batters by Strike Rate (CTE + Window Function)
WITH death_bat AS (
    SELECT
        p.players,
        p.team,
        p.price_cr,
        b.runs,
        b.balls_faced,
        b.strike_rate,
        DENSE_RANK() OVER (ORDER BY b.strike_rate DESC) AS sr_rank
    FROM fact_batting_phase b
    JOIN dim_players p ON b.match_key = p.match_key
    WHERE b.phase = 'Death' AND b.balls_faced >= 50
)
SELECT *
FROM death_bat
WHERE sr_rank <= 5;



-- 4. Best Powerplay & Death-Overs Bowlers by Economy
SELECT
    p.players,
    p.team,
    p.price_cr,
    b.phase,
    b.wickets,
    b.balls_bowled,
    b.economy
FROM fact_bowling_phase b
JOIN dim_players p ON b.match_key = p.match_key
WHERE b.phase IN ('Powerplay', 'Death') AND b.balls_bowled >= 60
ORDER BY b.phase, b.economy ASC;