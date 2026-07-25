# 🗳️ SQL Query Execution Results

This report presents the execution results of the SQL queries you wrote on the cleaned datasets.

## 📊 Phase 1 - Query 1: Show first 10 rows from master
**SQL Query:**
```sql
SELECT `State Name`, `PC NAME`, `Polling Stations`, `Electors Total`, `Voters Total`, `VOTER TURN OUT (%)_x` FROM master LIMIT 10;
```

**Result:**

| State Name     | PC NAME         | Polling Stations | Electors Total | Voters Total | VOTER TURN OUT (%)_x |
| -------------- | --------------- | ---------------- | -------------- | ------------ | -------------------- |
| Andhra Pradesh | Araku (ST)      | 2052             | 1557153        | 1143013      | 74.87                |
| Andhra Pradesh | Srikakulam      | 2049             | 1646686        | 1214128      | 75.37                |
| Andhra Pradesh | Vizianagaram    | 1886             | 1590994        | 1285322      | 82.19                |
| Andhra Pradesh | Visakhapatnam   | 1962             | 1931398        | 1370560      | 72.03                |
| Andhra Pradesh | Anakapalle      | 1828             | 1601365        | 1309601      | 82.97                |
| Andhra Pradesh | Kakinada        | 1640             | 1634921        | 1312770      | 81.43                |
| Andhra Pradesh | Amalapuram (SC) | 1644             | 1532229        | 1284957      | 84.97                |
| Andhra Pradesh | Rajahmundry     | 1577             | 1623852        | 1313891      | 81.85                |
| Andhra Pradesh | Narsapuram      | 1463             | 1473811        | 1217351      | 83.63                |
| Andhra Pradesh | Eluru           | 1744             | 1638116        | 1370775      | 84.73                |

---

## 📊 Phase 1 - Query 3: Show only State Name and PC Name
**SQL Query:**
```sql
SELECT `State Name`, `PC NAME` FROM master LIMIT 10;
```

**Result:**

| State Name     | PC NAME         |
| -------------- | --------------- |
| Andhra Pradesh | Araku (ST)      |
| Andhra Pradesh | Srikakulam      |
| Andhra Pradesh | Vizianagaram    |
| Andhra Pradesh | Visakhapatnam   |
| Andhra Pradesh | Anakapalle      |
| Andhra Pradesh | Kakinada        |
| Andhra Pradesh | Amalapuram (SC) |
| Andhra Pradesh | Rajahmundry     |
| Andhra Pradesh | Narsapuram      |
| Andhra Pradesh | Eluru           |

---

## 📊 Phase 1 - Query 4: Show constituencies from Uttar Pradesh
**SQL Query:**
```sql
SELECT `State Name`, `PC NAME`, `Polling Stations`, `Electors Total`, `Voter Turnout (%)_x` FROM (SELECT *, `VOTER TURN OUT (%)_x` AS `Voter Turnout (%)_x` FROM master) WHERE `State Name` = 'Uttar Pradesh' LIMIT 10;
```

**Result:**

| State Name    | PC NAME       | Polling Stations | Electors Total | Voter Turnout (%)_x |
| ------------- | ------------- | ---------------- | -------------- | ------------------- |
| Uttar Pradesh | Saharanpur    | 1926             | 1857816        | 66.23               |
| Uttar Pradesh | Kairana       | 1750             | 1727579        | 62.52               |
| Uttar Pradesh | Muzaffarnagar | 1698             | 1823717        | 59.16               |
| Uttar Pradesh | Bijnor        | 1837             | 1743213        | 58.79               |
| Uttar Pradesh | Nagina (SC)   | 1788             | 1647310        | 60.80               |
| Uttar Pradesh | Moradabad     | 2133             | 2062642        | 62.24               |
| Uttar Pradesh | Rampur        | 1789             | 1733243        | 55.89               |
| Uttar Pradesh | Sambhal       | 1995             | 1899292        | 62.96               |
| Uttar Pradesh | Amroha        | 1856             | 1720677        | 64.58               |
| Uttar Pradesh | Meerut        | 2042             | 2005669        | 59.01               |

---

## 📊 Phase 1 - Query 5: Show constituencies with turnout above 80%
**SQL Query:**
```sql
SELECT `PC NAME`, `State Name`, `VOTER TURN OUT (%)_x` FROM master WHERE `VOTER TURN OUT (%)_x` > 80 LIMIT 10;
```

**Result:**

| PC NAME         | State Name     | VOTER TURN OUT (%)_x |
| --------------- | -------------- | -------------------- |
| Vizianagaram    | Andhra Pradesh | 82.19                |
| Anakapalle      | Andhra Pradesh | 82.97                |
| Kakinada        | Andhra Pradesh | 81.43                |
| Amalapuram (SC) | Andhra Pradesh | 84.97                |
| Rajahmundry     | Andhra Pradesh | 81.85                |
| Narsapuram      | Andhra Pradesh | 83.63                |
| Eluru           | Andhra Pradesh | 84.73                |
| Machilipatnam   | Andhra Pradesh | 85.42                |
| Vijayawada      | Andhra Pradesh | 80.44                |
| Guntur          | Andhra Pradesh | 80.16                |

---

## 📊 Phase 1 - Query 6: Show the top 10 constituencies by turnout
**SQL Query:**
```sql
SELECT `PC NAME`, `State Name`, `VOTER TURN OUT (%)_x` FROM master ORDER BY `VOTER TURN OUT (%)_x` DESC LIMIT 10;
```

**Result:**

| PC NAME        | State Name        | VOTER TURN OUT (%)_x |
| -------------- | ----------------- | -------------------- |
| Dhubri         | Assam             | 92.30                |
| Ongole         | Andhra Pradesh    | 88.32                |
| Chittoor (SC)  | Andhra Pradesh    | 86.76                |
| Narsaraopet    | Andhra Pradesh    | 86.68                |
| Bapatla (SC)   | Andhra Pradesh    | 86.57                |
| Arunachal East | Arunachal Pradesh | 86.18                |
| Bishnupur (SC) | West Bengal       | 86.13                |
| Hindupur       | Andhra Pradesh    | 85.91                |
| Machilipatnam  | Andhra Pradesh    | 85.42                |
| Barpeta        | Assam             | 85.40                |

---

## 📊 Phase 2 - Query 1: Count the total number of constituencies
**SQL Query:**
```sql
SELECT COUNT(*) AS Total_Constituencies FROM master;
```

**Result:**

| Total_Constituencies |
| -------------------- |
| 542                  |

---

## 📊 Phase 2 - Query 2: Count how many states/UTs are present
**SQL Query:**
```sql
SELECT COUNT(DISTINCT `State Name`) AS Total_States FROM master;
```

**Result:**

| Total_States |
| ------------ |
| 36           |

---

## 📊 Phase 2 - Query 3: Average voter turnout of the entire country
**SQL Query:**
```sql
SELECT AVG(`VOTER TURN OUT (%)_x`) AS Average_Turnout FROM master;
```

**Result:**

| Average_Turnout |
| --------------- |
| 66.87           |

---

## 📊 Phase 2 - Query 4: Highest turnout
**SQL Query:**
```sql
SELECT MAX(`VOTER TURN OUT (%)_x`) AS Highest_Turnout FROM master;
```

**Result:**

| Highest_Turnout |
| --------------- |
| 92.30           |

---

## 📊 Phase 2 - Query 5: Lowest turnout
**SQL Query:**
```sql
SELECT MIN(`VOTER TURN OUT (%)_x`) AS Lowest_Turnout FROM master;
```

**Result:**

| Lowest_Turnout |
| -------------- |
| 38.68          |

---

## 📊 Phase 3 - Query 6: Average turnout by state
**SQL Query:**
```sql
SELECT `State Name`, ROUND(AVG(`VOTER TURN OUT (%)_x`), 2) AS Avg_Turnout FROM master GROUP BY `State Name` ORDER BY Avg_Turnout DESC LIMIT 10;
```

**Result:**

| State Name        | Avg_Turnout |
| ----------------- | ----------- |
| Lakshadweep       | 84.98       |
| Sikkim            | 83.26       |
| Andhra Pradesh    | 81.89       |
| Tripura           | 81.80       |
| Arunachal Pradesh | 81.77       |
| Assam             | 81.21       |
| West Bengal       | 79.44       |
| Puducherry        | 79.24       |
| Manipur           | 78.33       |
| Meghalaya         | 77.88       |

---

## 📊 Phase 3 - Query 7: Number of constituencies in each state
**SQL Query:**
```sql
SELECT `State Name`, COUNT(*) AS Constituencies FROM master GROUP BY `State Name` ORDER BY Constituencies DESC LIMIT 10;
```

**Result:**

| State Name     | Constituencies |
| -------------- | -------------- |
| Uttar Pradesh  | 80             |
| Maharashtra    | 48             |
| West Bengal    | 42             |
| Bihar          | 40             |
| Tamil Nadu     | 39             |
| Madhya Pradesh | 29             |
| Karnataka      | 28             |
| Rajasthan      | 25             |
| Gujarat        | 25             |
| Andhra Pradesh | 25             |

---

## 📊 Phase 3 - Query 8: Average electors by state
**SQL Query:**
```sql
SELECT `State Name`, ROUND(AVG(`Electors Total`), 0) AS Avg_Electors FROM master GROUP BY `State Name` ORDER BY Avg_Electors DESC LIMIT 10;
```

**Result:**

| State Name     | Avg_Electors |
| -------------- | ------------ |
| NCT OF Delhi   | 2173520.00   |
| Rajasthan      | 2140320.00   |
| Haryana        | 2018791.00   |
| Karnataka      | 1956155.00   |
| Telangana      | 1954842.00   |
| Madhya Pradesh | 1954098.00   |
| Maharashtra    | 1938787.00   |
| Bihar          | 1931489.00   |
| Uttar Pradesh  | 1930039.00   |
| Gujarat        | 1920398.00   |

---

## 📊 Phase 3 - Query 9: Total postal votes by state
**SQL Query:**
```sql
SELECT `State Name`, SUM(`Postal Votes`) AS Total_Postal_Votes FROM master GROUP BY `State Name` ORDER BY Total_Postal_Votes DESC LIMIT 10;
```

**Result:**

| State Name     | Total_Postal_Votes |
| -------------- | ------------------ |
| Andhra Pradesh | 510682             |
| Rajasthan      | 375876             |
| Tamil Nadu     | 310509             |
| Gujarat        | 307451             |
| West Bengal    | 292574             |
| Uttar Pradesh  | 275114             |
| Kerala         | 256069             |
| Maharashtra    | 239229             |
| Telangana      | 218109             |
| Jharkhand      | 181603             |

---

## 📊 Phase 3 - Query 10: Top 10 states by average turnout
**SQL Query:**
```sql
SELECT `State Name`, ROUND(AVG(`VOTER TURN OUT (%)_x`), 2) AS Avg_Turnout FROM master GROUP BY `State Name` ORDER BY Avg_Turnout DESC LIMIT 10;
```

**Result:**

| State Name        | Avg_Turnout |
| ----------------- | ----------- |
| Lakshadweep       | 84.98       |
| Sikkim            | 83.26       |
| Andhra Pradesh    | 81.89       |
| Tripura           | 81.80       |
| Arunachal Pradesh | 81.77       |
| Assam             | 81.21       |
| West Bengal       | 79.44       |
| Puducherry        | 79.24       |
| Manipur           | 78.33       |
| Meghalaya         | 77.88       |

---

## 📊 Phase 4 - Query 1: States with average turnout greater than 75%
**SQL Query:**
```sql
SELECT `State Name`, ROUND(AVG(`VOTER TURN OUT (%)_x`), 2) AS Avg_Turnout FROM master GROUP BY `State Name` HAVING AVG(`VOTER TURN OUT (%)_x`) > 75 ORDER BY Avg_Turnout DESC;
```

**Result:**

| State Name        | Avg_Turnout |
| ----------------- | ----------- |
| Lakshadweep       | 84.98       |
| Sikkim            | 83.26       |
| Andhra Pradesh    | 81.89       |
| Tripura           | 81.80       |
| Arunachal Pradesh | 81.77       |
| Assam             | 81.21       |
| West Bengal       | 79.44       |
| Puducherry        | 79.24       |
| Manipur           | 78.33       |
| Meghalaya         | 77.88       |
| Goa               | 77.01       |

---

## 📊 Phase 4 - Query 2: States with more than 20 constituencies
**SQL Query:**
```sql
SELECT `State Name`, COUNT(*) AS Total_Constituencies FROM master GROUP BY `State Name` HAVING COUNT(*) > 20 ORDER BY Total_Constituencies DESC;
```

**Result:**

| State Name     | Total_Constituencies |
| -------------- | -------------------- |
| Uttar Pradesh  | 80                   |
| Maharashtra    | 48                   |
| West Bengal    | 42                   |
| Bihar          | 40                   |
| Tamil Nadu     | 39                   |
| Madhya Pradesh | 29                   |
| Karnataka      | 28                   |
| Rajasthan      | 25                   |
| Gujarat        | 25                   |
| Andhra Pradesh | 25                   |
| Odisha         | 21                   |

---

## 📊 Phase 4 - Query 4: States having total postal votes above 50,000
**SQL Query:**
```sql
SELECT `State Name`, SUM(`Postal Votes`) AS Postal_Votes FROM master GROUP BY `State Name` HAVING SUM(`Postal Votes`) > 50000 ORDER BY Postal_Votes DESC;
```

**Result:**

| State Name        | Postal_Votes |
| ----------------- | ------------ |
| Andhra Pradesh    | 510682       |
| Rajasthan         | 375876       |
| Tamil Nadu        | 310509       |
| Gujarat           | 307451       |
| West Bengal       | 292574       |
| Uttar Pradesh     | 275114       |
| Kerala            | 256069       |
| Maharashtra       | 239229       |
| Telangana         | 218109       |
| Jharkhand         | 181603       |
| Karnataka         | 178237       |
| Bihar             | 161878       |
| Odisha            | 150733       |
| Assam             | 126306       |
| Madhya Pradesh    | 124809       |
| Uttarakhand       | 92532        |
| Himachal Pradesh  | 80658        |
| Haryana           | 65862        |
| Punjab            | 64299        |
| Jammu and Kashmir | 50999        |

---

## 📊 Phase 5 - Query 5: Total votes received by each candidate
**SQL Query:**
```sql
SELECT Candidate, SUM(Votes) AS Total_Votes FROM votes_long GROUP BY Candidate ORDER BY Total_Votes DESC LIMIT 15;
```

**Result:**

| Candidate                  | Total_Votes |
| -------------------------- | ----------- |
| ATUL GARG                  | 133095      |
| DOLLY SHARMA               | 71700       |
| NAND KISHOR PUNDIR         | 13738       |
| RAVI KUMAR PANCHAL         | 191         |
| AVDESH KUMAR               | 154         |
| NAMAHA                     | 147         |
| AURANGJEB                  | 122         |
| ANAND KUMAR                | 117         |
| NATTHUSINGH CHAUDHARY      | 111         |
| ANSUL GUPTA                | 102         |
| POOJA SAXENA               | 99          |
| DHIRENDRA SINGH BHADAURIYA | 75          |
| KAVITA                     | 65          |
| ABHISHEK PUNDIR            | 53          |

---

## 📊 Phase 5 - Query 6: Top 5 candidates by votes
**SQL Query:**
```sql
SELECT Candidate, SUM(Votes) AS Total_Votes FROM votes_long GROUP BY Candidate ORDER BY Total_Votes DESC LIMIT 5;
```

**Result:**

| Candidate          | Total_Votes |
| ------------------ | ----------- |
| ATUL GARG          | 133095      |
| DOLLY SHARMA       | 71700       |
| NAND KISHOR PUNDIR | 13738       |
| RAVI KUMAR PANCHAL | 191         |
| AVDESH KUMAR       | 154         |

---

## 📊 Phase 5 - Query 7: Candidates with more than 10,000 votes
**SQL Query:**
```sql
SELECT Candidate, SUM(Votes) AS Total_Votes FROM votes_long GROUP BY Candidate HAVING SUM(Votes) > 10000 ORDER BY Total_Votes DESC LIMIT 15;
```

**Result:**

| Candidate          | Total_Votes |
| ------------------ | ----------- |
| ATUL GARG          | 133095      |
| DOLLY SHARMA       | 71700       |
| NAND KISHOR PUNDIR | 13738       |

---

## 📊 Phase 5 - Query 8: Number of polling stations in votes_long
**SQL Query:**
```sql
SELECT COUNT(DISTINCT `Polling Station`) AS Total_Polling_Stations FROM votes_long;
```

**Result:**

| Total_Polling_Stations |
| ---------------------- |
| 492                    |

---

