# Bank Marketing Campaign Analysis

**Live dashboard:** https://shubhammarwade.github.io/bank_marketing/

**Business question:** Which customers and conditions lead to term-deposit sign-ups, and where is call effort being wasted?

**Data:** UCI Bank Marketing dataset (real campaign data from a Portuguese bank, Moro et al., 2014), 45,211 customer contacts. Call duration is excluded because it is only known after the call.

**Tools:** SQL (SQLite), Python, Pandas, HTML/Chart.js dashboard

## Key insights
- Overall conversion is 11.7%.
- Clients who said yes in a previous campaign convert at 64.7%, versus 9.2% for clients with no history.
- Students (28.7%) and retired clients (22.8%) convert far above blue-collar workers (7.3%). Clients aged 60+ convert at 33.6% (1,784 contacts).
- May holds 13,766 contacts (30% of all calls) but converts at only 6.7%. March, September, October and December convert at 44-52% on far fewer calls.
- Contacts with unknown contact type convert at 4.1%, versus 14.9% on cellular.

## Recommendations
- Prioritize prior-success, retired and student segments.
- Shift call volume out of May toward higher-converting months.
- Fix missing contact-channel data.

*These findings show association, not proof of cause.*

## Project structure
- `data/` source CSV and exported query results
- `sql/queries.sql` all analysis queries (aggregation, CASE banding, ordering)
- `build.py` loads the CSV into SQLite, runs the queries, exports `results.json`
- `index.html` dashboard

## Run
```
pip install pandas
python build.py . bank_marketing.csv bank
```
