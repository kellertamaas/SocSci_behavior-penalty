# Codebook

Variables of every Stata dataset in the package. The two analysis datasets in `data/` are also described in `README.md`.
The files in `output/estimates/` are written by the do-files and are re-created when the code is run.
Descriptions are the Stata variable labels. Where a variable has no label, the definition is taken from the do-file that writes the file.

## `data/Appendix_L_experiment_clean_1v.dta`

Data label: Hungarian grading experiment with fictive names. 2,478 rows, 8 variables.

| Variable | Description | Values |
|---|---|---|
| `teacher_id` | Teacher ID | 89 to 1523 |
| `school_id` | School ID (anonymized, random order) | 1 to 266 |
| `test_id` | Original student test (1 to 6 literacy, 7 to 12 mathematics) | 1 to 12 |
| `test_score` | Original test score (points of the real student test) | 2 to 29.5 |
| `subject` | Subject of the test | 0 = Hungarian literacy; 1 = Mathematics |
| `girl` | Gender of the fictive name (1 = girl) | 0 = Boy name; 1 = Girl name |
| `roma` | Ethnicity of the fictive name (1 = Roma-sounding name) | 0 = Non-Roma name; 1 = Roma name |
| `grade` | Grade assigned by the teacher (1 to 5) | 1 to 5 |

## `data/experiment_clean_labeled_3v.dta`

Data label: Factorial survey experiment, in-service teachers (one row per assessed fictitiou. 2,025 rows, 53 variables.

| Variable | Description | Values |
|---|---|---|
| `token` | Teacher ID (survey token) | text |
| `school_id` | School ID | 1 to 289 |
| `survey_date` | Date of the survey (day the questionnaire was started) | text |
| `student` | Position of the fictitious student (1 to 6) | 1 = Position 1; 2 = Position 2; 3 = Position 3; 4 = Position 4; 5 = Position 5; 6 = Position 6 |
| `nev` | First name of the fictitious student | 1 = Anna; 2 = Bence; 3 = Dávid; 4 = Emma; 5 = Jázmin; 6 = Levente; 7 = Luca; 8 = Marcell; 9 = Máté; 10 = Nóra; 11 = Zsófia; 12 = Ádám |
| `girl` | Girl (1 = girl's first name, 0 = boy's first name) | 0 = Boy; 1 = Girl |
| `ability` | Ability level of the fictitious student | 0 = Weak; 1 = Medium; 2 = Good |
| `essay` | Essay | 1 = A1: grandma's house, good; 2 = A2: grandma's house, medium; 3 = A3: grandma's house, medium; 4 = A4: grandma's house, weak; 5 = B1: Lake Balaton, good; 6 = B2: Lake Balaton, medium; 7 = B3: Lake Balaton, medium; 8 = B4: Lake Balaton, weak |
| `essay_topic` | Essay topic | 1 = Topic A (summer at the grandma's house); 2 = Topic B (summer vacation at Lake Balaton) |
| `essay_quality` | Essay quality | 0 = Weak; 1 = Medium; 2 = Good |
| `writer_boy` | Essay writer is a boy (1 = essay written by the boy, 0 = by the girl) | 0 = Girl; 1 = Boy |
| `ord` | Order of the behavior description | 1 = Committed misbehaviors (negative statements) first; 2 = Not committed (positive statements) first |
| `talking` | Talking out of turn | 0 = Not described; 1 = Described |
| `shouting` | Shouting out | 0 = Not described; 1 = Described |
| `walking` | Walking around | 0 = Not described; 1 = Described |
| `untidiness` | Untidiness | 0 = Not described; 1 = Described |
| `tardines` | Arriving late | 0 = Not described; 1 = Described |
| `teasing` | Verbal aggression | 0 = Not described; 1 = Described |
| `nb` | Number of misbehaviors described (0 to 6) | 0 to 6 |
| `wg` | Essay grade (1 to 5) | 1 = Unsatisfactory; 2 = Satisfactory; 3 = Average; 4 = Good; 5 = Excellent |
| `wg_score` | Essay score (0 to 100) | 1 to 100 (1 missing) |
| `bg` | Behavior grade (2 to 5) | 2 = Bad; 3 = Variable; 4 = Good; 5 = Exemplary |
| `bg_score` | Behavior score (0 to 100) | 1 to 100 |
| `t_female` | Teacher is female (in-service teachers only) | 0 = Male; 1 = Female (165 missing) |
| `t_age` | Teacher age in years (in-service teachers only) | 22 to 69 (165 missing) |
| `t_agegroup` | Teacher age group (in-service teachers only) | 1 = 29 or younger; 2 = 30 to 39; 3 = 40 to 49; 4 = 50 to 59; 5 = 60 or older (165 missing) |
| `t_exp` | Years of teaching experience (in-service teachers only) | 0 to 46 (165 missing) |
| `y_okos_lany` | Number of girls among the 3 smartest students of the class (0 to 3) | 0 to 3 (165 missing) |
| `y_okos_fiu` | Number of boys among the 3 smartest students of the class | 0 to 3 (165 missing) |
| `y_jo_lany` | Number of girls among the 3 best-behaved students of the class | 0 to 3 (165 missing) |
| `y_jo_fiu` | Number of boys among the 3 best-behaved students of the class (0 to 3) | 0 to 3 (165 missing) |
| `T14` | Class size: number of students in the class | 4 to 34 (165 missing) |
| `T15_1` | Number of boys in the class | 2 to 23 (165 missing) |
| `T15_2` | Number of girls in the class | 1 to 21 (165 missing) |
| `t_edu` | Teacher's highest level of education (Screen 3) | 1 = College degree, bachelor's degree (BA, BSc); 2 = University degree (old, undivided program), master's degree (MA, MSc); 3 = PhD; 9 = Don't know / No answer (165 missing) |
| `n_talking` | Own class: students with talking out of turn (number) | 0 to 30 (165 missing) |
| `n_shouting` | Own class: students with shouting out (number) | 0 to 15 (165 missing) |
| `n_walking` | Own class: students with walking around (number) | 0 to 15 (165 missing) |
| `n_untidiness` | Own class: students with untidiness (number) | 0 to 20 (165 missing) |
| `n_tardines` | Own class: students arriving late (number) | 0 to 10 (165 missing) |
| `n_teasing` | Own class: students with verbal aggression (number) | 0 to 15 (165 missing) |
| `n_boy_talking` | Own class: boys with talking out of turn (number) | 0 to 19 (165 missing) |
| `n_girl_talking` | Own class: girls with talking out of turn (number) | 0 to 16 (165 missing) |
| `n_boy_shouting` | Own class: boys with shouting out (number) | 0 to 12 (165 missing) |
| `n_girl_shouting` | Own class: girls with shouting out (number) | 0 to 8 (165 missing) |
| `n_boy_walking` | Own class: boys with walking around (number) | 0 to 12 (165 missing) |
| `n_girl_walking` | Own class: girls with walking around (number) | 0 to 8 (165 missing) |
| `n_boy_untidiness` | Own class: boys with untidiness (number) | 0 to 16 (165 missing) |
| `n_girl_untidiness` | Own class: girls with untidiness (number) | 0 to 10 (165 missing) |
| `n_boy_tardines` | Own class: boys arriving late (number) | 0 to 8 (165 missing) |
| `n_girl_tardines` | Own class: girls arriving late (number) | 0 to 7 (165 missing) |
| `n_boy_teasing` | Own class: boys with verbal aggression (number) | 0 to 13 (165 missing) |
| `n_girl_teasing` | Own class: girls with verbal aggression (number) | 0 to 9 (165 missing) |

## `data/Table_A1.dta`

*Not distributed: available on request for privacy reasons.*

Data label: Table A1: KIFIR data (2024), schools; de-identified, row order shuffled. 3,744 rows, 17 variables.

| Variable | Description | Values |
|---|---|---|
| `sample` | Sample school (1 = took part in the survey, 0 = other school) | 0 = Other school; 1 = Sample school |
| `study_places` | N of study places | 9 to 3053 |
| `classrooms` | N of classrooms | 0 to 350 |
| `sports_hall` | School has sports hall | 0 = No; 1 = Yes |
| `library` | School has library | 0 = No; 1 = Yes |
| `science_lab` | School has science lab | 0 = No; 1 = Yes |
| `region_budapest` | Region: Budapest | 0 = No; 1 = Yes |
| `region_del_alfold` | Region: Dél-Alföld | 0 = No; 1 = Yes |
| `region_del_dunantul` | Region: Dél-Dunántúl | 0 = No; 1 = Yes |
| `region_kozep_dunantul` | Region: Közép-Dunántúl | 0 = No; 1 = Yes |
| `region_nyugat_dunantul` | Region: Nyugat-Dunántúl | 0 = No; 1 = Yes |
| `region_pest` | Region: Pest | 0 = No; 1 = Yes |
| `region_eszak_alfold` | Region: Észak-Alföld | 0 = No; 1 = Yes |
| `region_eszak_magyarorszag` | Region: Észak-Magyarország | 0 = No; 1 = Yes |
| `fin_state` | State-financed | 0 = No; 1 = Yes |
| `fin_church` | Church-financed | 0 = No; 1 = Yes |
| `fin_private` | Private | 0 = No; 1 = Yes |

## `data/Table_A2.dta`

*Not distributed: available on request for privacy reasons.*

Data label: Table A2: NABC data (2022), school sites; de-identified, row order shuffled. 2,576 rows, 10 variables.

| Variable | Description | Values |
|---|---|---|
| `school_id` | School (institution) ID, randomly re-assigned; used to cluster standard errors | 1 to 2209 |
| `sample` | Sample school (1 = took part in the survey, 0 = other school) | 0 = Other school; 1 = Sample school |
| `very_rich` | Very rich students (%) | 0 to 1 |
| `very_poor` | Very poor students (%) | 0 to 1 |
| `roma` | Roma students % | 0 to 1 |
| `test_score` | Test score, 8th grade (std. math & reading avg.) | -3.62141 to 3.85394 |
| `settle_village` | Village (%) | 0 = No; 1 = Yes |
| `settle_town` | Town (%) | 0 = No; 1 = Yes |
| `settle_county_seat` | County seat (%) | 0 = No; 1 = Yes |
| `settle_budapest` | Budapest (capital city) (%) | 0 = No; 1 = Yes |

## `output/estimates/Appendix_G_Table_G1_post.dta`

18 rows, 14 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 essay grade, 2 essay score | 1 to 2 |
| `mod` | Model (moderator) number | 0 to 8 |
| `mname` | Model (moderator) label | text |
| `b_g` | Coefficient of girl | -0.0513241 to -0.0345955 |
| `se_g` | Standard error of girl | 0.0442138 to 0.0453298 |
| `p_g` | p-value of girl | 0.258415 to 0.437264 |
| `b_m` | Coefficient of the moderator | -0.155884 to 0.149652 (2 missing) |
| `se_m` | Standard error of the moderator | 0.0263227 to 0.169753 (2 missing) |
| `p_m` | p-value of the moderator | 0.0599003 to 0.949829 (2 missing) |
| `b_i` | Coefficient of girl x moderator | -0.103468 to 0.0756916 (2 missing) |
| `se_i` | Standard error of girl x moderator | 0.0292633 to 0.169797 (2 missing) |
| `p_i` | p-value of girl x moderator | 0.246098 to 0.963727 (2 missing) |
| `n` | Number of observations (teachers in the category, or assessments in the model) | 1854 to 1854 |
| `ncl` | Number of teachers (clusters) in the model | 309 to 309 |

## `output/estimates/Check_manuscript_numbers_results.dta`

235 rows, 2 variables.

| Variable | Description | Values |
|---|---|---|
| `item` | Statement checked in the manuscript | text |
| `value` | Value computed from the data | -2.06476 to 3072 |

## `output/estimates/Figure_2_data.dta`

Data label: Factorial survey experiment, in-service teachers (one row per assessed fictitiou. 2,025 rows, 55 variables.

| Variable | Description | Values |
|---|---|---|
| `token` | Teacher ID (survey token) | text |
| `school_id` | School ID | 1 to 289 |
| `survey_date` | Date of the survey (day the questionnaire was started) | text |
| `student` | Position of the fictitious student (1 to 6) | 1 to 6 |
| `nev` | First name of the fictitious student | 1 to 12 |
| `girl` | Girl (1 = girl's first name, 0 = boy's first name) | 0 to 1 |
| `ability` | Ability level of the fictitious student | 0 to 2 |
| `essay` | Essay | 1 to 8 |
| `essay_topic` | Essay topic | 1 to 2 |
| `essay_quality` | Essay quality | 0 to 2 |
| `writer_boy` | Essay writer is a boy (1 = essay written by the boy, 0 = by the girl) | 0 to 1 |
| `ord` | Order of the behavior description | 1 to 2 |
| `talking` | Talking out of turn | 0 to 1 |
| `shouting` | Shouting out | 0 to 1 |
| `walking` | Walking around | 0 to 1 |
| `untidiness` | Untidiness | 0 to 1 |
| `tardines` | Arriving late | 0 to 1 |
| `teasing` | Verbal aggression | 0 to 1 |
| `nb` | Number of misbehaviors described (0 to 6) | 0 to 6 |
| `wg` | Essay grade (1 to 5) | 1 to 5 |
| `wg_score` | Essay score (0 to 100) | 1 to 100 (1 missing) |
| `bg` | Behavior grade (2 to 5) | 2 to 5 |
| `bg_score` | Behavior score (0 to 100) | 1 to 100 |
| `t_female` | Teacher is female (in-service teachers only) | 0 to 1 (165 missing) |
| `t_age` | Teacher age in years (in-service teachers only) | 22 to 69 (165 missing) |
| `t_agegroup` | Teacher age group (in-service teachers only) | 1 to 5 (165 missing) |
| `t_exp` | Years of teaching experience (in-service teachers only) | 0 to 46 (165 missing) |
| `y_okos_lany` | Number of girls among the 3 smartest students of the class (0 to 3) | 0 to 3 (165 missing) |
| `y_okos_fiu` | Number of boys among the 3 smartest students of the class | 0 to 3 (165 missing) |
| `y_jo_lany` | Number of girls among the 3 best-behaved students of the class | 0 to 3 (165 missing) |
| `y_jo_fiu` | Number of boys among the 3 best-behaved students of the class (0 to 3) | 0 to 3 (165 missing) |
| `T14` | Class size: number of students in the class | 4 to 34 (165 missing) |
| `T15_1` | Number of boys in the class | 2 to 23 (165 missing) |
| `T15_2` | Number of girls in the class | 1 to 21 (165 missing) |
| `t_edu` | Teacher's highest level of education (Screen 3) | 1 to 9 (165 missing) |
| `n_talking` | Own class: students with talking out of turn (number) | 0 to 30 (165 missing) |
| `n_shouting` | Own class: students with shouting out (number) | 0 to 15 (165 missing) |
| `n_walking` | Own class: students with walking around (number) | 0 to 15 (165 missing) |
| `n_untidiness` | Own class: students with untidiness (number) | 0 to 20 (165 missing) |
| `n_tardines` | Own class: students arriving late (number) | 0 to 10 (165 missing) |
| `n_teasing` | Own class: students with verbal aggression (number) | 0 to 15 (165 missing) |
| `n_boy_talking` | Own class: boys with talking out of turn (number) | 0 to 19 (165 missing) |
| `n_girl_talking` | Own class: girls with talking out of turn (number) | 0 to 16 (165 missing) |
| `n_boy_shouting` | Own class: boys with shouting out (number) | 0 to 12 (165 missing) |
| `n_girl_shouting` | Own class: girls with shouting out (number) | 0 to 8 (165 missing) |
| `n_boy_walking` | Own class: boys with walking around (number) | 0 to 12 (165 missing) |
| `n_girl_walking` | Own class: girls with walking around (number) | 0 to 8 (165 missing) |
| `n_boy_untidiness` | Own class: boys with untidiness (number) | 0 to 16 (165 missing) |
| `n_girl_untidiness` | Own class: girls with untidiness (number) | 0 to 10 (165 missing) |
| `n_boy_tardines` | Own class: boys arriving late (number) | 0 to 8 (165 missing) |
| `n_girl_tardines` | Own class: girls arriving late (number) | 0 to 7 (165 missing) |
| `n_boy_teasing` | Own class: boys with verbal aggression (number) | 0 to 13 (165 missing) |
| `n_girl_teasing` | Own class: girls with verbal aggression (number) | 0 to 9 (165 missing) |
| `z_bg` | Standardized values of bg | -1.80765 to 1.55368 |
| `z_bg_score` | Standardized values of bg_score | -3.27917 to 1.58611 |

## `output/estimates/Figure_2_h2b.dta`

52 rows, 20 variables.

| Variable | Description | Values |
|---|---|---|
| `outcome` | Outcome: bg = behavior grade, bg_score = behavior score, wg = essay grade, wg_score = essay score | text |
| `spec` | Specification of the behavior terms: domain or frequency | text |
| `fam` | Hypothesis family for the multiple-testing correction: girl = gender gap among well-behaved students (beta1), main = behavior terms (beta2), inter = girl x behavior terms (beta3) | text |
| `term` | Term (regressor) label | text |
| `glab` | Label of the girl term | text |
| `b_sd` | Coefficient, in SD of the outcome | -2.49537 to 0.220035 |
| `se_sd` | Standard error clustered by teacher, in SD of the outcome | 0.0382289 to 0.102969 |
| `p` | Two-sided p-value | 1.26509e-145 to 0.987561 |
| `lo` | Lower limit of the 95% confidence interval | -2.60926 to 0.0777905 |
| `hi` | Upper limit of the 95% confidence interval | -2.38148 to 0.382057 |
| `mde` | Design minimum detectable effect (80% power, 5% two-sided test), from the cell sizes | 0.201926 to 0.481807 |
| `rmde` | Realized minimum detectable effect: MDE multiplier x estimated standard error | 0.107387 to 0.289245 |
| `sig` | p < 0.05 (1 = yes) | 0 to 1 |
| `rowlab` | Row label in the figure | text |
| `p_holm` | Holm-adjusted p-value within the family | 3.03621e-144 to 1 |
| `p_bh` | Benjamini-Hochberg-adjusted p-value within the family | 3.03621e-144 to 0.987561 |
| `p_by` | Benjamini-Yekutieli-adjusted p-value within the family | 1.14646e-143 to 1 |
| `survives_holm` | Holm-adjusted p-value < 0.05 (1 = yes) | 0 to 1 |
| `rk` | Rank of the p-value within the family | 1 to 24 |
| `mfam` | Number of tests in the family | 4 to 24 |

## `output/estimates/Figure_3_data.dta`

Data label: Factorial survey experiment, in-service teachers (one row per assessed fictitiou. 2,025 rows, 55 variables.

| Variable | Description | Values |
|---|---|---|
| `token` | Teacher ID (survey token) | text |
| `school_id` | School ID | 1 to 289 |
| `survey_date` | Date of the survey (day the questionnaire was started) | text |
| `student` | Position of the fictitious student (1 to 6) | 1 to 6 |
| `nev` | First name of the fictitious student | 1 to 12 |
| `girl` | Girl (1 = girl's first name, 0 = boy's first name) | 0 to 1 |
| `ability` | Ability level of the fictitious student | 0 to 2 |
| `essay` | Essay | 1 to 8 |
| `essay_topic` | Essay topic | 1 to 2 |
| `essay_quality` | Essay quality | 0 to 2 |
| `writer_boy` | Essay writer is a boy (1 = essay written by the boy, 0 = by the girl) | 0 to 1 |
| `ord` | Order of the behavior description | 1 to 2 |
| `talking` | Talking out of turn | 0 to 1 |
| `shouting` | Shouting out | 0 to 1 |
| `walking` | Walking around | 0 to 1 |
| `untidiness` | Untidiness | 0 to 1 |
| `tardines` | Arriving late | 0 to 1 |
| `teasing` | Verbal aggression | 0 to 1 |
| `nb` | Number of misbehaviors described (0 to 6) | 0 to 6 |
| `wg` | Essay grade (1 to 5) | 1 to 5 |
| `wg_score` | Essay score (0 to 100) | 1 to 100 (1 missing) |
| `bg` | Behavior grade (2 to 5) | 2 to 5 |
| `bg_score` | Behavior score (0 to 100) | 1 to 100 |
| `t_female` | Teacher is female (in-service teachers only) | 0 to 1 (165 missing) |
| `t_age` | Teacher age in years (in-service teachers only) | 22 to 69 (165 missing) |
| `t_agegroup` | Teacher age group (in-service teachers only) | 1 to 5 (165 missing) |
| `t_exp` | Years of teaching experience (in-service teachers only) | 0 to 46 (165 missing) |
| `y_okos_lany` | Number of girls among the 3 smartest students of the class (0 to 3) | 0 to 3 (165 missing) |
| `y_okos_fiu` | Number of boys among the 3 smartest students of the class | 0 to 3 (165 missing) |
| `y_jo_lany` | Number of girls among the 3 best-behaved students of the class | 0 to 3 (165 missing) |
| `y_jo_fiu` | Number of boys among the 3 best-behaved students of the class (0 to 3) | 0 to 3 (165 missing) |
| `T14` | Class size: number of students in the class | 4 to 34 (165 missing) |
| `T15_1` | Number of boys in the class | 2 to 23 (165 missing) |
| `T15_2` | Number of girls in the class | 1 to 21 (165 missing) |
| `t_edu` | Teacher's highest level of education (Screen 3) | 1 to 9 (165 missing) |
| `n_talking` | Own class: students with talking out of turn (number) | 0 to 30 (165 missing) |
| `n_shouting` | Own class: students with shouting out (number) | 0 to 15 (165 missing) |
| `n_walking` | Own class: students with walking around (number) | 0 to 15 (165 missing) |
| `n_untidiness` | Own class: students with untidiness (number) | 0 to 20 (165 missing) |
| `n_tardines` | Own class: students arriving late (number) | 0 to 10 (165 missing) |
| `n_teasing` | Own class: students with verbal aggression (number) | 0 to 15 (165 missing) |
| `n_boy_talking` | Own class: boys with talking out of turn (number) | 0 to 19 (165 missing) |
| `n_girl_talking` | Own class: girls with talking out of turn (number) | 0 to 16 (165 missing) |
| `n_boy_shouting` | Own class: boys with shouting out (number) | 0 to 12 (165 missing) |
| `n_girl_shouting` | Own class: girls with shouting out (number) | 0 to 8 (165 missing) |
| `n_boy_walking` | Own class: boys with walking around (number) | 0 to 12 (165 missing) |
| `n_girl_walking` | Own class: girls with walking around (number) | 0 to 8 (165 missing) |
| `n_boy_untidiness` | Own class: boys with untidiness (number) | 0 to 16 (165 missing) |
| `n_girl_untidiness` | Own class: girls with untidiness (number) | 0 to 10 (165 missing) |
| `n_boy_tardines` | Own class: boys arriving late (number) | 0 to 8 (165 missing) |
| `n_girl_tardines` | Own class: girls arriving late (number) | 0 to 7 (165 missing) |
| `n_boy_teasing` | Own class: boys with verbal aggression (number) | 0 to 13 (165 missing) |
| `n_girl_teasing` | Own class: girls with verbal aggression (number) | 0 to 9 (165 missing) |
| `z_wg` | Standardized values of wg | -2.63492 to 1.55818 |
| `z_wg_score` | Standardized values of wg_score | -3.3816 to 1.72171 (1 missing) |

## `output/estimates/Figure_3_h2b.dta`

52 rows, 20 variables.

| Variable | Description | Values |
|---|---|---|
| `outcome` | Outcome: bg = behavior grade, bg_score = behavior score, wg = essay grade, wg_score = essay score | text |
| `spec` | Specification of the behavior terms: domain or frequency | text |
| `fam` | Hypothesis family for the multiple-testing correction: girl = gender gap among well-behaved students (beta1), main = behavior terms (beta2), inter = girl x behavior terms (beta3) | text |
| `term` | Term (regressor) label | text |
| `glab` | Label of the girl term | text |
| `b_sd` | Coefficient, in SD of the outcome | -0.437202 to 0.431689 |
| `se_sd` | Standard error clustered by teacher, in SD of the outcome | 0.0685341 to 0.17544 |
| `p` | Two-sided p-value | 0.00012379 to 0.98825 |
| `lo` | Lower limit of the 95% confidence interval | -0.677732 to 0.106872 |
| `hi` | Upper limit of the 95% confidence interval | -0.215623 to 0.756506 |
| `mde` | Design minimum detectable effect (80% power, 5% two-sided test), from the cell sizes | 0.201926 to 0.481807 |
| `rmde` | Realized minimum detectable effect: MDE multiplier x estimated standard error | 0.192516 to 0.49282 |
| `sig` | p < 0.05 (1 = yes) | 0 to 1 |
| `rowlab` | Row label in the figure | text |
| `p_holm` | Holm-adjusted p-value within the family | 0.00297096 to 1 |
| `p_bh` | Benjamini-Hochberg-adjusted p-value within the family | 0.00297096 to 0.98825 |
| `p_by` | Benjamini-Yekutieli-adjusted p-value within the family | 0.0112182 to 1 |
| `survives_holm` | Holm-adjusted p-value < 0.05 (1 = yes) | 0 to 1 |
| `rk` | Rank of the p-value within the family | 1 to 24 |
| `mfam` | Number of tests in the family | 4 to 24 |

## `output/estimates/Figure_4_lines.dta`

25 rows, 10 variables.

| Variable | Description | Values |
|---|---|---|
| `x` | Number of misbehaviors (continuous, for the lines) | 0 to 6 |
| `estboys` | Boys: point estimate, essay grade in SD | -0.411019 to 0 |
| `loboys` | Boys: lower limit of the 95% confidence interval | -0.608007 to 0 |
| `hiboys` | Boys: upper limit of the 95% confidence interval | -0.214031 to 0 |
| `estgap` | Gender gap (girls minus boys): point estimate, essay grade in SD | -0.238615 to 0.146414 |
| `logap` | Gender gap (girls minus boys): lower limit of the 95% confidence interval | -0.405993 to -0.00679275 |
| `higap` | Gender gap (girls minus boys): upper limit of the 95% confidence interval | -0.0712362 to 0.29962 |
| `estgirls` | Girls: point estimate, essay grade in SD | -0.025991 to 0 |
| `logirls` | Girls: lower limit of the 95% confidence interval | -0.205892 to 0 |
| `higirls` | Girls: upper limit of the 95% confidence interval | 0 to 0.15391 |

## `output/estimates/Figure_4_marks.dta`

7 rows, 10 variables.

| Variable | Description | Values |
|---|---|---|
| `j` | Number of misbehaviors (0 to 6) | 0 to 6 |
| `estboys` | Boys: point estimate, essay grade in SD | -0.364807 to 0.0429092 |
| `loboys` | Boys: lower limit of the 95% confidence interval | -0.589095 to 0 |
| `hiboys` | Boys: upper limit of the 95% confidence interval | -0.140518 to 0.263171 |
| `estgap` | Gender gap (girls minus boys): point estimate, essay grade in SD | -0.356364 to 0.161414 |
| `logap` | Gender gap (girls minus boys): lower limit of the 95% confidence interval | -0.587777 to -0.0633233 |
| `higap` | Gender gap (girls minus boys): upper limit of the 95% confidence interval | -0.124951 to 0.410762 |
| `estgirls` | Girls: point estimate, essay grade in SD | -0.10244 to 0.0458177 |
| `logirls` | Girls: lower limit of the 95% confidence interval | -0.345966 to 0 |
| `higirls` | Girls: upper limit of the 95% confidence interval | 0 to 0.283858 |

## `output/estimates/Figure_5_estimates.dta`

66 rows, 6 variables.

| Variable | Description | Values |
|---|---|---|
| `grid` | Scenario: complement = share of misbehaving girls is one minus the share of misbehaving boys; equal = same share for both | text |
| `row` | Scenario row (1 to 11); share of misbehaving boys = (row - 1)/10 | 1 to 11 |
| `est` | Point estimate (linear combination of coefficients) | -0.264885 to 0.417095 |
| `lo` | Lower limit of the 95% confidence interval | -0.417922 to 0.220516 (4 missing) |
| `hi` | Upper limit of the 95% confidence interval | -0.111848 to 0.613673 (4 missing) |
| `part` | Component: BOYS = behavior penalty term of boys, GIRLS = behavior penalty term of girls, TOT = gender gap (girls minus boys) | text |

## `output/estimates/Figure_A1_estimates.dta`

Data label: Factorial survey experiment, in-service teachers (one row per assessed fictitiou. 2 rows, 7 variables.

| Variable | Description | Values |
|---|---|---|
| `t_female` | Teacher is female (in-service teachers only) | 0 to 1 |
| `n` | Number of observations (teachers in the category, or assessments in the model) | 27 to 283 |
| `p` | Percent | 8.70968 to 91.2903 |
| `se` | Standard error | 0.0160152 to 0.0160152 |
| `lb` | Lower limit of the 95% confidence interval | 5.5707 to 88.1513 |
| `ub` | Upper limit of the 95% confidence interval | 11.8487 to 94.4293 |
| `national` | Official national statistics, percent | 16 to 84 |

## `output/estimates/Figure_A2_estimates.dta`

Data label: Factorial survey experiment, in-service teachers (one row per assessed fictitiou. 5 rows, 7 variables.

| Variable | Description | Values |
|---|---|---|
| `t_age` | Teacher age in years (in-service teachers only) | 1 to 5 |
| `n` | Number of observations (teachers in the category, or assessments in the model) | 19 to 121 |
| `p` | Percent | 6.12903 to 39.0323 |
| `se` | Standard error | 0.0136233 to 0.0277065 |
| `lb` | Lower limit of the 95% confidence interval | 3.45888 to 33.6018 |
| `ub` | Upper limit of the 95% confidence interval | 8.79919 to 44.4627 |
| `national` | Official national statistics, percent | 6.4 to 35.7 |

## `output/estimates/Figure_G1_post.dta`

18 rows, 12 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 essay grade, 2 essay score | 1 to 2 |
| `ord` | Row order | 0 to 8 |
| `term` | Term (regressor) label | text |
| `b` | Coefficient | -0.103468 to 0.0756916 |
| `se` | Standard error | 0.0292633 to 0.169797 |
| `lo` | Lower limit of the 95% confidence interval | -0.304792 to -0.0599057 |
| `hi` | Upper limit of the 95% confidence interval | 0.0389493 to 0.397848 |
| `p` | Two-sided p-value | 0.246098 to 0.963727 |
| `mde` | Design minimum detectable effect (80% power, 5% two-sided test), from the cell sizes | 0.0822022 to 0.476968 |
| `n` | Number of observations (teachers in the category, or assessments in the model) | 1854 to 1854 |
| `ncl` | Number of teachers (clusters) in the model | 309 to 309 |
| `p_holm` | Holm-adjusted p-value within the family | 1 to 1 (2 missing) |

## `output/estimates/Figure_K1_data.dta`

Data label: Factorial survey experiment, in-service teachers (one row per assessed fictitiou. 2,025 rows, 55 variables.

| Variable | Description | Values |
|---|---|---|
| `token` | Teacher ID (survey token) | text |
| `school_id` | School ID | 1 to 289 |
| `survey_date` | Date of the survey (day the questionnaire was started) | text |
| `student` | Position of the fictitious student (1 to 6) | 1 to 6 |
| `nev` | First name of the fictitious student | 1 to 12 |
| `girl` | Girl (1 = girl's first name, 0 = boy's first name) | 0 to 1 |
| `ability` | Ability level of the fictitious student | 0 to 2 |
| `essay` | Essay | 1 to 8 |
| `essay_topic` | Essay topic | 1 to 2 |
| `essay_quality` | Essay quality | 0 to 2 |
| `writer_boy` | Essay writer is a boy (1 = essay written by the boy, 0 = by the girl) | 0 to 1 |
| `ord` | Order of the behavior description | 1 to 2 |
| `talking` | Talking out of turn | 0 to 1 |
| `shouting` | Shouting out | 0 to 1 |
| `walking` | Walking around | 0 to 1 |
| `untidiness` | Untidiness | 0 to 1 |
| `tardines` | Arriving late | 0 to 1 |
| `teasing` | Verbal aggression | 0 to 1 |
| `nb` | Number of misbehaviors described (0 to 6) | 0 to 6 |
| `wg` | Essay grade (1 to 5) | 1 to 5 |
| `wg_score` | Essay score (0 to 100) | 1 to 100 (1 missing) |
| `bg` | Behavior grade (2 to 5) | 2 to 5 |
| `bg_score` | Behavior score (0 to 100) | 1 to 100 |
| `t_female` | Teacher is female (in-service teachers only) | 0 to 1 (165 missing) |
| `t_age` | Teacher age in years (in-service teachers only) | 22 to 69 (165 missing) |
| `t_agegroup` | Teacher age group (in-service teachers only) | 1 to 5 (165 missing) |
| `t_exp` | Years of teaching experience (in-service teachers only) | 0 to 46 (165 missing) |
| `y_okos_lany` | Number of girls among the 3 smartest students of the class (0 to 3) | 0 to 3 (165 missing) |
| `y_okos_fiu` | Number of boys among the 3 smartest students of the class | 0 to 3 (165 missing) |
| `y_jo_lany` | Number of girls among the 3 best-behaved students of the class | 0 to 3 (165 missing) |
| `y_jo_fiu` | Number of boys among the 3 best-behaved students of the class (0 to 3) | 0 to 3 (165 missing) |
| `T14` | Class size: number of students in the class | 4 to 34 (165 missing) |
| `T15_1` | Number of boys in the class | 2 to 23 (165 missing) |
| `T15_2` | Number of girls in the class | 1 to 21 (165 missing) |
| `t_edu` | Teacher's highest level of education (Screen 3) | 1 to 9 (165 missing) |
| `n_talking` | Own class: students with talking out of turn (number) | 0 to 30 (165 missing) |
| `n_shouting` | Own class: students with shouting out (number) | 0 to 15 (165 missing) |
| `n_walking` | Own class: students with walking around (number) | 0 to 15 (165 missing) |
| `n_untidiness` | Own class: students with untidiness (number) | 0 to 20 (165 missing) |
| `n_tardines` | Own class: students arriving late (number) | 0 to 10 (165 missing) |
| `n_teasing` | Own class: students with verbal aggression (number) | 0 to 15 (165 missing) |
| `n_boy_talking` | Own class: boys with talking out of turn (number) | 0 to 19 (165 missing) |
| `n_girl_talking` | Own class: girls with talking out of turn (number) | 0 to 16 (165 missing) |
| `n_boy_shouting` | Own class: boys with shouting out (number) | 0 to 12 (165 missing) |
| `n_girl_shouting` | Own class: girls with shouting out (number) | 0 to 8 (165 missing) |
| `n_boy_walking` | Own class: boys with walking around (number) | 0 to 12 (165 missing) |
| `n_girl_walking` | Own class: girls with walking around (number) | 0 to 8 (165 missing) |
| `n_boy_untidiness` | Own class: boys with untidiness (number) | 0 to 16 (165 missing) |
| `n_girl_untidiness` | Own class: girls with untidiness (number) | 0 to 10 (165 missing) |
| `n_boy_tardines` | Own class: boys arriving late (number) | 0 to 8 (165 missing) |
| `n_girl_tardines` | Own class: girls arriving late (number) | 0 to 7 (165 missing) |
| `n_boy_teasing` | Own class: boys with verbal aggression (number) | 0 to 13 (165 missing) |
| `n_girl_teasing` | Own class: girls with verbal aggression (number) | 0 to 9 (165 missing) |
| `z_bg` | Standardized values of bg | -1.80765 to 1.55368 |
| `z_bg_score` | Standardized values of bg_score | -3.27917 to 1.58611 |

## `output/estimates/Figure_K1_h2b.dta`

52 rows, 20 variables.

| Variable | Description | Values |
|---|---|---|
| `outcome` | Outcome: bg = behavior grade, bg_score = behavior score, wg = essay grade, wg_score = essay score | text |
| `spec` | Specification of the behavior terms: domain or frequency | text |
| `fam` | Hypothesis family for the multiple-testing correction: girl = gender gap among well-behaved students (beta1), main = behavior terms (beta2), inter = girl x behavior terms (beta3) | text |
| `term` | Term (regressor) label | text |
| `glab` | Label of the girl term | text |
| `b_sd` | Coefficient, in SD of the outcome | -2.49464 to 0.216761 |
| `se_sd` | Standard error clustered by teacher, in SD of the outcome | 0.0392574 to 0.104164 |
| `p` | Two-sided p-value | 5.44195e-145 to 0.966244 |
| `lo` | Lower limit of the 95% confidence interval | -2.60905 to 0.0733739 |
| `hi` | Upper limit of the 95% confidence interval | -2.38024 to 0.387443 |
| `mde` | Design minimum detectable effect (80% power, 5% two-sided test), from the cell sizes | 0.201926 to 0.481807 |
| `rmde` | Realized minimum detectable effect: MDE multiplier x estimated standard error | 0.110276 to 0.292602 |
| `sig` | p < 0.05 (1 = yes) | 0 to 1 |
| `rowlab` | Row label in the figure | text |
| `p_holm` | Holm-adjusted p-value within the family | 1.30607e-143 to 1 |
| `p_bh` | Benjamini-Hochberg-adjusted p-value within the family | 1.30607e-143 to 0.966244 |
| `p_by` | Benjamini-Yekutieli-adjusted p-value within the family | 4.93166e-143 to 1 |
| `survives_holm` | Holm-adjusted p-value < 0.05 (1 = yes) | 0 to 1 |
| `rk` | Rank of the p-value within the family | 1 to 24 |
| `mfam` | Number of tests in the family | 4 to 24 |

## `output/estimates/Figure_K2_data.dta`

Data label: Factorial survey experiment, in-service teachers (one row per assessed fictitiou. 2,025 rows, 55 variables.

| Variable | Description | Values |
|---|---|---|
| `token` | Teacher ID (survey token) | text |
| `school_id` | School ID | 1 to 289 |
| `survey_date` | Date of the survey (day the questionnaire was started) | text |
| `student` | Position of the fictitious student (1 to 6) | 1 to 6 |
| `nev` | First name of the fictitious student | 1 to 12 |
| `girl` | Girl (1 = girl's first name, 0 = boy's first name) | 0 to 1 |
| `ability` | Ability level of the fictitious student | 0 to 2 |
| `essay` | Essay | 1 to 8 |
| `essay_topic` | Essay topic | 1 to 2 |
| `essay_quality` | Essay quality | 0 to 2 |
| `writer_boy` | Essay writer is a boy (1 = essay written by the boy, 0 = by the girl) | 0 to 1 |
| `ord` | Order of the behavior description | 1 to 2 |
| `talking` | Talking out of turn | 0 to 1 |
| `shouting` | Shouting out | 0 to 1 |
| `walking` | Walking around | 0 to 1 |
| `untidiness` | Untidiness | 0 to 1 |
| `tardines` | Arriving late | 0 to 1 |
| `teasing` | Verbal aggression | 0 to 1 |
| `nb` | Number of misbehaviors described (0 to 6) | 0 to 6 |
| `wg` | Essay grade (1 to 5) | 1 to 5 |
| `wg_score` | Essay score (0 to 100) | 1 to 100 (1 missing) |
| `bg` | Behavior grade (2 to 5) | 2 to 5 |
| `bg_score` | Behavior score (0 to 100) | 1 to 100 |
| `t_female` | Teacher is female (in-service teachers only) | 0 to 1 (165 missing) |
| `t_age` | Teacher age in years (in-service teachers only) | 22 to 69 (165 missing) |
| `t_agegroup` | Teacher age group (in-service teachers only) | 1 to 5 (165 missing) |
| `t_exp` | Years of teaching experience (in-service teachers only) | 0 to 46 (165 missing) |
| `y_okos_lany` | Number of girls among the 3 smartest students of the class (0 to 3) | 0 to 3 (165 missing) |
| `y_okos_fiu` | Number of boys among the 3 smartest students of the class | 0 to 3 (165 missing) |
| `y_jo_lany` | Number of girls among the 3 best-behaved students of the class | 0 to 3 (165 missing) |
| `y_jo_fiu` | Number of boys among the 3 best-behaved students of the class (0 to 3) | 0 to 3 (165 missing) |
| `T14` | Class size: number of students in the class | 4 to 34 (165 missing) |
| `T15_1` | Number of boys in the class | 2 to 23 (165 missing) |
| `T15_2` | Number of girls in the class | 1 to 21 (165 missing) |
| `t_edu` | Teacher's highest level of education (Screen 3) | 1 to 9 (165 missing) |
| `n_talking` | Own class: students with talking out of turn (number) | 0 to 30 (165 missing) |
| `n_shouting` | Own class: students with shouting out (number) | 0 to 15 (165 missing) |
| `n_walking` | Own class: students with walking around (number) | 0 to 15 (165 missing) |
| `n_untidiness` | Own class: students with untidiness (number) | 0 to 20 (165 missing) |
| `n_tardines` | Own class: students arriving late (number) | 0 to 10 (165 missing) |
| `n_teasing` | Own class: students with verbal aggression (number) | 0 to 15 (165 missing) |
| `n_boy_talking` | Own class: boys with talking out of turn (number) | 0 to 19 (165 missing) |
| `n_girl_talking` | Own class: girls with talking out of turn (number) | 0 to 16 (165 missing) |
| `n_boy_shouting` | Own class: boys with shouting out (number) | 0 to 12 (165 missing) |
| `n_girl_shouting` | Own class: girls with shouting out (number) | 0 to 8 (165 missing) |
| `n_boy_walking` | Own class: boys with walking around (number) | 0 to 12 (165 missing) |
| `n_girl_walking` | Own class: girls with walking around (number) | 0 to 8 (165 missing) |
| `n_boy_untidiness` | Own class: boys with untidiness (number) | 0 to 16 (165 missing) |
| `n_girl_untidiness` | Own class: girls with untidiness (number) | 0 to 10 (165 missing) |
| `n_boy_tardines` | Own class: boys arriving late (number) | 0 to 8 (165 missing) |
| `n_girl_tardines` | Own class: girls arriving late (number) | 0 to 7 (165 missing) |
| `n_boy_teasing` | Own class: boys with verbal aggression (number) | 0 to 13 (165 missing) |
| `n_girl_teasing` | Own class: girls with verbal aggression (number) | 0 to 9 (165 missing) |
| `z_wg` | Standardized values of wg | -2.63492 to 1.55818 |
| `z_wg_score` | Standardized values of wg_score | -3.3816 to 1.72171 (1 missing) |

## `output/estimates/Figure_K2_h2b.dta`

52 rows, 20 variables.

| Variable | Description | Values |
|---|---|---|
| `outcome` | Outcome: bg = behavior grade, bg_score = behavior score, wg = essay grade, wg_score = essay score | text |
| `spec` | Specification of the behavior terms: domain or frequency | text |
| `fam` | Hypothesis family for the multiple-testing correction: girl = gender gap among well-behaved students (beta1), main = behavior terms (beta2), inter = girl x behavior terms (beta3) | text |
| `term` | Term (regressor) label | text |
| `glab` | Label of the girl term | text |
| `b_sd` | Coefficient, in SD of the outcome | -0.3644 to 0.311734 |
| `se_sd` | Standard error clustered by teacher, in SD of the outcome | 0.0494572 to 0.137108 |
| `p` | Two-sided p-value | 5.83422e-05 to 0.97915 |
| `lo` | Lower limit of the 95% confidence interval | -0.548657 to 0.0621788 |
| `hi` | Upper limit of the 95% confidence interval | -0.188203 to 0.561289 |
| `mde` | Design minimum detectable effect (80% power, 5% two-sided test), from the cell sizes | 0.201926 to 0.481807 |
| `rmde` | Realized minimum detectable effect: MDE multiplier x estimated standard error | 0.138928 to 0.385144 |
| `sig` | p < 0.05 (1 = yes) | 0 to 1 |
| `rowlab` | Row label in the figure | text |
| `p_holm` | Holm-adjusted p-value within the family | 0.00140021 to 1 |
| `p_bh` | Benjamini-Hochberg-adjusted p-value within the family | 0.00140021 to 0.97915 |
| `p_by` | Benjamini-Yekutieli-adjusted p-value within the family | 0.00528715 to 1 |
| `survives_holm` | Holm-adjusted p-value < 0.05 (1 = yes) | 0 to 1 |
| `rk` | Rank of the p-value within the family | 1 to 24 |
| `mfam` | Number of tests in the family | 4 to 24 |

## `output/estimates/Table_F1.dta`

11 rows, 6 variables.

| Variable | Description | Values |
|---|---|---|
| `ord` | Row order | 1 to 11 |
| `comp` | Comparison | text |
| `spec` | Specification: Domain, Frequency or Both | text |
| `groups` | Groups compared | text |
| `sizes` | Group sizes (assessments) | text |
| `mdev` | Minimum detectable effect (SD) | text |

## `output/estimates/Table_H1_cells.dta`

Estimates and Holm-adjusted p-values written by `Table_H1.do`. 8 rows, 15 variables.

| Variable | Description | Values |
|---|---|---|
| `spec` |  | text |
| `yvar` |  | text |
| `ord` |  | 1 to 8 |
| `N` |  | 2024 to 2025 |
| `dfB` |  | 7 to 7 |
| `FB` |  | 1.38782 to 2.68515 |
| `pB` |  | 0.010079 to 0.20908 |
| `dfC` |  | 6 to 6 |
| `FC` |  | 0.70475 to 2.77323 |
| `pC` |  | 0.01194 to 0.645964 |
| `rkB` |  | 1 to 8 |
| `holmB` |  | 0.08063 to 0.20908 |
| `rkC` |  | 1 to 8 |
| `holmC` |  | 0.095521 to 0.645964 |
| `confirmatory` |  | 0 or 1 |

## `output/estimates/Table_I1.dta`

23 rows, 9 variables.

| Variable | Description | Values |
|---|---|---|
| `ord` | Row order | 1 to 23 |
| `fmt` | Display format of the row: 0 heading, 1 share, 2 mean in SD, 3 mean, 4 joint test | 0 to 4 |
| `var` | Row label | text |
| `n_c` | Number of completers (teachers who rated all six students) | 318 to 318 (7 missing) |
| `n_l` | Number of leavers (teachers who stopped early) | 50 to 50 (7 missing) |
| `m_c` | Share or mean among completers | -0.0175323 to 64.2264 (7 missing) |
| `m_l` | Share or mean among leavers | -0.160994 to 72.12 (7 missing) |
| `diff` | Leavers minus completers | -5.77107 to 7.89358 (7 missing) |
| `p` | Two-sided p-value | 5.02274e-07 to 0.973845 (5 missing) |

## `output/estimates/Table_I1_fmt.dta`

24 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `lab` | Row label | text |
| `c_c` | Completers: share or mean | text |
| `c_l` | Leavers: share or mean | text |
| `c_p` | p-value | text |
| `c_n` | Number of teachers (completers / leavers) | text |

## `output/estimates/Table_I2_coefs.dta`

39 rows, 13 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 1 to 1 |
| `spec` | Specification: 1 domain, 2 frequency | 1 to 1 |
| `samp` | Sample: 1 all teachers, 2 completers, 3 leavers | 1 to 3 |
| `tno` | Term number: 0 girl (beta1), 1 to 6 behavior terms (beta2), 7 to 12 girl x behav | 0 to 12 |
| `term` | Term label | text |
| `b` | Coefficient (SD of the outcome) | -0.872882 to 0.642014 |
| `se` | Standard error clustered by teacher | 0.0433539 to 0.305817 |
| `p` | Two-sided p-value (t, df = clusters - 1) | 1.78917e-49 to 0.978703 |
| `lo` | Lower limit of the 95% confidence interval | -1.37763 to 0.0518415 |
| `hi` | Upper limit of the 95% confidence interval | -0.771177 to 1.23219 |
| `n` | Number of assessments in the model | 117 to 2025 |
| `ncl` | Number of teachers in the model | 50 to 368 |
| `omit` | Coefficient not estimable: term dropped or standard error zero (1 = yes) | 0 to 0 |

## `output/estimates/Table_I2_fmt.dta`

27 rows, 6 variables.

| Variable | Description | Values |
|---|---|---|
| `d1` | Term | text |
| `d2` | All teachers: coefficient, then standard error below | text |
| `d3` | Completers: coefficient, then standard error below | text |
| `d4` | Leavers: coefficient, then standard error below | text |
| `d5` | Completers - leavers: difference, then standard error below | text |
| `nt` | Table note: number of assessments and teachers | text |

## `output/estimates/Table_I2_joint.dta`

1 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 1 to 1 |
| `spec` | Specification: 1 domain, 2 frequency | 1 to 1 |
| `F` | Wald F: all coefficients equal in completers and leavers | 2.89712 to 2.89712 |
| `df` | Numerator degrees of freedom | 14 to 14 |
| `p` | p-value of the joint test | 0.000352967 to 0.000352967 |

## `output/estimates/Table_I3_coefs.dta`

39 rows, 13 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 1 to 1 |
| `spec` | Specification: 1 domain, 2 frequency | 2 to 2 |
| `samp` | Sample: 1 all teachers, 2 completers, 3 leavers | 1 to 3 |
| `tno` | Term number: 0 girl (beta1), 1 to 6 behavior terms (beta2), 7 to 12 girl x behav | 0 to 12 |
| `term` | Term label | text |
| `b` | Coefficient (SD of the outcome) | -2.61437 to 0.35214 |
| `se` | Standard error clustered by teacher | 1.73669e-08 to 0.514661 |
| `p` | Two-sided p-value (t, df = clusters - 1) | 1.26509e-145 to 1 |
| `lo` | Lower limit of the 95% confidence interval | -2.94284 to 0.0777905 |
| `hi` | Upper limit of the 95% confidence interval | -2.38148 to 1.19722 |
| `n` | Number of assessments in the model | 117 to 2025 |
| `ncl` | Number of teachers in the model | 50 to 368 |
| `omit` | Coefficient not estimable: term dropped or standard error zero (1 = yes) | 0 to 0 |

## `output/estimates/Table_I3_fmt.dta`

27 rows, 6 variables.

| Variable | Description | Values |
|---|---|---|
| `d1` | Term | text |
| `d2` | All teachers: coefficient, then standard error below | text |
| `d3` | Completers: coefficient, then standard error below | text |
| `d4` | Leavers: coefficient, then standard error below | text |
| `d5` | Completers - leavers: difference, then standard error below | text |
| `nt` | Table note: number of assessments and teachers | text |

## `output/estimates/Table_I3_joint.dta`

1 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 1 to 1 |
| `spec` | Specification: 1 domain, 2 frequency | 2 to 2 |
| `F` | Wald F: all coefficients equal in completers and leavers | 2.29385 to 2.29385 |
| `df` | Numerator degrees of freedom | 14 to 14 |
| `p` | p-value of the joint test | 0.00505789 to 0.00505789 |

## `output/estimates/Table_I4_coefs.dta`

39 rows, 13 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 2 to 2 |
| `spec` | Specification: 1 domain, 2 frequency | 1 to 1 |
| `samp` | Sample: 1 all teachers, 2 completers, 3 leavers | 1 to 3 |
| `tno` | Term number: 0 girl (beta1), 1 to 6 behavior terms (beta2), 7 to 12 girl x behav | 0 to 12 |
| `term` | Term label | text |
| `b` | Coefficient (SD of the outcome) | -0.829984 to 0.7664 |
| `se` | Standard error clustered by teacher | 0.042879 to 0.381675 |
| `p` | Two-sided p-value (t, df = clusters - 1) | 2.03026e-42 to 0.999306 |
| `lo` | Lower limit of the 95% confidence interval | -1.56212 to 0.0707458 |
| `hi` | Upper limit of the 95% confidence interval | -0.723187 to 1.46205 |
| `n` | Number of assessments in the model | 117 to 2025 |
| `ncl` | Number of teachers in the model | 50 to 368 |
| `omit` | Coefficient not estimable: term dropped or standard error zero (1 = yes) | 0 to 0 |

## `output/estimates/Table_I4_fmt.dta`

27 rows, 6 variables.

| Variable | Description | Values |
|---|---|---|
| `d1` | Term | text |
| `d2` | All teachers: coefficient, then standard error below | text |
| `d3` | Completers: coefficient, then standard error below | text |
| `d4` | Leavers: coefficient, then standard error below | text |
| `d5` | Completers - leavers: difference, then standard error below | text |
| `nt` | Table note: number of assessments and teachers | text |

## `output/estimates/Table_I4_joint.dta`

1 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 2 to 2 |
| `spec` | Specification: 1 domain, 2 frequency | 1 to 1 |
| `F` | Wald F: all coefficients equal in completers and leavers | 2.80846 to 2.80846 |
| `df` | Numerator degrees of freedom | 14 to 14 |
| `p` | p-value of the joint test | 0.000527995 to 0.000527995 |

## `output/estimates/Table_I5_coefs.dta`

39 rows, 13 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 2 to 2 |
| `spec` | Specification: 1 domain, 2 frequency | 2 to 2 |
| `samp` | Sample: 1 all teachers, 2 completers, 3 leavers | 1 to 3 |
| `tno` | Term number: 0 girl (beta1), 1 to 6 behavior terms (beta2), 7 to 12 girl x behav | 0 to 12 |
| `term` | Term label | text |
| `b` | Coefficient (SD of the outcome) | -2.23607 to 0.776597 |
| `se` | Standard error clustered by teacher | 0.0474984 to 0.650628 |
| `p` | Two-sided p-value (t, df = clusters - 1) | 8.97525e-90 to 0.987561 |
| `lo` | Lower limit of the 95% confidence interval | -2.76734 to -0.0176142 |
| `hi` | Upper limit of the 95% confidence interval | -2.07066 to 1.67795 |
| `n` | Number of assessments in the model | 117 to 2025 |
| `ncl` | Number of teachers in the model | 50 to 368 |
| `omit` | Coefficient not estimable: term dropped or standard error zero (1 = yes) | 0 to 0 |

## `output/estimates/Table_I5_fmt.dta`

27 rows, 6 variables.

| Variable | Description | Values |
|---|---|---|
| `d1` | Term | text |
| `d2` | All teachers: coefficient, then standard error below | text |
| `d3` | Completers: coefficient, then standard error below | text |
| `d4` | Leavers: coefficient, then standard error below | text |
| `d5` | Completers - leavers: difference, then standard error below | text |
| `nt` | Table note: number of assessments and teachers | text |

## `output/estimates/Table_I5_joint.dta`

1 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 2 to 2 |
| `spec` | Specification: 1 domain, 2 frequency | 2 to 2 |
| `F` | Wald F: all coefficients equal in completers and leavers | 1.77603 to 1.77603 |
| `df` | Numerator degrees of freedom | 14 to 14 |
| `p` | p-value of the joint test | 0.0404224 to 0.0404224 |

## `output/estimates/Table_I6_coefs.dta`

39 rows, 13 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 3 to 3 |
| `spec` | Specification: 1 domain, 2 frequency | 1 to 1 |
| `samp` | Sample: 1 all teachers, 2 completers, 3 leavers | 1 to 3 |
| `tno` | Term number: 0 girl (beta1), 1 to 6 behavior terms (beta2), 7 to 12 girl x behav | 0 to 12 |
| `term` | Term label | text |
| `b` | Coefficient (SD of the outcome) | -0.641022 to 0.728636 |
| `se` | Standard error clustered by teacher | 0.0708855 to 0.537128 |
| `p` | Two-sided p-value (t, df = clusters - 1) | 0.00195682 to 0.98825 |
| `lo` | Lower limit of the 95% confidence interval | -1.39719 to 0.0821542 |
| `hi` | Upper limit of the 95% confidence interval | -0.0846951 to 1.4644 |
| `n` | Number of assessments in the model | 117 to 2025 |
| `ncl` | Number of teachers in the model | 50 to 368 |
| `omit` | Coefficient not estimable: term dropped or standard error zero (1 = yes) | 0 to 0 |

## `output/estimates/Table_I6_fmt.dta`

27 rows, 6 variables.

| Variable | Description | Values |
|---|---|---|
| `d1` | Term | text |
| `d2` | All teachers: coefficient, then standard error below | text |
| `d3` | Completers: coefficient, then standard error below | text |
| `d4` | Leavers: coefficient, then standard error below | text |
| `d5` | Completers - leavers: difference, then standard error below | text |
| `nt` | Table note: number of assessments and teachers | text |

## `output/estimates/Table_I6_joint.dta`

1 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 3 to 3 |
| `spec` | Specification: 1 domain, 2 frequency | 1 to 1 |
| `F` | Wald F: all coefficients equal in completers and leavers | 3.70375 to 3.70375 |
| `df` | Numerator degrees of freedom | 14 to 14 |
| `p` | p-value of the joint test | 8.04664e-06 to 8.04664e-06 |

## `output/estimates/Table_I7_coefs.dta`

39 rows, 13 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 3 to 3 |
| `spec` | Specification: 1 domain, 2 frequency | 2 to 2 |
| `samp` | Sample: 1 all teachers, 2 completers, 3 leavers | 1 to 3 |
| `tno` | Term number: 0 girl (beta1), 1 to 6 behavior terms (beta2), 7 to 12 girl x behav | 0 to 12 |
| `term` | Term label | text |
| `b` | Coefficient (SD of the outcome) | -0.786206 to 0.733792 |
| `se` | Standard error clustered by teacher | 0.11201 to 0.677298 |
| `p` | Two-sided p-value (t, df = clusters - 1) | 0.000491437 to 0.948843 |
| `lo` | Lower limit of the 95% confidence interval | -1.94403 to 0.0368973 |
| `hi` | Upper limit of the 95% confidence interval | -0.186046 to 1.96937 |
| `n` | Number of assessments in the model | 117 to 2025 |
| `ncl` | Number of teachers in the model | 50 to 368 |
| `omit` | Coefficient not estimable: term dropped or standard error zero (1 = yes) | 0 to 0 |

## `output/estimates/Table_I7_fmt.dta`

27 rows, 6 variables.

| Variable | Description | Values |
|---|---|---|
| `d1` | Term | text |
| `d2` | All teachers: coefficient, then standard error below | text |
| `d3` | Completers: coefficient, then standard error below | text |
| `d4` | Leavers: coefficient, then standard error below | text |
| `d5` | Completers - leavers: difference, then standard error below | text |
| `nt` | Table note: number of assessments and teachers | text |

## `output/estimates/Table_I7_joint.dta`

1 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 3 to 3 |
| `spec` | Specification: 1 domain, 2 frequency | 2 to 2 |
| `F` | Wald F: all coefficients equal in completers and leavers | 2.39033 to 2.39033 |
| `df` | Numerator degrees of freedom | 14 to 14 |
| `p` | p-value of the joint test | 0.0033507 to 0.0033507 |

## `output/estimates/Table_I8_coefs.dta`

39 rows, 13 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 4 to 4 |
| `spec` | Specification: 1 domain, 2 frequency | 1 to 1 |
| `samp` | Sample: 1 all teachers, 2 completers, 3 leavers | 1 to 3 |
| `tno` | Term number: 0 girl (beta1), 1 to 6 behavior terms (beta2), 7 to 12 girl x behav | 0 to 12 |
| `term` | Term label | text |
| `b` | Coefficient (SD of the outcome) | -0.688724 to 1.10574 |
| `se` | Standard error clustered by teacher | 0.0685341 to 0.557126 |
| `p` | Two-sided p-value (t, df = clusters - 1) | 0.00266523 to 0.977145 |
| `lo` | Lower limit of the 95% confidence interval | -1.70284 to 0.403672 |
| `hi` | Upper limit of the 95% confidence interval | -0.0649991 to 1.8078 |
| `n` | Number of assessments in the model | 116 to 2024 |
| `ncl` | Number of teachers in the model | 50 to 368 |
| `omit` | Coefficient not estimable: term dropped or standard error zero (1 = yes) | 0 to 0 |

## `output/estimates/Table_I8_fmt.dta`

27 rows, 6 variables.

| Variable | Description | Values |
|---|---|---|
| `d1` | Term | text |
| `d2` | All teachers: coefficient, then standard error below | text |
| `d3` | Completers: coefficient, then standard error below | text |
| `d4` | Leavers: coefficient, then standard error below | text |
| `d5` | Completers - leavers: difference, then standard error below | text |
| `nt` | Table note: number of assessments and teachers | text |

## `output/estimates/Table_I8_joint.dta`

1 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 4 to 4 |
| `spec` | Specification: 1 domain, 2 frequency | 1 to 1 |
| `F` | Wald F: all coefficients equal in completers and leavers | 3.29929 to 3.29929 |
| `df` | Numerator degrees of freedom | 14 to 14 |
| `p` | p-value of the joint test | 5.47987e-05 to 5.47987e-05 |

## `output/estimates/Table_I9_coefs.dta`

39 rows, 13 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 4 to 4 |
| `spec` | Specification: 1 domain, 2 frequency | 2 to 2 |
| `samp` | Sample: 1 all teachers, 2 completers, 3 leavers | 1 to 3 |
| `tno` | Term number: 0 girl (beta1), 1 to 6 behavior terms (beta2), 7 to 12 girl x behav | 0 to 12 |
| `term` | Term label | text |
| `b` | Coefficient (SD of the outcome) | -0.638499 to 0.597104 |
| `se` | Standard error clustered by teacher | 0.104144 to 0.698411 |
| `p` | Two-sided p-value (t, df = clusters - 1) | 6.62609e-05 to 0.902549 |
| `lo` | Lower limit of the 95% confidence interval | -2.00001 to 0.106872 |
| `hi` | Upper limit of the 95% confidence interval | -0.244297 to 1.98472 |
| `n` | Number of assessments in the model | 116 to 2024 |
| `ncl` | Number of teachers in the model | 50 to 368 |
| `omit` | Coefficient not estimable: term dropped or standard error zero (1 = yes) | 0 to 0 |

## `output/estimates/Table_I9_fmt.dta`

27 rows, 6 variables.

| Variable | Description | Values |
|---|---|---|
| `d1` | Term | text |
| `d2` | All teachers: coefficient, then standard error below | text |
| `d3` | Completers: coefficient, then standard error below | text |
| `d4` | Leavers: coefficient, then standard error below | text |
| `d5` | Completers - leavers: difference, then standard error below | text |
| `nt` | Table note: number of assessments and teachers | text |

## `output/estimates/Table_I9_joint.dta`

1 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 4 to 4 |
| `spec` | Specification: 1 domain, 2 frequency | 2 to 2 |
| `F` | Wald F: all coefficients equal in completers and leavers | 1.6208 to 1.6208 |
| `df` | Numerator degrees of freedom | 14 to 14 |
| `p` | p-value of the joint test | 0.0712444 to 0.0712444 |

## `output/estimates/Table_J1_coefs.dta`

16 rows, 8 variables.

| Variable | Description | Values |
|---|---|---|
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 1 to 4 |
| `tno` | Term: 1 girl (pi1), 2 late, 3 late x girl, 4 gender gap in vignettes 4 to 6 (pi1 | 1 to 4 |
| `term` | Term label | text |
| `b` | Coefficient (SD of the outcome) | -0.170746 to 0.102665 |
| `se` | Standard error clustered by teacher | 0.0558835 to 0.092156 |
| `p` | Two-sided p-value (t, df = clusters - 1) | 0.00761141 to 0.985344 |
| `n` | Number of assessments in the model | 2024 to 2025 |
| `ncl` | Number of teachers in the model | 368 to 368 |

## `output/estimates/Table_J1_fmt.dta`

10 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `d1` | Term | text |
| `d2` | Behavior grade: coefficient, then standard error below | text |
| `d3` | Behavior score: coefficient, then standard error below | text |
| `d4` | Essay grade: coefficient, then standard error below | text |
| `d5` | Essay score: coefficient, then standard error below | text |

## `output/estimates/Table_J2_coefs.dta`

56 rows, 9 variables.

| Variable | Description | Values |
|---|---|---|
| `samp` | Sample: 1 all teachers | 1 to 1 |
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 1 to 4 |
| `tno` | Term: 1 late, 2 late x girl, 3 to 8 late x behavior, 9 to 14 late x girl x behav | 1 to 14 |
| `term` | Term label | text |
| `b` | Coefficient (SD of the outcome) | -0.312079 to 0.30567 |
| `se` | Standard error clustered by teacher | 0.0572696 to 0.206769 |
| `p` | Two-sided p-value (t, df = clusters - 1) | 0.0162775 to 0.99302 |
| `n` | Number of assessments in the model | 2024 to 2025 |
| `ncl` | Number of teachers in the model | 368 to 368 |

## `output/estimates/Table_J2_fmt.dta`

32 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `d1` | Term | text |
| `d2` | Behavior grade: coefficient, then standard error below | text |
| `d3` | Behavior score: coefficient, then standard error below | text |
| `d4` | Essay grade: coefficient, then standard error below | text |
| `d5` | Essay score: coefficient, then standard error below | text |

## `output/estimates/Table_J2_joint.dta`

12 rows, 6 variables.

| Variable | Description | Values |
|---|---|---|
| `samp` | Sample: 1 all teachers | 1 to 1 |
| `out` | Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score | 1 to 4 |
| `test` | Joint Wald test of the terms with late | text |
| `stat` | Wald F statistic | 0.472649 to 3.60471 |
| `df` | Numerator degrees of freedom | 6 to 14 |
| `p` | p-value of the joint test | 0.000190108 to 0.828601 |

## `output/estimates/Table_K1_coefs.dta`

52 rows, 8 variables.

| Variable | Description | Values |
|---|---|---|
| `mod` | Model: 1 Behavior grade no FE, 2 Behavior grade essay FE, 3 Behavior score no FE | 1 to 4 |
| `tno` | Term: 1 girl, 2 to 7 behavior terms, 8 to 13 girl x behavior terms | 1 to 13 |
| `term` | Term label | text |
| `b` | Coefficient (SD of the outcome) | -0.865767 to 0.150774 |
| `se` | Standard error clustered by teacher | 0.042879 to 0.0736979 |
| `p` | Two-sided p-value (t, df = clusters - 1) | 1.6627e-49 to 0.978703 |
| `n` | Number of assessments in the model | 2025 to 2025 |
| `ncl` | Number of teachers in the model | 368 to 368 |

## `output/estimates/Table_K1_fe.dta`

4 rows, 8 variables.

| Variable | Description | Values |
|---|---|---|
| `mod` | Model: 1 Behavior grade no FE, 2 Behavior grade essay FE, 3 Behavior score no FE | 1 to 4 |
| `r2` | R-squared | 0.561018 to 0.633362 |
| `fF` | F test of the seven essay dummies | 1.62215 to 2.84477 (2 missing) |
| `fdf1` | Numerator degrees of freedom of the F test | 7 to 7 (2 missing) |
| `fdf2` | Denominator degrees of freedom of the F test | 367 to 367 (2 missing) |
| `fp` | p-value of the joint test of the essay dummies | 0.00669725 to 0.127723 (2 missing) |
| `n` | Number of observations (teachers in the category, or assessments in the model) | 2025 to 2025 |
| `ncl` | Number of teachers (clusters) in the model | 368 to 368 |

## `output/estimates/Table_K1_fmt.dta`

32 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `d1` | Term | text |
| `d2` | Behavior grade, no essay FE: coefficient, then standard error below | text |
| `d3` | Behavior grade, essay FE: coefficient, then standard error below | text |
| `d4` | Behavior score, no essay FE: coefficient, then standard error below | text |
| `d5` | Behavior score, essay FE: coefficient, then standard error below | text |

## `output/estimates/Table_K2_coefs.dta`

52 rows, 8 variables.

| Variable | Description | Values |
|---|---|---|
| `mod` | Model: 1 Behavior grade no FE, 2 Behavior grade essay FE, 3 Behavior score no FE | 1 to 4 |
| `tno` | Term: 1 girl, 2 to 7 behavior terms, 8 to 13 girl x behavior terms | 1 to 13 |
| `term` | Term label | text |
| `b` | Coefficient (SD of the outcome) | -2.49537 to 0.220035 |
| `se` | Standard error clustered by teacher | 0.0382289 to 0.104164 |
| `p` | Two-sided p-value (t, df = clusters - 1) | 1.26509e-145 to 0.987561 |
| `n` | Number of assessments in the model | 2025 to 2025 |
| `ncl` | Number of teachers in the model | 368 to 368 |

## `output/estimates/Table_K2_fe.dta`

4 rows, 8 variables.

| Variable | Description | Values |
|---|---|---|
| `mod` | Model: 1 Behavior grade no FE, 2 Behavior grade essay FE, 3 Behavior score no FE | 1 to 4 |
| `r2` | R-squared | 0.520916 to 0.60763 |
| `fF` | F test of the seven essay dummies | 2.63117 to 3.26594 (2 missing) |
| `fdf1` | Numerator degrees of freedom of the F test | 7 to 7 (2 missing) |
| `fdf2` | Denominator degrees of freedom of the F test | 367 to 367 (2 missing) |
| `fp` | p-value of the joint test of the essay dummies | 0.00222996 to 0.0115592 (2 missing) |
| `n` | Number of observations (teachers in the category, or assessments in the model) | 2025 to 2025 |
| `ncl` | Number of teachers (clusters) in the model | 368 to 368 |

## `output/estimates/Table_K2_fmt.dta`

32 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `d1` | Term | text |
| `d2` | Behavior grade, no essay FE: coefficient, then standard error below | text |
| `d3` | Behavior grade, essay FE: coefficient, then standard error below | text |
| `d4` | Behavior score, no essay FE: coefficient, then standard error below | text |
| `d5` | Behavior score, essay FE: coefficient, then standard error below | text |

## `output/estimates/Table_K3_coefs.dta`

52 rows, 8 variables.

| Variable | Description | Values |
|---|---|---|
| `mod` | Model: 1 Essay grade no FE, 2 Essay grade essay FE, 3 Essay score no FE, 4 Essay | 1 to 4 |
| `tno` | Term: 1 girl, 2 to 7 behavior terms, 8 to 13 girl x behavior terms | 1 to 13 |
| `term` | Term label | text |
| `b` | Coefficient (SD of the outcome) | -0.231794 to 0.261473 |
| `se` | Standard error clustered by teacher | 0.0494572 to 0.105547 |
| `p` | Two-sided p-value (t, df = clusters - 1) | 0.000860158 to 0.98825 |
| `n` | Number of assessments in the model | 2024 to 2025 |
| `ncl` | Number of teachers in the model | 368 to 368 |

## `output/estimates/Table_K3_fe.dta`

4 rows, 8 variables.

| Variable | Description | Values |
|---|---|---|
| `mod` | Model: 1 Essay grade no FE, 2 Essay grade essay FE, 3 Essay score no FE, 4 Essay | 1 to 4 |
| `r2` | R-squared | 0.0163192 to 0.451848 |
| `fF` | F test of the seven essay dummies | 189.865 to 254.906 (2 missing) |
| `fdf1` | Numerator degrees of freedom of the F test | 7 to 7 (2 missing) |
| `fdf2` | Denominator degrees of freedom of the F test | 367 to 367 (2 missing) |
| `fp` | p-value of the joint test of the essay dummies | 1.02314e-136 to 7.91868e-118 (2 missing) |
| `n` | Number of observations (teachers in the category, or assessments in the model) | 2024 to 2025 |
| `ncl` | Number of teachers (clusters) in the model | 368 to 368 |

## `output/estimates/Table_K3_fmt.dta`

32 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `d1` | Term | text |
| `d2` | Essay grade, no essay FE: coefficient, then standard error below | text |
| `d3` | Essay grade, essay FE: coefficient, then standard error below | text |
| `d4` | Essay score, no essay FE: coefficient, then standard error below | text |
| `d5` | Essay score, essay FE: coefficient, then standard error below | text |

## `output/estimates/Table_K4_coefs.dta`

52 rows, 8 variables.

| Variable | Description | Values |
|---|---|---|
| `mod` | Model: 1 Essay grade no FE, 2 Essay grade essay FE, 3 Essay score no FE, 4 Essay | 1 to 4 |
| `tno` | Term: 1 girl, 2 to 7 behavior terms, 8 to 13 girl x behavior terms | 1 to 13 |
| `term` | Term label | text |
| `b` | Coefficient (SD of the outcome) | -0.437202 to 0.431689 |
| `se` | Standard error clustered by teacher | 0.0784061 to 0.17544 |
| `p` | Two-sided p-value (t, df = clusters - 1) | 5.83422e-05 to 0.933907 |
| `n` | Number of assessments in the model | 2024 to 2025 |
| `ncl` | Number of teachers in the model | 368 to 368 |

## `output/estimates/Table_K4_fe.dta`

4 rows, 8 variables.

| Variable | Description | Values |
|---|---|---|
| `mod` | Model: 1 Essay grade no FE, 2 Essay grade essay FE, 3 Essay score no FE, 4 Essay | 1 to 4 |
| `r2` | R-squared | 0.0147266 to 0.450578 |
| `fF` | F test of the seven essay dummies | 190.902 to 259.633 (2 missing) |
| `fdf1` | Numerator degrees of freedom of the F test | 7 to 7 (2 missing) |
| `fdf2` | Denominator degrees of freedom of the F test | 367 to 367 (2 missing) |
| `fp` | p-value of the joint test of the essay dummies | 6.26536e-138 to 3.62796e-118 (2 missing) |
| `n` | Number of observations (teachers in the category, or assessments in the model) | 2024 to 2025 |
| `ncl` | Number of teachers (clusters) in the model | 368 to 368 |

## `output/estimates/Table_K4_fmt.dta`

32 rows, 5 variables.

| Variable | Description | Values |
|---|---|---|
| `d1` | Term | text |
| `d2` | Essay grade, no essay FE: coefficient, then standard error below | text |
| `d3` | Essay grade, essay FE: coefficient, then standard error below | text |
| `d4` | Essay score, no essay FE: coefficient, then standard error below | text |
| `d5` | Essay score, essay FE: coefficient, then standard error below | text |

## `output/estimates/Table_L1_estimates.dta`

2 rows, 15 variables.

| Variable | Description | Values |
|---|---|---|
| `m` | Model: 1 Hungarian literacy, 2 mathematics | 1 to 2 |
| `b` | Coefficient of girl (grade points) | -0.0780241 to 0.00269018 |
| `se` | Standard error of girl | 0.0300231 to 0.0301382 |
| `p` | p-value of girl | 0.0100812 to 0.928955 |
| `broma` | Coefficient of Roma name | -0.0360455 to 0.0602098 |
| `seroma` | Standard error of Roma name | 0.0297862 to 0.0407989 |
| `proma` | p-value of Roma name | 0.141644 to 0.227529 |
| `bc` | Constant | 2.67517 to 3.13523 |
| `sec` | Standard error of the constant | 0.0401973 to 0.0614482 |
| `pc` | p-value of the constant | 2.8465e-147 to 1.30333e-113 |
| `bz` | Coefficient of girl, outcome in SD | -0.0773704 to 0.00266765 |
| `sez` | Standard error of girl, outcome in SD | 0.0297716 to 0.0298856 |
| `N` | Number of assessments in the model | 1158 to 1320 |
| `teach` | Number of teachers in the model | 193 to 220 |
| `r2` | R-squared | 0.391056 to 0.619611 |
