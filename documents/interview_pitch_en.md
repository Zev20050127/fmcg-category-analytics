# Interview Project Pitch

This project simulates the work of a data analyst supporting an FMCG Category Management team. I integrated retail sales, price and calendar data into approximately 1,573,515 SKU-store-date records and established data-quality checks before building store-, department- and SKU-level performance metrics.

I then applied an ABC-XYZ framework to 1,437 food SKUs. ABC measured estimated-revenue contribution, while XYZ measured weekly demand stability. The analysis identified 436 core and variability-managed core products, contributing approximately 68.63% of estimated revenue, together with 81 growth opportunities, 11 high-value volatile SKUs and 4 potential rationalisation candidates requiring manual review.

For forecasting, I selected the top 200 SKUs by estimated revenue and conducted a time-based 28-day backtest. I compared Seasonal Naive, a 28-day Moving Average and LightGBM. The machine-learning model achieved a WAPE of 36.52%, improving on the strongest simple baseline by 13.87%. I finally delivered SKU-store forecasts, assortment decision labels and Tableau-ready datasets. The value of the project is the complete and reproducible decision workflow rather than model complexity alone.
