-- ==========================================
-- 2024 LOK SABHA ELECTION ANALYSIS DATABASE QUERIES
-- Author: [Your Name]
-- Description: SQL queries for extracting key metrics, voter turnout trends,
--              NOTA shares, and seat distributions from clean election datasets.
-- ==========================================

-- --------------------------------------------------
-- 1. DATABASE & SCHEMA SETUP
-- --------------------------------------------------

-- Create Database
CREATE DATABASE IF NOT EXISTS lok_sabha_election_2024;
USE lok_sabha_election_2024;

-- Table Schema for Master Dataset
-- (Matches the structure of Dataset/master_clean.csv)
CREATE TABLE IF NOT EXISTS master_election_data (
    state VARCHAR(100),
    constituency VARCHAR(100),
    candidate VARCHAR(150),
    party VARCHAR(150),
    party_alliance VARCHAR(100),
    total_votes INT,
    evm_votes INT,
    postal_votes INT,
    vote_share_percentage DECIMAL(5, 2),
    result VARCHAR(50),
    total_electors INT,
    turnout_percentage DECIMAL(5, 2),
    PRIMARY KEY (state, constituency, candidate)
);

-- Table Schema for Long-Form Votes Dataset
-- (Matches the structure of Dataset/votes_long_clean.csv)
CREATE TABLE IF NOT EXISTS votes_long_data (
    state VARCHAR(100),
    constituency VARCHAR(100),
    candidate VARCHAR(150),
    party VARCHAR(150),
    vote_type VARCHAR(50),
    votes INT,
    FOREIGN KEY (state, constituency, candidate) REFERENCES master_election_data(state, constituency, candidate)
);


-- --------------------------------------------------
-- 2. HIGH-LEVEL KEY PERFORMANCE INDICATORS (KPIs)
-- --------------------------------------------------

-- KPI 2.1: Total Constituencies
-- Placeholder: Insert query to find the total count of unique constituencies.
-- YOUR QUERY HERE:
SELECT COUNT(DISTINCT constituency) AS Total_Constituencies
FROM master_election_data;

-- KPI 2.2: Total Electorate (Total Registered Voters)
-- Placeholder: Insert query to find sum of registered electors across all unique constituencies.
-- YOUR QUERY HERE:
SELECT SUM(total_electors) AS Total_Electorate
FROM (
    SELECT DISTINCT state, constituency, total_electors
    FROM master_election_data
) AS unique_constituencies;

-- KPI 2.3: Total Votes Cast (Overall EVM + Postal)
-- Placeholder: Insert query to find total votes polled.
-- YOUR QUERY HERE:
SELECT SUM(total_votes) AS Total_Votes_Cast
FROM master_election_data;

-- KPI 2.4: Average Voter Turnout % (Across All Constituencies)
-- Placeholder: Insert query to calculate the average voter turnout percentage.
-- YOUR QUERY HERE:
SELECT ROUND(AVG(turnout_percentage), 2) AS Average_Voter_Turnout
FROM (
    SELECT DISTINCT state, constituency, turnout_percentage
    FROM master_election_data
) AS unique_constituencies;

-- KPI 2.5: Total NOTA (None of the Above) Votes Polled
-- Placeholder: Insert query to find the sum of votes polled for NOTA candidate.
-- YOUR QUERY HERE:
SELECT SUM(total_votes) AS Total_NOTA_Votes
FROM master_election_data
WHERE candidate = 'NOTA';



-- --------------------------------------------------
-- 3. DETAILED VISUALIZATION & ANALYSIS QUERIES
-- --------------------------------------------------

-- Query 3.1: Top 10 Constituencies by Turnout %
-- Placeholder: Find the 10 constituencies with the highest voter turnout percentages.
-- YOUR QUERY HERE:
SELECT DISTINCT state, constituency, turnout_percentage
FROM master_election_data
ORDER BY turnout_percentage DESC
LIMIT 10;

-- Query 3.2: Bottom 10 Constituencies by Turnout %
-- Placeholder: Find the 10 constituencies with the lowest voter turnout percentages.
-- YOUR QUERY HERE:
SELECT DISTINCT state, constituency, turnout_percentage
FROM master_election_data
ORDER BY turnout_percentage ASC
LIMIT 10;

-- Query 3.3: Average Turnout % Grouped by State
-- Placeholder: Retrieve state-wise average turnout percentages ordered from highest to lowest.
-- YOUR QUERY HERE:
SELECT state, ROUND(AVG(turnout_percentage), 2) AS Avg_Turnout_Percentage
FROM (
    SELECT DISTINCT state, constituency, turnout_percentage
    FROM master_election_data
) AS unique_constituencies
GROUP BY state
ORDER BY Avg_Turnout_Percentage DESC;

-- Query 3.4: Total Seats Won by Party / Alliance
-- Placeholder: Count how many candidates won ('result' = 'Won') grouped by party or alliance.
-- YOUR QUERY HERE:
-- Grouped by Alliance:
SELECT party_alliance, COUNT(*) AS Seats_Won
FROM master_election_data
WHERE result = 'Won'
GROUP BY party_alliance
ORDER BY Seats_Won DESC;

-- Grouped by Party:
SELECT party, COUNT(*) AS Seats_Won
FROM master_election_data
WHERE result = 'Won'
GROUP BY party
ORDER BY Seats_Won DESC;

-- Query 3.5: NOTA Vote Count and Share % by State
-- Placeholder: Extract the NOTA votes and their share percentage of total votes polled in each state.
-- YOUR QUERY HERE:
SELECT 
    state,
    SUM(CASE WHEN candidate = 'NOTA' THEN total_votes ELSE 0 END) AS NOTA_Votes,
    ROUND(
        SUM(CASE WHEN candidate = 'NOTA' THEN total_votes ELSE 0 END) * 100.0 / SUM(total_votes), 
        2
    ) AS NOTA_Share_Percentage
FROM master_election_data
GROUP BY state
ORDER BY NOTA_Votes DESC;

-- Query 3.6: Closest Contests (Margin of Victory <= 5000 votes)
-- Placeholder: Extract candidates who won and their victory margins over the runner-up.
-- YOUR QUERY HERE:
WITH RankedCandidates AS (
    SELECT 
        state,
        constituency,
        candidate,
        party,
        total_votes,
        ROW_NUMBER() OVER (PARTITION BY state, constituency ORDER BY total_votes DESC) AS rnk
    FROM master_election_data
)
SELECT 
    w.state,
    w.constituency,
    w.candidate AS Winner,
    w.party AS Winner_Party,
    w.total_votes AS Winner_Votes,
    ru.candidate AS Runner_Up,
    ru.party AS Runner_Up_Party,
    ru.total_votes AS Runner_Up_Votes,
    (w.total_votes - ru.total_votes) AS Victory_Margin
FROM RankedCandidates w
JOIN RankedCandidates ru 
  ON w.state = ru.state 
 AND w.constituency = ru.constituency 
 AND w.rnk = 1 
 AND ru.rnk = 2
WHERE (w.total_votes - ru.total_votes) <= 5000
ORDER BY Victory_Margin ASC;

-- Query 3.7: Absolute Majorities (Winners with > 50% Vote Share)
-- Placeholder: List candidates who secured more than 50% of the total votes polled in their constituency.
-- YOUR QUERY HERE:
SELECT state, constituency, candidate, party, vote_share_percentage
FROM master_election_data
WHERE result = 'Won' AND vote_share_percentage > 50.00
ORDER BY vote_share_percentage DESC;

