# Bank Marketing Campaign Analysis

**Data:** Data: UCI Bank Marketing dataset (real campaign data from a Portuguese bank, Moro et al., 2014). Call duration is excluded because it is only known after the call. Findings show association, not proof of cause.

## Method
1. Load the CSV into SQLite (`build.py`).
2. Answer business questions in `sql/queries.sql` using aggregation, CASE banding and filters.
3. Visualize in the dashboard (`bank_marketing_dashboard.html`); rebuild it in Power BI or Tableau for your portfolio.

## Key insights and recommendations
- Clients who said yes in a previous campaign convert at 64.7%, versus 9.2% for clients with no history.
- Students (28.7%) and retired clients (22.8%) convert far above blue-collar workers (7.3%). Clients aged 60+ convert at 33.6%, though that group is only 1,784 contacts.
- May holds 13,766 contacts (30% of all calls) but converts at just 6.7%. March, September, October and December convert at 44-52%, on far fewer calls.
- Contacts with unknown contact type convert at 4.1%, versus 14.9% on cellular.
- Recommendations: prioritize prior-success, retired and student segments, shift call volume out of May, and fix missing contact-channel data.

## Run
`python build.py bank_marketing <csv_file> <table_name>`
