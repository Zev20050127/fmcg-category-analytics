# Tableau Public 仪表盘搭建指南

## 建议数据源

优先上传 `tableau_data` 文件夹中的CSV，不需要上传完整主表。

## Dashboard 1：Executive Overview

使用文件：

- `01_executive_kpi.csv`
- `02_store_performance.csv`
- `03_department_performance.csv`
- `04_weekly_trend.csv`

建议组件：

- KPI卡片：总销量、估算销售额、SKU数、平均售价、价格覆盖率；
- 周度估算销售额趋势；
- 门店估算销售额排名；
- 食品部门估算销售额贡献；
- 日期、门店和部门筛选器。

标题建议：

`FMCG Category Performance Overview`

核心结论：

- 分析覆盖3家门店和1,437个食品SKU；
- CA_3为历史销售规模最大的门店；
- FOODS_3为主要销售驱动部门。

## Dashboard 2：SKU Portfolio and Assortment

使用文件：

- `05_sku_portfolio.csv`
- `06_decision_summary.csv`
- `07_store_assortment.csv`

建议组件：

- ABC-XYZ九宫格；
- 决策标签SKU数量；
- 销售额与需求波动散点图；
- SKU明细表；
- 门店、部门、ABC、XYZ和决策标签筛选器。

重点标签：

- Core SKU
- High-value Volatile SKU
- Growth Opportunity
- Stable Niche SKU
- Potential Rationalization
- Monitor

核心结论：

- 核心及波动管理核心商品共436个，贡献约68.63%的估算销售额；
- 增长机会81个；
- 潜在组合缩减候选4个。

## Dashboard 3：Store-level Assortment

使用文件：

- `07_store_assortment.csv`

建议组件：

- 各门店ABC-XYZ分布；
- 同一SKU在不同门店的分类差异；
- Store Core SKU与Store Rationalization Review数量；
- 门店、部门和商品筛选器。

业务表达：

同一SKU在不同门店可能具有不同价值，因此门店策略不应一刀切。

## Dashboard 4：Forecast and Model Performance

使用文件：

- `08_model_metrics.csv`
- `09_forecast_by_store.csv`
- `10_forecast_by_item.csv`
- `11_daily_future_forecast.csv`
- `12_future_28d_detail.csv`

建议组件：

- 三个模型WAPE对比；
- 未来28天每日需求趋势；
- 门店未来预测销量；
- 未来需求Top SKU；
- 模型、门店、部门、SKU和日期筛选器。

核心结论：

- 最佳模型：Machine Learning；
- 验证WAPE：36.52%；
- 机器学习相较最佳简单基准改善：13.87%；
- 未来28天预测销量：约117,232件。

## 设计原则

- 每页只回答一个主要业务问题；
- KPI卡片控制在4—6个；
- 使用统一字体、间距和数字格式；
- 百分比保留1—2位小数；
- 估算销售额明确标注为Estimated Revenue；
- Potential Rationalization明确标注为Review Candidate，不直接写Delist；
- 所有结论均保留数据限制说明。