# Sleep Duration and Poor Mental Health Among U.S. High School Students

## Introduction

How does sleep duration relate to mental health among high school
students? For this part of my project, I looked at sleep duration and
mental health among U.S. high school students using data from the 2023
National Youth Risk Behavior Survey (YRBS). I was especially interested
in whether students who sleep less than eight hours on school nights
report poorer mental health than students who get at least eight hours.

Sleep is important during adolescence, and previous research has found
associations between sleep duration and mental health among teenagers
([Short et al., 2020](https://doi.org/10.1016/j.smrv.2020.101311)). My
question here is:

**Do high school students who sleep less than eight hours report poor
mental health more often than those who sleep at least eight hours, and
does the difference remain after accounting for sex and grade?**

## Data and Methods

### Data source and study sample

I used publicly available data from the [2023 National Youth Risk
Behavior Survey
(YRBS)](https://www.cdc.gov/yrbs/data/national-yrbs-datasets-documentation.html),
conducted by the Centers for Disease Control and Prevention (CDC). The
survey uses a multistage cluster sampling design to collect information
about health behaviors and experiences among U.S. high school students.
I used the national ASCII data file and the accompanying SAS input
program to read the data into R.

The original dataset included 20103 students. Of these, 14588 had the
information needed for my analysis, including sleep duration, mental
health, sex, grade, and the survey-design variables.

### Measures and analysis plan

- **Sleep duration:** I used `Q85`, which asks how many hours of sleep
  students get on an average school night. I grouped students into fewer
  than 8 hours and 8 hours or more.
- **Poor mental health:** I used `Q84`, which asks how often students’
  mental health was not good during the past 30 days. Students who
  answered “most of the time” or “always” were classified as reporting
  poor mental health. Other valid responses were classified as not
  meeting this definition.
- **Other variables:** I considered sex and grade in the regression
  analysis.

I first compared the survey-weighted percentage of students reporting
poor mental health across the two sleep groups. I then used
survey-weighted logistic regression, adjusting for sex and grade. The
reference groups were students sleeping 8 hours or more, female
students, and students in 9th grade.

## Results

### Who was included in the analysis?

The final analysis included 14588 students. Of these, 11297 reported
sleeping less than 8 hours on school nights, while 3291 reported
sleeping at least 8 hours. Table 1 summarizes the characteristics of the
two sleep groups. The counts and percentages in this table are
unweighted.

| Sleep duration |     N | Female (%) | Poor mental health (%) |
|:---------------|------:|-----------:|-----------------------:|
| 8+ hours       |  3291 |      46.67 |                  19.99 |
| \<8 hours      | 11297 |      50.48 |                  34.10 |

Table 1: Characteristics of participants by sleep duration

### How did mental health differ by sleep duration?

I compared the survey-weighted percentage of students who reported that
their mental health was not good most of the time or always during the
past 30 days. Figure 1 shows the percentage for each sleep group.

![](yrbs-analysis_files/figure-html/fig-yrbs-1.png)

Figure 1: Survey-weighted percentage reporting poor mental health by
sleep duration, with 95% confidence intervals.

Among students who slept less than 8 hours, 32.0% reported poor mental
health most of the time or always during the past 30 days (95% CI:
29.6%–34.4%). The percentage was lower among students sleeping at least
8 hours (18.1%, 95% CI: 16.1%–20.1%). The difference was about 13.9
percentage points.

### Did the difference remain after adjusting for sex and grade?

Sex and grade may also be related to sleep and mental health. To account
for these factors, I used survey-weighted logistic regression. Students
who slept at least 8 hours were used as the reference group.

| Comparison             |   OR | 95% CI lower | 95% CI upper | p-value |
|:-----------------------|-----:|-------------:|-------------:|:--------|
| \<8 hours vs. 8+ hours | 2.12 |         1.78 |         2.52 | \<0.001 |

Table 2: Association between short sleep and poor mental health,
adjusted for sex and grade

After adjusting for sex and grade, students who slept less than 8 hours
had higher odds of reporting poor mental health than those who slept at
least 8 hours (OR = 2.12, 95% CI: 1.78–2.52).

![](yrbs-analysis_files/figure-html/fig-yrbs-regression-1.png)

Figure 2: Adjusted odds ratios for poor mental health, with 95%
confidence intervals

Figure 2 shows the adjusted odds ratios for sleep duration, sex, and
grade. Male students had lower odds of reporting poor mental health than
female students. The confidence intervals for the grade comparisons
included 1, suggesting that there was no clear evidence of differences
by grade in this model.

## Discussion

The main finding was that students who slept less than 8 hours on school
nights were more likely to report poor mental health than those who
slept at least 8 hours.

One possible explanation is that students who are not getting enough
sleep may have more difficulty managing stress or emotions. However, the
relationship could also work in the other direction, since students
experiencing mental health problems may have trouble sleeping.
Schoolwork, stress, and other factors could also affect both sleep and
mental health.

Overall, the results suggest that sleep duration is related to mental
health among high school students, but this analysis cannot tell us
whether getting more sleep would lead to better mental health.

## Limitations

- **Cross-sectional design:** Sleep duration and mental health were
  measured at the same time, so the results cannot establish cause and
  effect.
- **Self-reported data:** Students reported their own sleep duration and
  mental health, which may not always be accurate.
- **Mental health measure:** The outcome is based on one survey question
  rather than a clinical diagnosis.
- **Other factors:** The regression model adjusted only for sex and
  grade. Factors such as stress, family circumstances, and school
  demands may also be related to sleep and mental health.
- **Missing data:** Students with missing responses were excluded, which
  may affect how representative the final sample is.

## Conclusion

In this analysis of the 2023 National YRBS, students who slept less than
8 hours on school nights had higher odds of reporting poor mental health
than those who slept at least 8 hours. The association remained after
adjusting for sex and grade. These results suggest a relationship
between sleep duration and mental health, but further research is needed
to understand the direction of this association.

## Data and References

- [CDC: National YRBS Datasets and
  Documentation](https://www.cdc.gov/yrbs/data/national-yrbs-datasets-documentation.html)
- [CDC: Youth Risk Behavior Survey](https://www.cdc.gov/yrbs/index.html)
- [CDC: YRBS Data Analysis and
  Resources](https://www.cdc.gov/yrbs/dstr/index.html)
- [Short et al. (2020), *The relationship between sleep duration and
  mood in adolescents: A systematic review and
  meta-analysis*](https://doi.org/10.1016/j.smrv.2020.101311)

The analysis used the 2023 National YRBS ASCII data file, the
accompanying SAS input program, and the 2023 National YRBS User’s Guide.
These files are stored in `data-raw/yrbs/` in the project repository.
