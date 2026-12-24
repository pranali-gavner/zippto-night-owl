Zippto Night Owl — Full Analysis Report
Prepared by: Pranali Sahebrao Gavner
M1: Data Quality Audit
Raw rows: `340,249` (UTC `Z` rows in `legacy_pos`: `102,224`)
Test orders removed (`is_test=True`): `917`
Duplicate `order_id` rows removed: `3,685`
City spelling/casing variations normalized: `102,084`
Final cleaned delivered orders (all 16 weeks): `316,981`
Experiment SRM check: `free_delivery=21098`, `control=20902`, chi2=`0.91`, p=`0.3389`
M3: Answers Table (Q1–Q12)
question_id	question	answer	method_summary
Q1	Delivered orders after cleaning (all 16 weeks)	316981	COUNT(*) FROM delivered_orders_16w
Q2	Net GMV by city since launch (ranked)	Bengaluru: ₹32,119,888.75; Mumbai: ₹29,161,024.59; Gurugram: ₹17,013,914.02; Hyderabad: ₹16,812,980.89	SUM(gmv) - ABS(SUM(refund_gmv)) GROUP BY city
Q3	Share of orders since launch that are night orders (%)	16.89%	AVG(is_night) * 100
Q4	AOV (GMV) of night and day orders since launch	Night: ₹475.08, Day: ₹575.30	AVG(gmv) GROUP BY time_band
Q5	On-time % for night and day orders since launch	Night: 80.31%, Day: 66.58%	AVG(delivered_minutes <= promised_minutes) * 100
Q6	Contribution margin per order (night & day)	Night: ₹-21.52, Day: ₹97.17	(net_rev - rider - pkg - store_night_cost) / orders
Q7	City with most negative CM per night order	Hyderabad (₹-52.14)	MIN(night_cm_per_order) GROUP BY city
Q8	Night repeat rate (2+ orders among night customers)	85.72%	AVG(orders >= 2) among night buyers
Q9	Refund rate (refunded GMV as % of GMV)	Night: 3.71%, Day: 1.66%	ABS(refund_gmv) / delivered_gmv * 100
Q10	Duplicate order rows removed	3685	COUNT(*) removed by order_id dedup
Q11	Raw rows with timestamps in UTC	102224	COUNT(*) WHERE created_at LIKE '%Z%'
Q12	Experiment night orders/user & % lift	free_delivery: 0.7467, control: 0.6501, lift: 14.85%	Welch t-test on user-level night order counts
M7: AI Judgment
Where AI helped: Rapidly drafting SQL/Python templates, structuring the CFO memo, and summarizing city/experiment tables.
How verified: Cross-checked raw vs. cleaned counts, `source\_system` UTC flags, refund rows (`REFUNDED`), and `cost\_sheet.json` formulas directly in Python.
One place AI was wrong: Initial generic templates assumed `refund\_amt` was a column on delivered orders and omitted zero-order store-nights, whereas the dataset stores refunds as separate negative rows (`status='REFUNDED'`) and requires joining `stores.csv` (`night\_enabled=True`) across all launch nights.
