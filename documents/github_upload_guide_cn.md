# GitHub 上传指南

## 推荐仓库名称

`fmcg-category-analytics`

## 上传前

1. 解压 `fmcg_category_analytics_github_repo.zip`。
2. 不要再次套一层同名文件夹。
3. 确认解压后最外层能直接看到：
   - `README.md`
   - `README_CN.md`
   - `notebooks`
   - `sql`
   - `tableau_data`
   - `documents`

## 在 GitHub 网页创建仓库

1. 登录 GitHub。
2. 新建一个 Public repository。
3. Repository name 填写 `fmcg-category-analytics`。
4. 不勾选自动生成 README，因为项目包已经包含 README。
5. 创建仓库后选择上传现有文件。
6. 将解压后的全部文件和文件夹拖入上传区域。
7. Commit message 可填写：
   `Add FMCG category analytics portfolio project`
8. 提交上传。

## 仓库简介建议

`End-to-end FMCG category analytics project covering data quality, SKU performance, ABC-XYZ assortment optimization and 28-day demand forecasting.`

## 建议添加的 Topics

- python
- data-analysis
- retail-analytics
- fmcg
- category-management
- forecasting
- lightgbm
- tableau
- sql
- kaggle

## 不要上传

- M5 原始大型 CSV；
- Kaggle 账户信息；
- API Key；
- 任何真实公司的内部数据。

## 上传后检查

- 首页能否正常显示英文 README；
- `README_CN.md` 能否打开；
- 六个 Notebook 是否位于 `notebooks/`；
- Tableau 数据是否位于 `tableau_data/`；
- SQL 文件是否位于 `sql/`；
- 所有文件均未超过 GitHub 网页上传限制。