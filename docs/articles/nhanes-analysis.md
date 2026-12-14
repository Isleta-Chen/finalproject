# Sleep Duration and Depressive Symptoms Among U.S. Adults

## Introduction

This analysis explores the relationship between sleep duration and
depressive symptoms among U.S. adults using NHANES 2017–2018 data.

## Data Sources

The data come from the CDC’s National Health and Nutrition Examination
Survey (NHANES), 2017–2018.

## Data Preparation

``` r

library(tidyverse)
```

    ── Attaching core tidyverse packages ──────────────────────── tidyverse 2.0.0 ──
    ✔ dplyr     1.2.1     ✔ readr     2.2.0
    ✔ forcats   1.0.1     ✔ stringr   1.6.0
    ✔ ggplot2   4.0.5     ✔ tibble    3.3.1
    ✔ lubridate 1.9.5     ✔ tidyr     1.3.2
    ✔ purrr     1.2.2
    ── Conflicts ────────────────────────────────────────── tidyverse_conflicts() ──
    ✖ dplyr::filter() masks stats::filter()
    ✖ dplyr::lag()    masks stats::lag()
    ℹ Use the conflicted package (<http://conflicted.r-lib.org/>) to force all conflicts to become errors

``` r

library(haven)
library(survey)
```

    Loading required package: grid
    Loading required package: Matrix

    Attaching package: 'Matrix'

    The following objects are masked from 'package:tidyr':

        expand, pack, unpack

    Loading required package: survival

    Attaching package: 'survey'

    The following object is masked from 'package:graphics':

        dotchart

``` r

library(here)
```

    here() starts at /Users/island/Desktop/finalproject

``` r

demo <- read_xpt(
  here("data-raw", "nhanes", "DEMO_J.xpt")
)

sleep <- read_xpt(
  here("data-raw", "nhanes", "SLQ_J.xpt")
)

depression <- read_xpt(
  here("data-raw", "nhanes", "DPQ_J.xpt")
)

dim(demo)
```

    [1] 9254   46

``` r

dim(sleep)
```

    [1] 6161   11

``` r

dim(depression)
```

    [1] 5533   11

``` r

demo |>
  select(SEQN, RIDAGEYR, RIAGENDR,
         WTMEC2YR, SDMVPSU, SDMVSTRA) |>
  head()
```

    # A tibble: 6 × 6
       SEQN RIDAGEYR RIAGENDR WTMEC2YR SDMVPSU SDMVSTRA
      <dbl>    <dbl>    <dbl>    <dbl>   <dbl>    <dbl>
    1 93703        2        2    8540.       2      145
    2 93704        2        1   42567.       1      143
    3 93705       66        2    8338.       2      145
    4 93706       18        1    8723.       2      134
    5 93707       13        1    7065.       1      138
    6 93708       66        2   14372.       2      138

``` r

sleep |>
  select(SEQN, SLD012) |>
  head()
```

    # A tibble: 6 × 2
       SEQN SLD012
      <dbl>  <dbl>
    1 93705    8
    2 93706   10.5
    3 93708    8
    4 93709    7
    5 93711    7
    6 93712    7.5

``` r

depression |>
  select(SEQN, DPQ010:DPQ090) |>
  head()
```

    # A tibble: 6 × 10
       SEQN DPQ010 DPQ020 DPQ030 DPQ040 DPQ050 DPQ060 DPQ070 DPQ080 DPQ090
      <dbl>  <dbl>  <dbl>  <dbl>  <dbl>  <dbl>  <dbl>  <dbl>  <dbl>  <dbl>
    1 93705      0      0      0      0      0      0      0      0      0
    2 93706      0      0      0      0      0      0      0      0      0
    3 93708      0      0      0      0      0      0      0      0      0
    4 93709     NA     NA     NA     NA     NA     NA     NA     NA     NA
    5 93711      1      0      1      0      0      0      0      0      0
    6 93712      0      0      1      0      0      0      0      0      0

``` r

nhanes <- demo |>
  left_join(sleep, by = "SEQN") |>
  left_join(depression, by = "SEQN")

nhanes_adults <- nhanes |>
  filter(RIDAGEYR >= 18)

nrow(nhanes_adults)
```

    [1] 5856

``` r

nhanes_adults |>
  summarise(
    n_total = n(),
    missing_sleep = sum(is.na(SLD012)),
    missing_depression = sum(is.na(DPQ010))
  )
```

    # A tibble: 1 × 3
      n_total missing_sleep missing_depression
        <int>         <int>              <int>
    1    5856            47                762

``` r

phq_vars <- sprintf("DPQ%03d", seq(10, 90, 10))

nhanes_clean <- nhanes_adults |>
  mutate(
    across(
      all_of(phq_vars),
      ~ if_else(.x %in% 0:3, as.numeric(.x), NA_real_)
    )
  ) |>
  mutate(
    phq9_score = rowSums(
      pick(all_of(phq_vars)),
      na.rm = FALSE
    ),
    sleep_hours = as.numeric(SLD012),
    age = RIDAGEYR,
    sex = factor(
      RIAGENDR,
      levels = c(1, 2),
      labels = c("Male", "Female")
    )
  )

summary(nhanes_clean$phq9_score)
```

       Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs
      0.000   0.000   2.000   3.241   5.000  25.000     788 

``` r

summary(nhanes_clean$sleep_hours)
```

       Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs
      2.000   7.000   8.000   7.638   8.500  14.000      47 

``` r

nhanes_clean <- nhanes_clean |>
  mutate(
    sleep_group = case_when(
      sleep_hours < 7 ~ "Short (<7 hours)",
      sleep_hours >= 7 & sleep_hours <= 9 ~ "7-9 hours",
      sleep_hours > 9 ~ "Long (>9 hours)",
      TRUE ~ NA_character_
    ),
    sleep_group = factor(
      sleep_group,
      levels = c(
        "Short (<7 hours)",
        "7-9 hours",
        "Long (>9 hours)"
      )
    )
  )

table(nhanes_clean$sleep_group, useNA = "ifany")
```

    Short (<7 hours)        7-9 hours  Long (>9 hours)             <NA>
                1440             3652              717               47 

``` r

nhanes_clean |>
  summarise(
    total_adults = n(),
    missing_sleep = sum(is.na(sleep_hours)),
    missing_phq9 = sum(is.na(phq9_score)),
    complete_cases = sum(
      !is.na(sleep_group) &
      !is.na(phq9_score) &
      !is.na(age) &
      !is.na(sex) &
      !is.na(WTMEC2YR) &
      !is.na(SDMVPSU) &
      !is.na(SDMVSTRA)
    )
  )
```

    # A tibble: 1 × 4
      total_adults missing_sleep missing_phq9 complete_cases
             <int>         <int>        <int>          <int>
    1         5856            47          788           5032

``` r

nhanes_analysis <- nhanes_clean |>
  filter(
    !is.na(sleep_group),
    !is.na(phq9_score),
    !is.na(age),
    !is.na(sex),
    !is.na(WTMEC2YR),
    WTMEC2YR > 0,
    !is.na(SDMVPSU),
    !is.na(SDMVSTRA)
  )

nrow(nhanes_analysis)
```

    [1] 5032

## Descriptive Statistics

``` r

descriptive_table <- nhanes_analysis |>
  group_by(sleep_group) |>
  summarise(
    n = n(),
    mean_age = mean(age),
    mean_phq9 = mean(phq9_score),
    sd_phq9 = sd(phq9_score),
    median_phq9 = median(phq9_score),
    female_percent = mean(sex == "Female") * 100,
    .groups = "drop"
  )

knitr::kable(
  descriptive_table,
  digits = 2,
  caption = "Unweighted descriptive statistics by sleep duration"
)
```

| sleep_group       |    n | mean_age | mean_phq9 | sd_phq9 | median_phq9 | female_percent |
|:------------------|-----:|---------:|----------:|--------:|------------:|---------------:|
| Short (\<7 hours) | 1282 |    49.14 |      3.56 |    4.43 |           2 |          44.93 |
| 7-9 hours         | 3172 |    49.60 |      2.94 |    3.97 |           1 |          52.81 |
| Long (\>9 hours)  |  578 |    49.93 |      3.96 |    4.84 |           2 |          56.06 |

Unweighted descriptive statistics by sleep duration {.table
.caption-top}

``` r

nhanes_design <- survey::svydesign(
  ids = ~SDMVPSU,
  strata = ~SDMVSTRA,
  weights = ~WTMEC2YR,
  nest = TRUE,
  data = nhanes_analysis
)

weighted_phq9 <- survey::svyby(
  ~phq9_score,
  ~sleep_group,
  design = nhanes_design,
  FUN = survey::svymean,
  na.rm = TRUE,
  vartype = "se"
)

weighted_phq9
```

                          sleep_group phq9_score        se
    Short (<7 hours) Short (<7 hours)   3.566618 0.1561868
    7-9 hours               7-9 hours   2.870002 0.0755889
    Long (>9 hours)   Long (>9 hours)   3.895675 0.1647824

``` r

weighted_sleep <- survey::svymean(
  ~sleep_group,
  design = nhanes_design,
  na.rm = TRUE
)

weighted_sleep
```

                                    mean     SE
    sleep_groupShort (<7 hours) 0.244613 0.0116
    sleep_group7-9 hours        0.657746 0.0125
    sleep_groupLong (>9 hours)  0.097641 0.0051

``` r

round(100 * coef(weighted_sleep), 1)
```

    sleep_groupShort (<7 hours)        sleep_group7-9 hours
                           24.5                        65.8
     sleep_groupLong (>9 hours)
                            9.8 

## Data Visualization

``` r

# Figure 1: Weighted mean PHQ-9 by sleep duration
library(ggplot2)

plot_data <- as.data.frame(weighted_phq9) |>
  dplyr::mutate(
    ci_lower = phq9_score - 1.96 * se,
    ci_upper = phq9_score + 1.96 * se
  )

ggplot(
  plot_data,
  aes(x = sleep_group, y = phq9_score)
) +
  geom_col(
    width = 0.6
  ) +
  labs(
    title = "Depressive Symptoms by Sleep Duration",
    subtitle = "NHANES 2017-2018, U.S. adults",
    x = "Sleep duration",
    y = "Survey-weighted mean PHQ-9 score"
  ) +
  theme_minimal(base_size = 12)
```

![](nhanes-analysis_files/figure-html/unnamed-chunk-10-1.png)

## Statistical Analysis

``` r

nhanes_analysis <- nhanes_analysis |>
  mutate(
    sleep_group = relevel(
      sleep_group,
      ref = "7-9 hours"
    )
  )

nhanes_design <- survey::svydesign(
  ids = ~SDMVPSU,
  strata = ~SDMVSTRA,
  weights = ~WTMEC2YR,
  nest = TRUE,
  data = nhanes_analysis
)
```

``` r

# Model 1: Unadjusted association
model1 <- survey::svyglm(
  phq9_score ~ sleep_group,
  design = nhanes_design
)

# Model 2: Adjusted for age and sex
model2 <- survey::svyglm(
  phq9_score ~ sleep_group + age + sex,
  design = nhanes_design
)

summary(model1)
```

    Call:
    svyglm(formula = phq9_score ~ sleep_group, design = nhanes_design)

    Survey design:
    survey::svydesign(ids = ~SDMVPSU, strata = ~SDMVSTRA, weights = ~WTMEC2YR,
        nest = TRUE, data = nhanes_analysis)

    Coefficients:
                                Estimate Std. Error t value Pr(>|t|)
    (Intercept)                  2.87000    0.07559  37.969 1.05e-14 ***
    sleep_groupShort (<7 hours)  0.69662    0.15825   4.402 0.000715 ***
    sleep_groupLong (>9 hours)   1.02567    0.15327   6.692 1.49e-05 ***
    ---
    Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

    (Dispersion parameter for gaussian family taken to be 16.16981)

    Number of Fisher Scoring iterations: 2

``` r

summary(model2)
```

    Call:
    svyglm(formula = phq9_score ~ sleep_group + age + sex, design = nhanes_design)

    Survey design:
    survey::svydesign(ids = ~SDMVPSU, strata = ~SDMVSTRA, weights = ~WTMEC2YR,
        nest = TRUE, data = nhanes_analysis)

    Coefficients:
                                 Estimate Std. Error t value Pr(>|t|)
    (Intercept)                  2.873588   0.180825  15.892 6.20e-09 ***
    sleep_groupShort (<7 hours)  0.792157   0.171439   4.621 0.000740 ***
    sleep_groupLong (>9 hours)   0.992295   0.156892   6.325 5.64e-05 ***
    age                         -0.010384   0.004436  -2.341 0.039102 *
    sexFemale                    0.906901   0.160883   5.637 0.000152 ***
    ---
    Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

    (Dispersion parameter for gaussian family taken to be 15.93907)

    Number of Fisher Scoring iterations: 2

``` r

results1 <- broom::tidy(
  model1,
  conf.int = TRUE
) |>
  mutate(model = "Unadjusted")

results2 <- broom::tidy(
  model2,
  conf.int = TRUE
) |>
  mutate(model = "Adjusted for age and sex")

regression_table <- dplyr::bind_rows(
  results1,
  results2
) |>
  select(
    model,
    term,
    estimate,
    std.error,
    conf.low,
    conf.high,
    p.value
  )

knitr::kable(
  regression_table,
  digits = 3,
  caption = "Survey-weighted linear regression of PHQ-9 scores"
)
```

| model | term | estimate | std.error | conf.low | conf.high | p.value |
|:---|:---|---:|---:|---:|---:|---:|
| Unadjusted | (Intercept) | 2.870 | 0.076 | 2.707 | 3.033 | 0.000 |
| Unadjusted | sleep_groupShort (\<7 hours) | 0.697 | 0.158 | 0.355 | 1.039 | 0.001 |
| Unadjusted | sleep_groupLong (\>9 hours) | 1.026 | 0.153 | 0.695 | 1.357 | 0.000 |
| Adjusted for age and sex | (Intercept) | 2.874 | 0.181 | 2.476 | 3.272 | 0.000 |
| Adjusted for age and sex | sleep_groupShort (\<7 hours) | 0.792 | 0.171 | 0.415 | 1.169 | 0.001 |
| Adjusted for age and sex | sleep_groupLong (\>9 hours) | 0.992 | 0.157 | 0.647 | 1.338 | 0.000 |
| Adjusted for age and sex | age | -0.010 | 0.004 | -0.020 | -0.001 | 0.039 |
| Adjusted for age and sex | sexFemale | 0.907 | 0.161 | 0.553 | 1.261 | 0.000 |

Survey-weighted linear regression of PHQ-9 scores {.table .caption-top}

## Interpretation

### Interpretation of Descriptive Results

From the descriptive analysis, I found that adults who reported sleeping
7–9 hours had the lowest average PHQ-9 score (2.87). The mean score was
higher among those who slept less than 7 hours (3.57) and those who
slept more than 9 hours (3.90).

One thing I found interesting was that the long-sleep group had a
slightly higher average PHQ-9 score than the short-sleep group. Before
looking at the data, I was mainly interested in whether getting too
little sleep was associated with depressive symptoms, but the results
suggest that longer sleep duration may also be worth looking at.

These are descriptive results, so I cannot tell whether sleep duration
itself explains the differences. Other factors, such as age or existing
health conditions, could also be related to both sleep and depression. I
will explore this further using regression models.

### Interpretation of Regression Results

After adjusting for age and sex, both short and long sleep duration were
still associated with higher PHQ-9 scores compared with sleeping 7–9
hours.

Adults who reported sleeping less than 7 hours had an average PHQ-9
score about 0.79 points higher than the reference group, while those who
slept more than 9 hours scored about 0.99 points higher. Both
differences were statistically significant.

I also noticed that the results did not change very much after adjusting
for age and sex. The coefficient for short sleep increased slightly,
while the coefficient for long sleep decreased a little. This suggests
that the overall pattern was not explained by age and sex alone.

One thing that stood out to me was that longer sleep duration was also
associated with higher depressive symptom scores. I initially focused
more on insufficient sleep, but this result suggests that looking at
both ends of the sleep duration distribution may be important.

However, these differences are relatively small on the 0–27 PHQ-9 scale.
Even though the associations were statistically significant, it is not
clear how meaningful these differences are clinically. Also, this
analysis cannot tell whether sleep duration directly affects depressive
symptoms.

## Limitations

- **Cross-sectional design:** NHANES is a cross-sectional survey, so I
  cannot tell whether shorter or longer sleep causes depressive
  symptoms, or whether depression affects sleep.

- **Self-reported data:** Both sleep duration and depressive symptoms
  are self-reported, so the responses may not always be accurate.

- **Overlap in measurement:** The PHQ-9 includes a question about sleep
  problems. This may partly explain why sleep duration and depressive
  symptom scores are associated.

- **Potential confounding:** I only adjusted for age and sex in my
  regression model. Other factors, such as chronic health conditions,
  employment, and income, might also affect the relationship.

- **Missing data:** I excluded participants with missing sleep or PHQ-9
  responses. If those participants are different from the people
  included in the analysis, my results may be affected.
