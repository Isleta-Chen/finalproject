# Sleep and Mental Health

**To: BST260 Teaching Team, Fall 2026**

## Introduction

For my final project, I would like to explore the relationship between
sleep and mental health. I am interested in this topic because sleep is
something that affects our daily lives, and I want to better understand
whether people who get less sleep also tend to have worse mental health.

Previous research has found a relationship between sleep duration and
depression among adults. A meta-analysis by Zhai et al. ([Zhai, Zhang,
and Zhang 2015](#ref-Zhai2015)) found that both short and long sleep
duration were associated with a higher risk of depression. Research has
also looked at this relationship among adolescents. Short et al. ([Short
et al. 2020](#ref-Short2020)) reviewed studies on sleep duration and
mood in adolescents and found that the relationship can vary depending
on how sleep and mood are measured.

I plan to look at this relationship in two different populations: adults
and high school students. I think it would be interesting to see whether
similar patterns appear in both groups, even though they are at
different stages of life.

## Research Questions

1.  Is shorter sleep duration associated with more severe depressive
    symptoms among U.S. adults?

2.  Are high school students who report insufficient sleep more likely
    to report poor mental health?

3.  Do these associations differ across demographic groups, including
    sex and age or grade level?

## Datasets

### Dataset 1:NHANES 2017–2018

For my first analysis, I plan to use the 2017–2018 National Health and
Nutrition Examination Survey (NHANES), conducted by the CDC. The data
are publicly available on the CDC website, where I can download the
individual datasets and their documentation. I plan to use the Sleep
Disorders (SLQ_J), Depression Screener (DPQ_J), and Demographics
(DEMO_J) files. These files can be linked using the participant ID
(SEQN).

NHANES uses a cross-sectional study design and a multistage probability
sample to represent the U.S. civilian, non-institutionalized population.
This makes it useful for studying the relationship between sleep
duration and depressive symptoms among adults. The survey includes
questions about usual sleep duration and depressive symptoms, along with
demographic information such as age and sex.

I plan to focus on adults aged 18 and older and compare depressive
symptoms across different sleep duration groups. Since NHANES uses a
complex sampling design, I will need to account for survey weights,
clustering, and stratification in my analysis.

Data source: [CDC NHANES
2017–2018](https://wwwn.cdc.gov/nchs/nhanes/continuousnhanes/default.aspx?BeginYear=2017)

### Dataset 2: Youth Risk Behavior Survey (YRBS) 2023

For my second analysis, I plan to use the 2023 National Youth Risk
Behavior Survey (YRBS), which is also conducted by the CDC. The data are
publicly available through the CDC YRBS website, along with a user guide
and documentation. I plan to download the national dataset and use R to
explore the variables related to sleep duration, mental health, sex, and
grade level.

YRBS is a cross-sectional, school-based survey of students in grades
9–12. It uses a three-stage cluster sampling design to obtain a
nationally representative sample of high school students attending
public and private schools.

I think this dataset is a good fit for my second research question
because it asks students about their usual sleep duration on school
nights and their recent mental health. I plan to compare mental health
outcomes among students with different sleep durations and look at
whether the patterns differ by sex or grade.

I will also consider the survey weights and sampling design when
analyzing the data. Since the survey only includes students attending
school, the results may not apply to all adolescents in the United
States.

Data source: [CDC
YRBS](https://www.cdc.gov/yrbs/data/national-yrbs-datasets-documentation.html)

### Use of AI

I used ChatGPT-6 to help me understand the data sources and study
designs of NHANES and YRBS, especially how their sampling methods relate
to my proposed analyses.

Prompt: What are the sampling designs of NHANES and YRBS? How do they
affect the analysis of sleep duration and mental health?

ChatGPT helped explain concepts such as multistage sampling, survey
weights, clustering, and stratification. I used these explanations to
better understand the datasets and organize the study design.

## Proposed Analysis

I plan to use R for data cleaning, descriptive statistics,
visualization, and exploratory statistical analysis.

First, I will summarize the distributions of sleep duration and mental
health indicators in each dataset. Then, I will compare mental health
outcomes across sleep-duration categories using tables and graphical
displays.

I also plan to use regression models to examine the relationship between
sleep duration and mental health outcomes while considering demographic
factors such as age and sex.

Since both datasets use complex sampling designs, I will account for
survey weights, clustering, and stratification where appropriate. This
will help make the results more representative of the populations
covered by each survey. I will analyze the two datasets separately
because they cover different age groups and measure mental health in
different ways.

## Expected Outcomes and Limitations

I expect to identify patterns in the relationship between sleep duration
and mental health and to explore whether these patterns differ across
population groups.

Because both datasets are observational and cross-sectional, this study
will not establish causal relationships. Self-reported measures, missing
data, differences in mental health measurement, and potential
confounding may also affect interpretation.

The final project will present two separate analysis vignettes and
document the data sources, methods, findings, uncertainties, and
limitations.

## References

Short, Michelle A., Stephen A. Booth, Omar Omar, Linda Ostlundh, and
Teresa Arora. 2020. “The Relationship Between Sleep Duration and Mood in
Adolescents: A Systematic Review and Meta-Analysis.” *Sleep Medicine
Reviews* 52: 101311. <https://doi.org/10.1016/j.smrv.2020.101311>.

Zhai, Long, Hui Zhang, and Dongfeng Zhang. 2015. “Sleep Duration and
Depression Among Adults: A Meta-Analysis of Prospective Studies.”
*Depression and Anxiety*. <https://doi.org/10.1002/da.22386>.
