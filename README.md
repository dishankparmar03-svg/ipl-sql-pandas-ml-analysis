# ipl-sql-pandas-ml-analysis
SQL, pandas and logistic regression analysis of IPL match data

# IPL Match Analysis: SQL, pandas and ML

Analysis of IPL matches and ball-by-ball data to answer questions about
teams, batters, venues and the effect of the toss.

**Dataset:** [IPL dataset on Kaggle](https://www.kaggle.com/datasets/patrickb1912/ipl-complete-dataset-20082020)

## What's inside
- `01_sql_queries.sql`: queries using GROUP BY, HAVING, JOIN, CTEs and CASE
- `02_pandas_analysis.ipynb`: the same questions answered in pandas
- `03_ml_toss_prediction.ipynb`: logistic regression to predict whether
  the toss winner wins the match

## Key findings
- Mumbai Indians won the most matches (144), followed by Chennai Super Kings (138)
  and Kolkata Knight Riders (131).
- Virat Kohli is the top run scorer with 8,014 runs, ahead of Shikhar Dhawan (6,769)
  and Rohit Sharma (6,630). Chris Gayle hit the most sixes (359).
- Eden Gardens had the highest total runs (23,658) across 77 matches, with
  Wankhede Stadium close behind (23,407 across 73 matches).
- Toss winners won 50.6% of matches (554 of 1,095), so the toss gives almost no edge.
- Logistic regression test accuracy: 49.1%, against a baseline of 50.9% from always
  guessing "toss winner wins". The model did not beat the baseline.

## Takeaway
Team names and toss decision don't predict whether the toss winner wins. The
toss is close to a coin flip in terms of match outcome. I removed the `winner`
column from the features because it caused data leakage and gave a misleading
near-perfect score.

## Tools
SQLite, Python, pandas, scikit-learn, Google Colab
