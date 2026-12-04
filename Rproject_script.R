# ============================================================
#   PROJECT: Relationship Between Economic Development and Adult Mortality
#   DATASET COLUMNS USED EXACTLY AS PROVIDED
# ============================================================
# Install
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
# ------------------------------
# 1. Load libraries
# ------------------------------
library(readr)
library(dplyr)
library(ggplot2)
library(psych)
library(corrplot)
library(car)
library(stats)
library(FactoMineR)
library(factoextra)

# ------------------------------
# 2. Import Dataset
# ------------------------------
data <- read_csv("data/Adult_mortality_rate_final.csv")

# Inspect structure
str(data)
summary(data)

# Rows & columns
cat("Rows:", nrow(data), "\nColumns:", ncol(data), "\n")

# ============================================================
#   DESCRIPTIVE STATISTICS
# ============================================================

# ------------------------------
# (A) Nominal Variables
# ------------------------------
# Frequency tables
table(data$Continent)
table(data$GDP_Group)
table(data$Development_level)

# ============================================================
#   BIVARIATE FREQUENCY TABLES (NEWLY ADDED)
# ============================================================

cat("Bivariate Cross-Tabulations:\n")

# Continent vs Development Level
table(data$Continent, data$Development_level)

# GDP Group vs Development Level
table(data$GDP_Group, data$Development_level)

# Continent vs GDP Group
table(data$Continent, data$GDP_Group)


# Bar plots – Continent
ggplot(data, aes(Continent)) +
  geom_bar(fill="lightblue") +
  theme_minimal() +
  ggtitle("Number of Countries per Continent")

# Bar plot – GDP Group
ggplot(data, aes(GDP_Group)) +
  geom_bar(fill="lightgreen") +
  theme_minimal() +
  ggtitle("Distribution of GDP Groups")

# Bar plot – Development Level
ggplot(data, aes(Development_level)) +
  geom_bar(fill="lightpink") +
  theme_minimal() +
  ggtitle("Development Level Distribution")

# ------------------------------
# Extra Plots
# ------------------------------

# AMR_female by Continent
ggplot(data, aes(Continent, AMR_female_per_1000_female_adults)) +
  geom_boxplot(fill="orange") +
  theme_minimal() +
  ggtitle("Female AMR by Continent")

# Average CDR by Continent
ggplot(data, aes(Continent, Average_CDR)) +
  geom_boxplot(fill="skyblue") +
  theme_minimal() +
  ggtitle("Average CDR by Continent")

# GDP vs Development level
ggplot(data, aes(Development_level, Average_GDP_per_capita)) +
  geom_boxplot(fill="purple") +
  ggtitle("GDP Per Capita by Development Level") +
  theme_minimal()

# GDP vs Continent
ggplot(data, aes(Continent, Average_GDP_per_capita)) +
  geom_boxplot(fill="tan") +
  ggtitle("GDP Per Capita by Continent") +
  theme_minimal()

# ------------------------------
# (B) Ordinal Variables
# ------------------------------
boxplot(data$GDP_Bracket_index,
        main="GDP Bracket Index Distribution")

# Ogive curve for GDP per capita
plot(ecdf(data$Average_GDP_per_capita),
     main="Ogive Curve for GDP per Capita",
     xlab="GDP per Capita", ylab="Cumulative Frequency")

# ------------------------------
# (C) Continuous Variables
# ------------------------------
continuous_vars <- data %>%
  select(Average_Pop_thousands_people,
         Average_GDP,
         Average_GDP_per_capita,
         Average_HEXP,
         AMR_female_per_1000_female_adults,
         AMR_male_per_1000_male_adults,
         Average_CDR)

describe(continuous_vars)

# Histogram examples
ggplot(data, aes(Average_HEXP)) +
  geom_histogram(bins=20, fill="blue", color="white") +
  ggtitle("Distribution of Health Expenditure")

ggplot(data, aes(Average_GDP_per_capita)) +
  geom_histogram(bins=20, fill="green", color="white") +
  ggtitle("Distribution of GDP Per Capita")

# Boxplots for AMR
ggplot(data, aes(y = AMR_female_per_1000_female_adults)) +
  geom_boxplot(fill = "red") +
  ggtitle("AMR Female – Boxplot")

ggplot(data, aes(y = AMR_male_per_1000_male_adults)) +
  geom_boxplot(fill = "darkred") +
  ggtitle("AMR Male – Boxplot")

# Scatterplot: GDP per Capita vs Male Mortality
ggplot(data, aes(x = Average_GDP_per_capita,
                 y = AMR_male_per_1000_male_adults)) +
  geom_point(color = "blue") +
  geom_smooth(method = "lm", se = TRUE) +
  theme_minimal() +
  ggtitle("GDP per Capita vs Male Adult Mortality")

# Scatterplot: Health Expenditure vs Female Mortality
ggplot(data, aes(x = Average_HEXP,
                 y = AMR_female_per_1000_female_adults)) +
  geom_point(color = "darkgreen") +
  geom_smooth(method = "lm", se = TRUE) +
  theme_minimal() +
  ggtitle("HEXP vs Female Adult Mortality")

# Boxplot: Mortality Across Development Levels
ggplot(data, aes(x = Development_level,
                 y = AMR_male_per_1000_male_adults)) +
  geom_boxplot(fill = "orange") +
  theme_minimal() +
  ggtitle("Male Mortality Across Development Levels")


# ============================================================
#   PREDICTIVE STATISTICS
# ============================================================

# ------------------------------
#  Correlation Matrix
# ------------------------------
cor_data <- continuous_vars
cor_matrix <- cor(cor_data, use="complete.obs")
cor_matrix
corrplot(cor_matrix, method="color")

# ------------------------------
#  Simple Correlation
# ------------------------------
cor(data$Average_GDP_per_capita,
    data$AMR_male_per_1000_male_adults)

cor(data$Average_HEXP,
    data$AMR_female_per_1000_female_adults)

# ------------------------------
#  Simple Linear Regression
# ------------------------------
model1 <- lm(AMR_male_per_1000_male_adults ~ Average_GDP_per_capita, data=data)
summary(model1)

# ------------------------------
#  Multiple Linear Regression
# ------------------------------
model2 <- lm(AMR_male_per_1000_male_adults ~ 
               Average_GDP_per_capita +
               Average_HEXP +
               Average_CDR, data=data)

summary(model2)
vif(model2)

# ------------------------------
#  Logistic Regression (Fixed Binary Outcome)
# ------------------------------

# Convert Development_level to binary (Lower = 0, Higher = 1)
data$Dev_binary <- ifelse(data$Development_level %in% c("High","VeryHigh"), 1, 0)

# Fit logistic regression with binary outcome
logit_model <- glm(Dev_binary ~ Average_GDP_per_capita +
                     Average_HEXP +
                     Average_CDR,
                   data = data,
                   family = binomial)

summary(logit_model)

# ============================================================
#   INFERENTIAL STATISTICS
# ============================================================

# ------------------------------
# t-test example
# ------------------------------
t.test(data$AMR_male_per_1000_male_adults,
       data$AMR_female_per_1000_female_adults)

# ------------------------------
# ANOVA – AMR Female by Continent
# ------------------------------
anova_model <- aov(AMR_female_per_1000_female_adults ~ Continent, data=data)
summary(anova_model)

# Post-hoc
TukeyHSD(anova_model)

# ============================================================
#   PRESCRIPTIVE / ANALYTICAL STATISTICS
# ============================================================

# ------------------------------
# PCA – Principal Component Analysis
# ------------------------------
pca <- PCA(continuous_vars, scale.unit = TRUE, graph = FALSE)
fviz_pca_biplot(pca)

# ------------------------------
# ------------------------------
# Cluster Analysis
# ------------------------------
scaled   <- scale(continuous_vars)
dist_mat <- dist(scaled)
hc       <- hclust(dist_mat, method = "ward.D2")

plot(hc, main = "Hierarchical Clustering Dendrogram")

clusters       <- cutree(hc, k = 4)
data$Cluster   <- clusters

ggplot(data, aes(x = factor(Cluster), y = Average_GDP_per_capita)) +
  geom_boxplot(fill = "gold") +
  theme_minimal() +
  ggtitle("Clusters vs GDP per Capita") +
  xlab("Cluster")

