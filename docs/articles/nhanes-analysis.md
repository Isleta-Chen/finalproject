# Sleep Duration and Depressive Symptoms Among U.S. Adults

## Introduction

How does the amount of sleep people get relate to their mental health?
For this part of my project, I looked at sleep duration and depressive
symptoms among adults in the United States. I was especially interested
in people who sleep fewer than seven hours, but I also wanted to see
what the data showed for people who sleep longer than nine hours.

Previous studies have reported associations between sleep duration and
depression in adults ([Zhai et al.,
2015](https://doi.org/10.1002/da.22386)). My question here is more
specific:

**Do adults in different sleep-duration groups report different levels
of depressive symptoms, and do those differences remain after accounting
for age and sex?**

## Data and Methods

### Data source and study sample

I used publicly available data from the [2017–2018 National Health and
Nutrition Examination Survey
(NHANES)](https://wwwn.cdc.gov/nchs/nhanes/continuousnhanes/default.aspx?BeginYear=2017),
conducted by the CDC’s National Center for Health Statistics. NHANES
uses a complex, multistage probability sample of the U.S. civilian,
noninstitutionalized population. The analysis uses the Demographics
(`DEMO_J`), Sleep Disorders (`SLQ_J`), and Depression Screener (`DPQ_J`)
files, which can be joined using each participant’s `SEQN` identifier.

I focused on adults aged 18 and older. There were **5856 adults** in the
merged data. Of these, **5032** had the information needed for my
analysis, including sleep duration, a complete PHQ-9 score, age, sex,
and the survey-design variables.

### Measures and analysis plan

- **Sleep duration:** I used the reported usual amount of sleep on
  weekdays or workdays (`SLD012`). I grouped respondents into fewer than
  7 hours, 7–9 hours, and more than 9 hours.
- **Depressive symptoms:** I calculated a PHQ-9 score from nine
  questionnaire items (`DPQ010`–`DPQ090`). Scores range from 0 to 27. A
  higher score indicates more reported depressive symptoms. Responses
  coded as refusal or “don’t know” were treated as missing, and I
  calculated the score only when all nine items had valid responses.
- **Other variables:** I considered age and sex in the regression
  analysis.

I first summarized the sample and compared average PHQ-9 scores across
sleep groups. I then ran two survey-weighted linear regressions: one
with sleep group alone and another adjusting for age and sex. The
7–9-hour group is the reference category in both models.

## Results

### Who was included in the analysis?

The final sample included 5032 adults. Most reported sleeping between 7
and 9 hours on weekdays or workdays. Table 1 shows how the three sleep
groups compared before survey weighting. The means and percentages in
this table describe the people in the analytic sample; they are not
population-weighted estimates.

| Sleep duration    |    N | Mean age | Mean PHQ-9 | Female (%) |
|:------------------|-----:|---------:|-----------:|-----------:|
| 7-9 hours         | 3172 |    49.60 |       2.94 |      52.81 |
| Short (\<7 hours) | 1282 |    49.14 |       3.56 |      44.93 |
| Long (\>9 hours)  |  578 |    49.93 |       3.96 |      56.06 |

Table 1: Characteristics of participants by sleep duration

After applying NHANES sampling weights, about **24.5%** of the analytic
population was in the short-sleep group, **65.8%** in the 7–9-hour
group, and **9.8%** in the long-sleep group. Because these estimates use
only people with complete information, they should not automatically be
treated as estimates for every U.S. adult.

### How did depressive symptoms differ by sleep duration?

I compared the survey-weighted average PHQ-9 score in each sleep group.
PHQ-9 is a measure of depressive symptoms rather than a clinical
diagnosis; higher values mean more symptoms were reported. Figure 1
shows the pattern.

![](nhanes-analysis_files/figure-html/fig-phq9-1.png)

Figure 1: Survey-weighted mean PHQ-9 scores by sleep duration, NHANES
2017-2018

The 7–9-hour group had the lowest average score (2.87). Adults sleeping
fewer than 7 hours averaged 3.57, and those sleeping more than 9 hours
averaged 3.9. I had mainly expected to see a difference for shorter
sleep, so I was interested to see that the long-sleep group had the
highest mean. This is a descriptive pattern, so it does not tell us why
the differences occur.

### Did the differences remain after adjusting for age and sex?

Age and sex might be related to both sleep and mental health. To see
whether the differences remained after accounting for age and sex, I
fitted two survey-weighted regression models, first without adjustment
and then with age and sex included. The coefficients below represent
differences in average PHQ-9 points, compared with adults sleeping 7–9
hours.

| Model      | Sleep_group                  | Estimate | CI_lower | CI_upper | P_value |
|:-----------|:-----------------------------|---------:|---------:|---------:|--------:|
| Unadjusted | sleep_groupShort (\<7 hours) |    0.697 |    0.355 |    1.039 |   0.001 |
| Unadjusted | sleep_groupLong (\>9 hours)  |    1.026 |    0.695 |    1.357 |   0.000 |
| Adjusted   | sleep_groupShort (\<7 hours) |    0.792 |    0.415 |    1.169 |   0.001 |
| Adjusted   | sleep_groupLong (\>9 hours)  |    0.992 |    0.647 |    1.338 |   0.000 |

Table 2: Survey-weighted regression results for sleep duration and PHQ-9
scores

In the adjusted model, the short-sleep group averaged 0.79 PHQ-9 points
higher than the 7–9-hour group (95% CI: 0.42 to 1.17). The long-sleep
group averaged 0.99 points higher (95% CI: 0.65 to 1.34). The estimated
differences changed only a little after adjusting for age and sex. This
suggests that those two factors alone do not account for the pattern in
these data.

## Discussion

The main finding was that adults at both ends of the sleep-duration
range reported more depressive symptoms than adults who slept 7–9 hours.
Since I had originally focused on too little sleep, the long-sleep
result makes me think that looking only at short sleep would miss part
of the story.

However, the differences were relatively small, around one point or less
on the PHQ-9 scale. Although the results were statistically significant,
they may not represent large differences in depressive symptoms. Also,
other factors, such as health conditions or lifestyle, may influence
both sleep duration and mental health.

## Limitations

- **Cross-sectional design:** Sleep and depressive symptoms were
  measured at the same time, so this analysis cannot show which came
  first or whether one causes the other.
- **Self-reported measures:** People may not remember their usual sleep
  duration accurately, and questionnaire responses may not capture all
  aspects of mental health.
- **Overlap in measurement:** One PHQ-9 question asks about sleep
  problems, so the outcome measure itself includes a sleep-related
  symptom.
- **Other potential confounders:** The adjusted model includes only age
  and sex. Factors such as chronic illness, work schedules, and income
  could affect the relationship.
- **Missing data:** Participants with incomplete PHQ-9 or sleep
  information were excluded. If they differ from those included, the
  estimates may be affected.
- **Sleep categories:** Grouping hours into three categories simplifies
  the analysis and may hide differences within groups.

## Conclusion

In this NHANES 2017–2018 analysis, both shorter and longer reported
sleep duration were associated with higher average depressive symptom
scores than sleeping 7–9 hours. This pattern was still present after
adjusting for age and sex. The results describe an association, not a
causal effect, and would benefit from further analysis of other health
and social factors.

## Data and Reference

- [CDC: NHANES 2017–2018 data and
  documentation](https://wwwn.cdc.gov/nchs/nhanes/continuousnhanes/default.aspx?BeginYear=2017)
- [CDC: NHANES Sample
  Design](https://wwwn.cdc.gov/nchs/nhanes/tutorials/SampleDesign.aspx)
- [Zhai et al. (2015), *Sleep Duration and Depression Among Adults: A
  Meta-Analysis of Prospective
  Studies*](https://doi.org/10.1002/da.22386)

The source data files are `DEMO_J.xpt`, `SLQ_J.xpt`, and `DPQ_J.xpt`.
The project also contains a download script in
`data-raw/nhanes/download.R`, so the data acquisition steps can be
repeated.
