# Relationship Between Economic Development and Adult Mortality

### A Statistical Analysis of Global Economic and Health Indicators Using R

![R](https://img.shields.io/badge/Language-R-blue)
![Statistics](https://img.shields.io/badge/Domain-Statistical%20Analysis-orange)
![Status](https://img.shields.io/badge/Project-Completed-success)
![Data](https://img.shields.io/badge/Data-156%20Countries-green)

## 📌 Project Overview

This project investigates the relationship between economic development and adult mortality across 156 countries worldwide. It examines how economic indicators such as Gross Domestic Product (GDP), GDP per capita, and health expenditure are associated with male and female adult mortality rates.

The study uses country-level data for the period 2019–2021 and applies various statistical techniques using R programming to identify patterns, relationships, differences, and economic-health disparities across continents.

The analysis combines descriptive statistics, exploratory data analysis, correlation analysis, regression modelling, hypothesis testing, Principal Component Analysis (PCA), and hierarchical clustering to understand the relationship between economic prosperity and population health.

## 🎯 Objectives

The primary objectives of this project are:

1. To examine the relationship between economic development indicators and adult mortality rates.
2. To investigate the association between GDP per capita, health expenditure, and male and female adult mortality.
3. To compare mortality patterns across different continents.
4. To evaluate differences in adult mortality between different development levels.
5. To predict mortality outcomes using simple and multiple linear regression.
6. To examine development classification using logistic regression.
7. To identify underlying economic and health dimensions using Principal Component Analysis.
8. To group countries according to their economic and mortality characteristics using hierarchical clustering.

## 📊 Dataset Description

The datasets used in this project were independently collected, cleaned, processed, and finalized using publicly available international data sources.

### Data Sources

- **World Health Organization (WHO)** – Global health and mortality statistics.
- **World Bank** – GDP and economic development indicators.
- **United Nations (UN)** – Population and demographic statistics.

The source data was collected, standardized, merged, and processed to construct the final analysis-ready dataset.

### Dataset Files

The `data/` directory contains two CSV files:

| File | Description |
|---|---|
| `Adult mortality rate (2019-2021).csv` | Original, uncleaned dataset retained for reference and data preparation. |
| `Adult_mortality_rate_final.csv` | Cleaned and processed dataset used for the statistical analysis. |

### Dataset Information

| Attribute | Description |
|---|---|
| Observation Unit | Countries |
| Number of Countries | 156 |
| Time Period | 2019–2021 |
| Number of Variables | 12 |
| Data Type | Cross-sectional country-level data |
| Dataset Format | CSV |
| Data Preparation | Independently performed |

### Variables Used

| Variable | Description |
|---|---|
| Countries | Name of the country |
| Continent | Continent classification |
| Average_Pop_thousands_people | Average population |
| Average_GDP | Average Gross Domestic Product |
| Average_GDP_per_capita | GDP per capita |
| GDP_Group | GDP-based income classification |
| GDP_Bracket_index | Numerical GDP category index |
| Average_HEXP | Average health expenditure per capita |
| Development_level | Country development classification |
| AMR_female_per_1000_female_adults | Female adult mortality rate |
| AMR_male_per_1000_male_adults | Male adult mortality rate |
| Average_CDR | Average crude death rate |

## 🛠️ Technologies and Tools

The project was implemented using the following technologies:

- **R Programming** – Statistical computing and analysis.
- **RStudio** – Development environment.
- **Microsoft Excel** – Data inspection, formatting, and preparation.
- **Git & GitHub** – Version control and project documentation.

### R Packages Used

| Package | Purpose |
|---|---|
| readr | Dataset import |
| dplyr | Data manipulation |
| ggplot2 | Statistical visualization |
| psych | Descriptive statistical analysis |
| corrplot | Correlation matrix visualization |
| car | Multicollinearity analysis (VIF) |
| FactoMineR | Principal Component Analysis |
| factoextra | Multivariate analysis visualization |
| stats | Statistical modelling and hypothesis testing |

## 📈 Statistical Methodologies

The project applies multiple statistical techniques organized into four major analytical categories.

### 1. Descriptive Statistics and Exploratory Data Analysis

- Dataset structure and summary analysis.
- Univariate frequency distributions.
- Bivariate frequency distributions and cross-tabulations.
- Measures of central tendency and dispersion.
- Histograms and boxplots.
- Continent-wise comparative analysis.
- Empirical Cumulative Distribution Function (ECDF / Ogive).

### 2. Predictive Statistics and Relational Analysis

**Correlation Analysis**

- Correlation matrix.
- GDP per capita vs. male adult mortality.
- Health expenditure vs. female adult mortality.

**Regression Analysis**

- Simple Linear Regression.
- Multiple Linear Regression.
- Variance Inflation Factor (VIF) for multicollinearity assessment.
- Logistic Regression for development-level classification.

### 3. Inferential Statistics

- Independent two-sample t-test.
- One-way Analysis of Variance (ANOVA).
- Tukey's Honest Significant Difference (HSD) post-hoc test.

### 4. Multivariate and Analytical Statistics

**Principal Component Analysis (PCA)**

- Dimensionality reduction.
- Identification of major economic and mortality-related components.
- PCA biplot visualization.

**Hierarchical Cluster Analysis**

- Data standardization.
- Euclidean distance calculation.
- Ward's hierarchical clustering method.
- Identification of four country clusters.
- Cluster-wise GDP per capita comparison.

## 📊 Data Visualizations

The project includes the following visualizations generated using R:

- Continent-wise country distribution.
- GDP group distribution.
- Development-level distribution.
- GDP per capita distribution.
- Health expenditure distribution.
- Male and female adult mortality boxplots.
- GDP per capita vs. adult mortality scatterplot.
- Health expenditure vs. adult mortality scatterplot.
- Mortality across development levels.
- Correlation heatmap.
- GDP per capita ECDF curve.
- PCA biplot.
- Hierarchical clustering dendrogram.
- GDP per capita comparison across clusters.

### Selected Visualizations

**Correlation Heatmap**

![Correlation Heatmap](plots/Heat%20map.png)

**GDP per Capita Distribution**

![GDP Distribution](plots/Distribution%20of%20GDP%20Per%20Capita.png)

**Adult Mortality – Male**

![Male AMR](plots/AMR%20male%20boxplot.png)

**Adult Mortality – Female**

![Female AMR](plots/AMR%20Female%20boxplot.png)

**Hierarchical Clustering**

![Clustering Dendrogram](plots/Hierarchical%20Clustering%20Dendrogram.png)

**GDP per Capita Across Clusters**

![Cluster GDP](plots/Cluster%20vs%20GDP%20per%20Capita.png)

## 🔍 Key Findings

The statistical analysis revealed the following major findings:

1. **Economic Development and Mortality:** GDP per capita is negatively associated with adult mortality, indicating that wealthier countries generally experience lower adult mortality rates.

2. **Health Expenditure:** Countries with greater health expenditure generally exhibit lower adult mortality.

3. **Gender Differences:** Male adult mortality is significantly higher than female adult mortality in the dataset.

4. **Continental Differences:** Africa exhibits the highest adult mortality burden, whereas Europe and Oceania generally show lower mortality levels.

5. **Regression Results:** GDP per capita emerges as an important predictor of male adult mortality. Health expenditure and crude death rate provide additional explanatory information.

6. **Development Classification:** Logistic regression examines how GDP per capita, health expenditure, and crude death rate relate to a country's development classification.

7. **Principal Component Analysis:** PCA identifies major dimensions associated with economic prosperity and mortality burden.

8. **Cluster Analysis:** Hierarchical clustering groups countries into four clusters based on their economic, demographic, and mortality characteristics.

*Note: These findings describe patterns and statistical associations in the dataset; they should not be interpreted as proof of causal relationships.*

## 📁 Project Structure

```text
Adult-Mortality-Analysis/
│
├── data/
│   ├── Adult mortality rate (2019-2021).csv
│   └── Adult_mortality_rate_final.csv
│
├── plots/
│   ├── GDP Bracket Index Distribution.png
│   ├── Ogive Curve for GDP per Capita.png
│   ├── Distribution of Health Expenditure.png
│   ├── Distribution of GDP Per Capita.png
│   ├── AMR Female boxplot.png
│   ├── AMR male boxplot.png
│   ├── GDP per Capita vs Male Adult Mortality.png
│   ├── HEXP vs Female Adult Mortality.png
│   ├── Male mortality across development levels.png
│   ├── Heat map.png
│   ├── Hierarchical Clustering Dendrogram.png
│   └── Cluster vs GDP per Capita.png
│
├── Rproject_script.R
├── R_Project_Adult_mortality_rate.Rproj
├── README.md
├── .gitignore
├── renv.lock
└── renv/
```

## ⚙️ How to Run the Project

### Prerequisites

Install the following software:

- R
- RStudio

### Step 1: Clone the Repository

```bash
git clone https://github.com/dharun-y/Adult-Mortality-Analysis.git
```

### Step 2: Open the RStudio Project

Open the `R_Project_Adult_mortality_rate.Rproj` file in RStudio.

### Step 3: Install Required Packages

Run the following command in the RStudio console if the required packages are not already installed:

```r
install.packages(c(
  "readr",
  "dplyr",
  "ggplot2",
  "psych",
  "corrplot",
  "car",
  "FactoMineR",
  "factoextra"
))
```

### Step 4: Import the Dataset

The cleaned dataset is stored in the `data/` folder.

```r
library(readr)

data <- read_csv("data/Adult_mortality_rate_final.csv")
```

### Step 5: Execute the R Script

Open `Rproject_script.R` and execute the script to reproduce the statistical analysis, models, and visualizations.

## ⚠️ Limitations

- The study uses cross-sectional averages rather than a complete time-series analysis.
- Country-level data availability and reporting quality may vary.
- The analysis considers a limited set of economic, demographic, and health indicators.
- Logistic regression simplifies development classification into a binary outcome.
- Adult mortality is influenced by numerous factors that are not included in this dataset.
- Statistical associations do not necessarily establish causation.

## 🚀 Future Enhancements

- Incorporate additional years of mortality and economic data.
- Include education, income inequality, and healthcare accessibility indicators.
- Explore machine learning algorithms for mortality prediction.
- Develop interactive dashboards using R Shiny or Python Streamlit.
- Perform region-specific comparative analysis.
- Investigate country-level mortality trends over time.

## 👨‍💻 Author

**Dharun Y.**

M.Sc. Statistics | Data Science & Analytics Enthusiast

GitHub: [@dharun-y](https://github.com/dharun-y)

## 📌 Conclusion

This project demonstrates how statistical techniques and R programming can be used to investigate the relationship between economic development and population health.

By combining descriptive, predictive, inferential, and multivariate statistical methods, the study highlights global differences in economic prosperity and adult mortality. The findings emphasize the importance of considering economic development and healthcare investment when understanding variations in adult survival outcomes across countries.

---

*Developed as an academic statistical research project using R Programming.*