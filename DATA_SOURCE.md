# Data Source and Reproduction

## Dataset

This project uses the public Kaggle competition dataset:

**M5 Forecasting - Accuracy**

Required files:

- `sales_train_evaluation.csv` or `sales_train_validation.csv`
- `calendar.csv`
- `sell_prices.csv`

Raw competition data are not included in this repository.

## Run on Kaggle

1. Create a new Kaggle Notebook.
2. Import `notebooks/00_FMCG_Project_All_in_One.ipynb`.
3. Select `Add Input`.
4. Add the official `M5 Forecasting - Accuracy` competition data.
5. Run all cells without changing the default parameters.

Default scope:

- FOODS category
- CA_1, CA_2 and CA_3
- latest 365 historical days
- top 200 SKUs for forecasting

## Outputs

The notebook creates:

- data-quality reports;
- performance and SKU tables;
- ABC-XYZ assortment decisions;
- validation metrics and future forecasts;
- Tableau-ready CSV files;
- resume and interview materials.