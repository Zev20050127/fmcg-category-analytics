# 快消品品类经营分析与商品组合优化

## 项目简介

本项目模拟快消品品类管理团队的数据分析工作，使用 M5 零售公开数据，
将销量、售价、日历、活动和 SNAP 信息整合为 SKU—门店—日期层级的分析数据，
并完成经营分析、ABC-XYZ 商品分层、商品组合优化和 28 天需求预测。

项目全部在 Kaggle 云端运行，不需要在本地安装 Python 或保存大型原始数据。

## 项目范围

- 分析门店：3 家加州门店
- 分析周期：365 天
- 食品 SKU：1,437 个
- SKU—门店—日期记录：约 1,573,515 条
- 历史销量：3,455,236 件
- 历史估算销售额：9,178,649.00

> 估算销售额 = 销量 × 售价，不代表利润。

## 核心业务问题

1. 哪些门店、部门和 SKU 是主要销售驱动因素？
2. 销售额是否集中在少数头部 SKU？
3. 哪些商品属于核心、波动、增长、稳定细分或缩减评估商品？
4. 同一 SKU 在不同门店是否应采用不同策略？
5. 机器学习模型是否真正优于简单预测基准？
6. 未来 28 天各门店和 SKU 的需求规模如何？

## 主要结果

- 使用 ABC-XYZ 方法对 1,437 个食品 SKU 进行联合分层。
- 识别 436 个核心及波动管理核心商品，
  贡献约 68.63% 的估算销售额。
- 识别 81 个增长机会、
  11 个高价值波动商品、
  239 个稳定细分需求商品，
  以及 4 个潜在商品组合缩减候选。
- 对销售额最高的 200 个 SKU 建立 28 天预测流程，
  覆盖历史估算销售额的 49.46%。
- LightGBM 的验证集 WAPE 为 36.52%，
  相较最佳简单基准降低 13.87%。
- 未来 28 天预测销量约 117,232 件，
  估算销售额约 347,793.90。

## 项目结构

```text
fmcg-category-analytics/
├── notebooks/
│   ├── 00_FMCG_Project_All_in_One.ipynb
│   ├── 01_data_cleaning_and_validation.ipynb
│   ├── 02_eda_kpi_and_sku_analysis.ipynb
│   ├── 03_abc_xyz_assortment_optimization.ipynb
│   ├── 04_demand_forecasting.ipynb
│   └── 05_project_packaging_and_tableau_exports.ipynb
├── sql/
│   └── 01_bigquery_data_validation.sql
├── tableau_data/
│   ├── 00_data_dictionary.csv
│   ├── 01_executive_kpi.csv
│   ├── 05_sku_portfolio.csv
│   ├── 07_store_assortment.csv
│   ├── 08_model_metrics.csv
│   └── 12_future_28d_detail.csv
├── documents/
│   ├── resume_project_cn.txt
│   ├── resume_project_en.txt
│   ├── interview_pitch_cn.txt
│   ├── interview_pitch_en.txt
│   └── tableau_dashboard_guide_cn.md
├── DATA_SOURCE.md
├── requirements.txt
├── project_metrics.json
├── README.md
└── README_CN.md
```

## Notebook 顺序

- `01`：数据读取、清洗、连接与质量验证
- `02`：KPI、门店/部门绩效、SKU 贡献与 ABC 分类
- `03`：XYZ 需求稳定性、ABC-XYZ 九宫格和商品决策标签
- `04`：28 天回测、基准模型与 LightGBM 比较、未来预测
- `05`：Tableau 数据导出和求职材料生成
- `00`：五个阶段的完整合并版，适合从头直接运行

## 方法亮点

### 数据质量

项目检查了：

- 清洗前后行数；
- SKU—门店—日期重复键；
- 日期连接覆盖率；
- 售价连接覆盖率；
- 负销量和异常售价；
- 缺失价格和零销量比例。

### 商品组合优化

ABC 衡量销售额贡献，XYZ 使用周销量变异系数和活跃周比例衡量需求稳定性。
最终标签包括：

- Core SKU
- Core SKU - Manage Variability
- High-value Volatile SKU
- Growth Opportunity
- Stable Support SKU
- Stable Niche SKU
- Potential Rationalization
- Monitor

`Potential Rationalization` 仅表示进入人工审查，不代表自动下架。

### 需求预测

比较三个模型：

- Seasonal Naive
- 28-day Moving Average
- LightGBM

使用历史最后 28 天作为时间序列验证集，并以 WAPE 作为主要模型选择指标。

## 项目限制

- 没有商品成本和毛利数据，因此无法计算利润。
- 没有库存、缺货、在途库存和供应周期数据。
- 活动与 SNAP 仅作为描述性代理变量，不等同于真实促销。
- 当前预测为头部 200 个 SKU 的试点，而非全部 SKU。
- 当前只使用一个 28 天验证窗口；进一步研究可采用滚动回测。