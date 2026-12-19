# IPL 2024 Auction ROI & Player Phase Scouting Dashboard

An end-to-end **SQL + Power BI** analytics project evaluating player auction valuations against historical phase-wise IPL performance (Powerplay, Middle, and Death overs).

![Dashboard Preview](dashboard_preview.png)

## Tech Stack
- **Database:** SQL Server Express (`ipl_roi_2024`)
- **Data Cleaning & Prep:** Python (Pandas)
- **Data Modeling:** Power BI (Star/Galaxy Schema, Import Mode)
- **Visualization:** Power BI Desktop (CSK-inspired broadcast UI theme)

## Data Model Architecture
Structured with **5 tables** connected via single-direction filtering from dimension tables to avoid double-counting auction prices across batting and bowling phases:
- **Dimensions:** `dim_teams`, `dim_players`
- **Facts:** `fact_auction_roi`, `fact_batting_phase`, `fact_bowling_phase`

## Key Features
- **Interactive Scouting Slicers:** Filter seamlessly by Franchise (`team`) and individual `player` with instant search.
- **Phase-Based Analytics:** Side-by-side breakdown of **Powerplay, Middle, and Death** overs for Batting (Runs, Strike Rate) and Bowling (Wickets, Economy).
- **Broadcast-Style UI:** Custom CSK color palette (`#F9CD05`, `#1D418C`, `#00ADEF`, `#F15C19`) with KPI summary cards and a dynamic player table.

## How to View
1. Download `IPL_2024_Auction_ROI.pbix`.
2. Open it with **Power BI Desktop** (data is packaged via Import mode—no local SQL Server required).
