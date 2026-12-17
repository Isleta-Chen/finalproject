# finalproject

## Sleep and Mental Health

This is my final project for BST260. I explored the relationship between
sleep duration and mental health among adults and high school students
in the United States using two publicly available datasets from the CDC.

## Project Objectives

The main goal of this project was to examine whether sleep duration was
associated with mental health outcomes in different age groups.

I focused on two questions:

1.  How is sleep duration associated with depressive symptoms among U.S.
    adults?
2.  Are high school students who sleep less than 8 hours more likely to
    report poor mental health?

I also considered age and sex in the adult analysis, and sex and grade
in the high school student analysis.

## Datasets and Analyses

### NHANES 2017–2018: U.S. Adults

I used the National Health and Nutrition Examination Survey (NHANES) to
examine sleep duration and depressive symptoms among 5,032 adults.
Depressive symptoms were measured using the PHQ-9 questionnaire.

Adults who slept 7–9 hours had the lowest average PHQ-9 score. Both
shorter and longer sleep duration were associated with higher depressive
symptom scores, even after adjusting for age and sex.

[Read the NHANES
Analysis](https://isleta-chen.github.io/finalproject/articles/nhanes-analysis.html)

### YRBS 2023: U.S. High School Students

I used the National Youth Risk Behavior Survey (YRBS) to examine sleep
duration and self-reported mental health among 14,588 high school
students.

Among students sleeping less than 8 hours on school nights, 32.0%
reported poor mental health most of the time or always, compared with
18.1% of students sleeping at least 8 hours. After adjusting for sex and
grade, students sleeping less than 8 hours had higher odds of reporting
poor mental health (OR = 2.12).

[Read the YRBS
Analysis](https://isleta-chen.github.io/finalproject/articles/yrbs-analysis.html)

## Methods

I used R to clean and analyze both datasets. Each analysis includes
descriptive statistics, data visualizations, and survey-weighted
regression models that account for the sampling design.

The two datasets were analyzed separately because they cover different
age groups and use different measures of mental health.

## Project Reports

- [Project
  Proposal](https://isleta-chen.github.io/finalproject/articles/proposal.html)
- [NHANES Analysis: Sleep Duration and Depressive Symptoms Among U.S.
  Adults](https://isleta-chen.github.io/finalproject/articles/nhanes-analysis.html)
- [YRBS Analysis: Sleep Duration and Poor Mental Health Among U.S. High
  School
  Students](https://isleta-chen.github.io/finalproject/articles/yrbs-analysis.html)

## Data Sources

Both datasets are publicly available from the CDC:

- [NHANES
  2017–2018](https://wwwn.cdc.gov/nchs/nhanes/continuousnhanes/default.aspx?BeginYear=2017)
- [National YRBS
  2023](https://www.cdc.gov/yrbs/data/national-yrbs-datasets-documentation.html)

The data files and analysis code are included in this GitHub repository.
Each report also describes the study sample, statistical methods,
results, and limitations.

## Use of AI

**Model:** ChatGPT-6

**Prompt:** Why can I read NHANES data directly using `read_xpt()`, but
can’t read the YRBS data? How to import and clean the YRBS file?

I learned that NHANES provides SAS transport files that can be imported
directly into R, while the YRBS data are stored in a fixed-width text
format that requires variable positions from the SAS input program. This
helped me understand why the two datasets needed different data
preparation steps.

**Prompt:** How to use survey weights, strata, and PSU variables in
regression models for NHANES and YRBS?

I learned that NHANES and YRBS use complex survey designs, so I need to
account for survey weights, strata, and PSUs when fitting regression
models. I learned how to use svydesign() and svyglm() in R instead of
regular regression functions. This also helped me understand how to
interpret regression estimates and 95% confidence intervals for the two
datasets.
