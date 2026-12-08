# Girls need not be angels: the behavior penalty and the gender gaps in teachers’ academic assessments, a factorial survey experiment

Replication materials for the factorial survey experiment reported in *Girls need not be angels: the behavior penalty and the gender gaps in teachers’ academic assessments, a factorial survey experiment*.

In this preregistered experiment, 368 in-service Hungarian primary school teachers from 289 schools assessed up to six fictitious fourth-grade students. Four features of the students were randomized: the first name (which signals gender), the ability level, the behavior description, and the essay. The repository has four parts: the **Online Appendix**, which documents the complete survey instrument; the de-identified **data**; the Stata **code**; and the **output** (tables, figures, logs). The code reproduces the tables and figures of the main text and of the Online Appendix, and the repository also contains the preregistration plan.

## Online Appendix

File: [`appendix/Online_Appendix.docx`](appendix/Online_Appendix.docx) (version of November 30, 2026)

> [!IMPORTANT]
> **The appendix documents every screen of the survey (Appendix B) and provides the complete survey instrument needed to reproduce the experiment.** Teachers completed the survey in Hungarian. Everything they saw or answered is shown in the original Hungarian and in English translation:
>
> - **Appendix B: all survey screens.** Screens 1 to 12, shown exactly as teachers saw them (screenshot of the Hungarian original, followed by the English translation), with the response format of each screen and the elements that varied across students. Table B1 gives the sequence of screens and Figure B1 the flow of the experiment.
> - **Appendix C: the behavior items.** The six sentences that describe each misbehavior as committed (Table C1) and as not committed (Table C2), in Hungarian and English, and a sample behavior description as displayed to teachers (Figure C1).
> - **Appendix D: the essays.** All eight handwritten essays (topic A and topic B, four essays each). For each essay: the scan, a Hungarian transcript with annotated spelling, grammar, style, and punctuation errors, an English translation that reproduces the writer's errors where English allows, and the essay's quality level, writer, number of assessments, average grade and score, and length (Table D1).
> - **Appendix E: the teacher questionnaire.** All 19 screens that teachers completed after the last student, in Hungarian and English (Table E1): teacher background, how much each misbehavior bothers the teacher and counts toward the behavior grade, and questions about the boys and girls in the teacher's own class, followed by the consent screen for the prize draw.

### What each appendix contains

| Appendix | Title | Exhibits | Content | Reproduced by (in `code/`) |
|---|---|---|---|---|
| A | Participating schools and teachers | Tables A1 to A5, Figures A1 and A2 | Sample schools against all schools (KIFIR 2024, NABC 2022); randomization balance checks for the domain and frequency of misbehaviors and for the assigned essay; respondent teachers' gender and age against official statistics | `Table_A1.do` to `Table_A5.do`, `Figure_A1.do`, `Figure_A2.do` |
| B | The flow of the experiment | Figure B1, Table B1, Screens 1 to 12 | **Every survey screen**, in Hungarian and English, with response formats | none (documents the instrument) |
| C | Items in behavior vignettes | Tables C1 and C2, Figure C1 | **The behavior items**: six domains, committed and not committed, in Hungarian and English | none (documents the instrument) |
| D | The essay vignettes | Table D1, Essays A1 to A4 and B1 to B4 | **The eight essays**: scans, Hungarian transcripts with annotated errors, English translations | none (documents the instrument) |
| E | The teacher questionnaire | Table E1, Screens 1 to 19 | **The teacher questionnaire**, in Hungarian and English | none (documents the instrument) |
| F | Power | Table F1 | Minimum detectable effects at 80 percent power | `Table_F1.do` |
| G | Gender gap in the essay evaluation and teacher characteristics | Table G1, Figures G1 and G2 | Moderation of the essay gender gap by teacher characteristics and perceptions | `Table_G1.do`, `Figure_G1.do` |
| H | Preregistration | Table H1 | F-tests of gender and its interactions with behavior, with Holm correction over eight tests | `Table_H1.do` |
| I | Attrition | Tables I1 to I9 | Teachers who stopped early against teachers who rated all six students; models behind Figures 2 and 3 by completion status | `Table_I1.do` to `Table_I9.do` |
| J | Learning effects | Tables J1 and J2 | Gender gap in the first and second half of the sequence of students | `Table_J1.do`, `Table_J2.do` |
| K | Essay fixed effects | Tables K1 to K5, Figures K1 and K2 | Figures 2 and 3 re-estimated with essay fixed effects; gender gap with the essay of the preceding student | `Table_K1.do` to `Table_K5.do`, `Figure_K1.do`, `Figure_K2.do` |
| L | The Hungarian grading experiment with in-service teachers | Table L1 | Gender gap in grades in an earlier Hungarian experiment, separately for literacy and mathematics | `Table_L1.do` |

Appendices B to E document the instrument and contain no estimates. Every table and figure note in the other appendices cites the do-file that produces it, and each of those do-files is in `code/`.

**Verification.** `00_master.do` was run from a clean state (no earlier output) in Stata 19. Every coefficient, standard error, test statistic, and sample size of the tables of the appendix that the code computes (Tables A1 to A5, F1, G1, H1, I1 to I9, J1, J2, K1 to K5, and L1) agrees with the printed table. For Tables A1 and A2, the table files hold the mean differences, standard errors, numbers of observations, and effect sizes; the means of the two groups are printed to the Stata log when the do-file is run. The data for Tables A1 and A2 are available on request for privacy reasons. The "sample mean" row of each printed table is the non-sample mean plus the mean difference. The regenerated Figures A1, A2, G1, G2, K1, and K2 show the same estimates as the printed figures. One cell is not stable across runs: in Table I3 (frequency specification), the coefficient of `girl` for the leavers is numerically degenerate (an estimate of about 1e-15 with a standard error of about 1e-8). Stata keeps it in some runs, which prints as 0.00 (0.00), and drops it in others, which prints as "omitted"; the corresponding cell of the column "Completers − leavers" changes with it.

## Repository structure

```
appendix/                 Online Appendix (Word document)
data/                     Distributed data (see Data below)
code/                     One do-file per table or figure, and 00_master.do (see Code below)
output/
  figures/                Figure_*.png and .svg
  tables/                 Table_*.docx, .xlsx, .xls, .doc, .txt, .csv
  estimates/              Intermediate estimates and plot data written and read by the do-files
documents/                Preregistration plan (see Documents below)
CODEBOOK.md               Variables of every .dta file in data/ and output/estimates/
```

## Data

### `data/experiment_clean_labeled_3v.dta`: the factorial survey experiment

One row per assessment: one teacher assessing one of the (up to six) fictitious students shown to them. 2,025 rows, 53 variables. 368 in-service teachers from 289 primary schools took part between 16 April and 13 November 2025. 318 teachers assessed all six students; the other 50 stopped after one to five. Each fictitious student's profile randomly combines a first name (signaling gender), an ability level, one of eight pre-written essays, and a description of which of six kinds of classroom misbehavior the student does or does not commit. Teachers grade the essay (1 to 5) and score it (0 to 100), and give the student a behavior grade (2 to 5) and a behavior score (0 to 100).

| Variable | Description |
|---|---|
| `token` | Teacher ID (pseudonymized survey token); standard errors are clustered on it |
| `school_id` | School ID, anonymized (1 to 289) |
| `survey_date` | Date the questionnaire was started (Stata daily date) |
| `student` | Position of the fictitious student in the sequence of six (1 to 6) |
| `nev` | First name of the fictitious student (12 names: girls: Anna, Emma, Jázmin, Luca, Nóra, Zsófia; boys: Bence, Dávid, Levente, Marcell, Máté, Ádám) |
| `girl` | Fictitious student has a girl's name: 0 = boy, 1 = girl |
| `ability` | Ability level named in the introductory sentence: 0 = weak, 1 = medium, 2 = good |
| `essay` | Essay assigned (1 to 8): A1 to A4 (topic A, summer at the grandma's house) and B1 to B4 (topic B, summer vacation at Lake Balaton); A1/B1 = good, A2, A3/B2, B3 = medium, A4/B4 = weak |
| `essay_topic` | Topic of the essay: 1 = topic A, 2 = topic B |
| `essay_quality` | Quality of the essay: 0 = weak, 1 = medium, 2 = good |
| `writer_boy` | The essay was written by the boy: 0 = written by the girl, 1 = written by the boy |
| `ord` | Order of the behavior description: 1 = committed misbehaviors (negative statements) first, 2 = not committed (positive statements) first |
| `talking` | Talking out of turn: 0 = not described, 1 = described |
| `shouting` | Shouting out: 0 = not described, 1 = described |
| `walking` | Walking around: 0 = not described, 1 = described |
| `untidiness` | Untidiness: 0 = not described, 1 = described |
| `tardines` | Arriving late: 0 = not described, 1 = described |
| `teasing` | Verbal aggression: 0 = not described, 1 = described |
| `nb` | Number of misbehaviors described (0 to 6) |
| `wg` | Essay grade: 1 = unsatisfactory, 2 = satisfactory, 3 = average, 4 = good, 5 = excellent |
| `wg_score` | Essay score (0 to 100); missing for one assessment |
| `bg` | Behavior grade: 2 = bad, 3 = variable, 4 = good, 5 = exemplary |
| `bg_score` | Behavior score (0 to 100) |
| `t_female` | Teacher is female: 0 = male, 1 = female |
| `t_age` | Teacher age in years |
| `t_agegroup` | Teacher age group: 1 = 29 or younger, 2 = 30 to 39, 3 = 40 to 49, 4 = 50 to 59, 5 = 60 or older |
| `t_exp` | Years of teaching experience |
| `t_edu` | Teacher's highest level of education: 1 = college degree, bachelor's degree (BA, BSc), 2 = university degree (old, undivided program), master's degree (MA, MSc), 3 = PhD, 9 = don't know / no answer |
| `y_okos_lany`, `y_okos_fiu` | Number of girls / boys among the 3 smartest students of the teacher's own class (0 to 3) |
| `y_jo_lany`, `y_jo_fiu` | Number of girls / boys among the 3 best-behaved students of the teacher's own class (0 to 3) |
| `T14` | Class size: number of students in the teacher's own class |
| `T15_1`, `T15_2` | Number of boys / girls in the teacher's own class |
| `n_talking`, `n_shouting`, `n_walking`, `n_untidiness`, `n_tardines`, `n_teasing` | Own class: number of students who show each misbehavior |
| `n_boy_talking`, `n_boy_shouting`, `n_boy_walking`, `n_boy_untidiness`, `n_boy_tardines`, `n_boy_teasing` | Own class: number of boys who show each misbehavior |
| `n_girl_talking`, `n_girl_shouting`, `n_girl_walking`, `n_girl_untidiness`, `n_girl_tardines`, `n_girl_teasing` | Own class: number of girls who show each misbehavior |

The teacher variables (`t_*`, `y_*`, `T14`, `T15_*`, `n_*`) come from the teacher questionnaire that followed the sixth student. They are available for 310 teachers (1,860 assessments) and missing for the other 58 teachers. Some of their variable labels in the data still read "(in-service teachers only)"; all teachers in this dataset are in-service teachers.

Every do-file that uses these data starts with a check that `girl` agrees with the first name (`decode nev`, `assert`).

### `data/Appendix_L_experiment_clean_1v.dta`: the grading experiment of Appendix L

A separate Hungarian grading experiment with in-service teachers, used in Appendix L. Teachers graded real student tests in Hungarian literacy and mathematics; the fictive name shown on each test randomly signaled the student's gender and Roma or non-Roma ethnicity. One row per graded test: 2,478 rows, 8 variables, 413 teachers who each graded six tests.

| Variable | Description |
|---|---|
| `teacher_id` | Teacher ID; standard errors are clustered on it |
| `school_id` | School ID (anonymized, random order; 1 to 266) |
| `test_id` | Original student test: 1 to 6 Hungarian literacy, 7 to 12 mathematics |
| `test_score` | Original test score (points of the real student test) |
| `subject` | Subject of the test: 0 = Hungarian literacy, 1 = mathematics |
| `girl` | Gender of the fictive name: 0 = boy name, 1 = girl name |
| `roma` | Ethnicity of the fictive name: 0 = non-Roma name, 1 = Roma-sounding name |
| `grade` | Grade assigned by the teacher (1 to 5) |

### `data/Table_A1.dta` and `data/Table_A2.dta`: school-level data for Tables A1 and A2

**Not distributed: the data are available on request for privacy reasons.**

Tables A1 and A2 compare the schools that took part in the survey with all other schools. Each uses its own data set, separate from the experiment data. The two files contain only the variables listed below, with English variable names and labels as in the appendix tables. They are not part of this repository, because participating schools could be recognized from their characteristics. To run `Table_A1.do` or `Table_A2.do`, place the files received on request in `data/`.

#### `data/Table_A1.dta`: KIFIR data (2024)

*Available on request for privacy reasons.*

One row per school (3,744 schools; 286 of the 289 sample schools could be matched). Each column of Table A1 is a regression of one characteristic on `sample`.

| Variable | Description | Non-missing |
|---|---|---|
| `sample` | Sample school (1 = took part in the survey, 0 = other school) | 3,744 |
| `study_places` | N of study places | 3,506 |
| `classrooms` | N of classrooms | 3,744 |
| `sports_hall` | School has sports hall | 3,744 |
| `library` | School has library | 3,744 |
| `science_lab` | School has science lab | 3,744 |
| `region_budapest` | Region: Budapest | 3,744 |
| `region_del_alfold` | Region: Dél-Alföld | 3,744 |
| `region_del_dunantul` | Region: Dél-Dunántúl | 3,744 |
| `region_kozep_dunantul` | Region: Közép-Dunántúl | 3,744 |
| `region_nyugat_dunantul` | Region: Nyugat-Dunántúl | 3,744 |
| `region_pest` | Region: Pest | 3,744 |
| `region_eszak_alfold` | Region: Észak-Alföld | 3,744 |
| `region_eszak_magyarorszag` | Region: Észak-Magyarország | 3,744 |
| `fin_state` | State-financed | 3,744 |
| `fin_church` | Church-financed | 3,744 |
| `fin_private` | Private | 3,744 |

The variables `region_*` are the eight region dummies and `fin_*` the three financing types, in the order of the columns of Table A1. All 0/1 variables carry value labels (0 = No, 1 = Yes; `sample`: 0 = Other school, 1 = Sample school).

#### `data/Table_A2.dta`: NABC data (2022)

*Available on request for privacy reasons.*

One row per school site (2,576 rows, called schools in Table A2; 217 are sample schools). The original institution code was replaced by a randomly re-assigned sequential `school_id` (2,209 institutions), which can only be used to cluster standard errors. Each column of Table A2 is a regression of one characteristic on `sample`, with standard errors clustered by `school_id`.

| Variable | Description | Non-missing |
|---|---|---|
| `school_id` | School (institution) ID, randomly re-assigned; used to cluster standard errors | 2,576 |
| `sample` | Sample school (1 = took part in the survey, 0 = other school) | 2,576 |
| `very_rich` | Very rich students (%) | 2,482 |
| `very_poor` | Very poor students (%) | 2,484 |
| `roma` | Roma students % | 2,474 |
| `test_score` | Test score, 8th grade (std. math & reading avg.) | 2,457 |
| `settle_village` | Village (%) | 2,576 |
| `settle_town` | Town (%) | 2,576 |
| `settle_county_seat` | County seat (%) | 2,576 |
| `settle_budapest` | Budapest (capital city) (%) | 2,576 |

The variables `settle_*` are the four settlement-type dummies, in the order of the columns of Table A2. All 0/1 variables carry value labels (0 = No, 1 = Yes; `sample`: 0 = Other school, 1 = Sample school). The number of non-missing values differs across variables, as in the last row of Table A2.

### Other data files

The `.dta` files in `output/estimates/` hold coefficients, standard errors, confidence intervals, p-values, multiple-testing adjustments, and plot data. The do-files write them and read them back. [`CODEBOOK.md`](CODEBOOK.md) lists every variable of every `.dta` file in the package, with its description and range.

## Code

Every do-file is named after the table or figure it reproduces. Each one runs on its own from a fresh Stata session, reads only the files in `data/` (and its own estimates in `output/estimates/`), writes its table or figure to `output/`, and writes its log to `logs/`.

### Software and user-written packages

- **Stata 19.** Every do-file declares `version 19`, so older versions stop at that line.
- **`outreg2`** (SSC), used for Tables A1 to A5, G1 and K5. The same package also installs `shellout`, which the do-files use to open finished tables and figures. Install it once:

```stata
ssc install outreg2, replace
```

No other user-written commands are needed. All other commands, including `putdocx` and `putexcel`, are part of Stata. To check the installation, type `which outreg2` and `which shellout` in Stata; both should return a file path.

### Setting the path

All file paths in the do-files are built from one global macro, `ROOT`. `ROOT` is the folder that contains `code`, `data`, `output` and `logs` (the folder this README is in). The do-files ship with the author's path, so you have to change it once.

1. Download or clone the repository, for example to `C:/Users/yourname/Documents/SocSci_behavior-penalty`.
2. Open `code/00_master.do` and replace the path in the line `if "$ROOT" == "" global ROOT "..."` with the location of the folder on your computer:

```stata
if "$ROOT" == "" global ROOT "C:/Users/yourname/Documents/SocSci_behavior-penalty"     // Windows
if "$ROOT" == "" global ROOT "/Users/yourname/Documents/SocSci_behavior-penalty"       // macOS or Linux
```

Use forward slashes, also on Windows, and do not end the path with a slash. `ROOT` must be an absolute path. Several do-files change the working directory to `output/estimates`, so a relative path such as `"."` would point to the wrong folder.

Every do-file, `00_master.do` included, sets `ROOT` only when it is still empty. Instead of editing the file, you can therefore define `ROOT` in your Stata session before running `00_master.do` or any single do-file:

```stata
global ROOT "C:/Users/yourname/Documents/SocSci_behavior-penalty"
do "$ROOT/code/Figure_2.do"
```

To run a single do-file without defining `ROOT` first, replace the path in the `if "$ROOT" == ""` line at the top of that do-file. The folders `logs`, `output/figures`, `output/tables` and `output/estimates` are created automatically if they are missing.

### How to run

After setting `ROOT`, run everything with:

```stata
do "C:/Users/yourname/Documents/SocSci_behavior-penalty/code/00_master.do"
```

`00_master.do` runs the do-files in the order of the manuscript and the online appendix. `shellout` opens each finished table or figure in its default program; this is expected.

### Running the code directly from GitHub

Stata can download the package from GitHub and run it without git or a browser. The commands below download the repository as a ZIP file, unpack it, set `ROOT`, and run all do-files:

```stata
cd "C:/Users/yourname/Documents"                     // any folder where the package should go
copy "https://github.com/kellertamaas/SocSci_behavior-penalty/archive/refs/heads/main.zip" "SocSci_behavior-penalty.zip", replace
unzipfile "SocSci_behavior-penalty.zip", replace     // creates the folder SocSci_behavior-penalty-main
global ROOT "C:/Users/yourname/Documents/SocSci_behavior-penalty-main"
do "$ROOT/code/00_master.do"
```

The same `global ROOT` line also lets you run single do-files, for example `do "$ROOT/code/Figure_2.do"`.

To look at the data without downloading the package, load a dataset straight from GitHub:

```stata
use "https://raw.githubusercontent.com/kellertamaas/SocSci_behavior-penalty/main/data/experiment_clean_labeled_3v.dta", clear
use "https://raw.githubusercontent.com/kellertamaas/SocSci_behavior-penalty/main/data/Appendix_L_experiment_clean_1v.dta", clear
```

The do-files themselves need a local copy, because they write tables, figures, estimates and logs into the package folders. These direct links work only while the repository is public. For a private repository, clone it with an account that has access (`git clone https://github.com/kellertamaas/SocSci_behavior-penalty.git`) and set `ROOT` to the cloned folder.

### Main text

| Do-file | Output | Reproduces |
|---|---|---|
| [`Table_1.do`](code/Table_1.do) | `Table_1.xlsx` | Table 1. Descriptive statistics of the outcome variables |
| [`Table_2.do`](code/Table_2.do) | `Table_2.xlsx` | Table 2. Gender differences in behavior and essay outcomes, regression coefficients |
| [`Figure_1.do`](code/Figure_1.do) | `Figure_1.png/.svg` | Figure 1. Teachers' perceptions of student misbehavior: percentages of misbehaving boys and girls |
| [`Figure_2.do`](code/Figure_2.do) | `Figure_2.png/.svg` | Figure 2. Gender gap among well-behaved students and behavior penalties by gender in behavior assessment |
| [`Figure_3.do`](code/Figure_3.do) | `Figure_3.png/.svg` | Figure 3. Gender gap among well-behaved students and behavior penalties by gender in essay assessment |
| [`Figure_4.do`](code/Figure_4.do) | `Figure_4.png/.svg` | Figure 4. Double standards in essay grades: gender stereotypes and the behavior penalty |
| [`Figure_5.do`](code/Figure_5.do) | `Figure_5.png/.svg` | Figure 5. Behavior-based gender gap in essay grades under hypothetical shares of misbehaving students |

### Appendix A. Teacher sample and balance of the randomization

| Do-file | Output | Reproduces |
|---|---|---|
| [`Table_A1.do`](code/Table_A1.do) | `Table_A1.xls`, `Table_A1.txt` | Table A1. Differences between non-sample and sample schools, KIFIR data (2024) |
| [`Table_A2.do`](code/Table_A2.do) | `Table_A2.xls` | Table A2. Characteristics of sample schools relative to all Hungarian primary schools, NABC data (2022) |
| [`Figure_A1.do`](code/Figure_A1.do) | `Figure_A1.png/.svg` | Figure A1. Respondent teachers' gender distribution, alongside official statistics on primary school teachers |
| [`Figure_A2.do`](code/Figure_A2.do) | `Figure_A2.png/.svg` | Figure A2. Respondent teachers' age distribution, alongside official statistics on primary school teachers |
| [`Table_A3.do`](code/Table_A3.do) | `Table_A3.xls` | Table A3. Balance check for the domain of misbehaviors |
| [`Table_A4.do`](code/Table_A4.do) | `Table_A4.xls` | Table A4. Balance check for the frequency of misbehaviors |
| [`Table_A5.do`](code/Table_A5.do) | `Table_A5.xls` | Table A5. Balance check for the assigned essay |

### Appendix F. Minimum detectable effects

| Do-file | Output | Reproduces |
|---|---|---|
| [`Table_F1.do`](code/Table_F1.do) | `Table_F1.docx` | Table F1. Minimum detectable effects (SD) at 80 percent power and a 5 percent two-sided test |

### Appendix G. Teacher characteristics

| Do-file | Output | Reproduces |
|---|---|---|
| [`Table_G1.do`](code/Table_G1.do) | `Table_G1.doc`, `Table_G2.doc`, `Table_G1_copyready.docx` | Table G1. Gender gap in the essay evaluation and teacher characteristics |
| [`Figure_G1.do`](code/Figure_G1.do) | `Figure_G1.png`, `Figure_G2.png` | Figures G1 and G2. Gender gap in the essay grade and score and its variation with teacher characteristics and perceptions |

### Appendix H. Preregistration

| Do-file | Output | Reproduces |
|---|---|---|
| [`Table_H1.do`](code/Table_H1.do) | `Table_H1.docx`, `Table_H1.csv` | Table H1. F-tests of gender and its interactions with behavior, with Holm correction over eight tests |

### Appendix I. Teachers who stopped early

| Do-file | Output | Reproduces |
|---|---|---|
| [`Table_I1.do`](code/Table_I1.do) | `Table_I1.docx` | Table I1. Teachers who stopped early and teachers who rated all six students |
| [`Table_I2.do`](code/Table_I2.do) | `Table_I2.docx` | Table I2. Behavior grade (Figure 2), domain specification |
| [`Table_I3.do`](code/Table_I3.do) | `Table_I3.docx` | Table I3. Behavior grade (Figure 2), frequency specification |
| [`Table_I4.do`](code/Table_I4.do) | `Table_I4.docx` | Table I4. Behavior score (Figure 2), domain specification |
| [`Table_I5.do`](code/Table_I5.do) | `Table_I5.docx` | Table I5. Behavior score (Figure 2), frequency specification |
| [`Table_I6.do`](code/Table_I6.do) | `Table_I6.docx` | Table I6. Essay grade (Figure 3), domain specification |
| [`Table_I7.do`](code/Table_I7.do) | `Table_I7.docx` | Table I7. Essay grade (Figure 3), frequency specification |
| [`Table_I8.do`](code/Table_I8.do) | `Table_I8.docx` | Table I8. Essay score (Figure 3), domain specification |
| [`Table_I9.do`](code/Table_I9.do) | `Table_I9.docx` | Table I9. Essay score (Figure 3), frequency specification |

### Appendix J. Learning effects

| Do-file | Output | Reproduces |
|---|---|---|
| [`Table_J1.do`](code/Table_J1.do) | `Table_J1.docx` | Table J1. Gender gap in the first and second half of the sequence, Equation (1) |
| [`Table_J2.do`](code/Table_J2.do) | `Table_J2.docx` | Table J2. Interactions with the late indicator, Equation (2), domain specification |

### Appendix K. Essay fixed effects and the preceding essay

| Do-file | Output | Reproduces |
|---|---|---|
| [`Table_K1.do`](code/Table_K1.do) | `Table_K1.docx` | Table K1. Figure 2 models, domain specification, without and with essay fixed effects |
| [`Table_K2.do`](code/Table_K2.do) | `Table_K2.docx` | Table K2. Figure 2 models, frequency specification, without and with essay fixed effects |
| [`Table_K3.do`](code/Table_K3.do) | `Table_K3.docx` | Table K3. Figure 3 models, domain specification, without and with essay fixed effects |
| [`Table_K4.do`](code/Table_K4.do) | `Table_K4.docx` | Table K4. Figure 3 models, frequency specification, without and with essay fixed effects |
| [`Table_K5.do`](code/Table_K5.do) | `Table_K5.xls` | Table K5. Gender gap with essay fixed effects and the essay of the preceding student |
| [`Figure_K1.do`](code/Figure_K1.do) | `Figure_K1.png/.svg` | Figure K1. Figure 2 re-estimated with essay fixed effects: behavior assessment |
| [`Figure_K2.do`](code/Figure_K2.do) | `Figure_K2.png/.svg` | Figure K2. Figure 3 re-estimated with essay fixed effects: essay assessment |

### Appendix L. Grading experiment with fictive names

| Do-file | Output | Reproduces |
|---|---|---|
| [`Data_L1.do`](code/Data_L1.do) | `data/Appendix_L_experiment_clean_1v.dta` | Builds the Appendix L analysis file from the raw data of the earlier experiment; needs data that are not distributed |
| [`Table_L1.do`](code/Table_L1.do) | `Table_L1.docx`, `Table_L1.csv` | Table L1. Gender gap in grades in the Hungarian grading experiment with in-service teachers |

### Numbers quoted in the text

`Check_manuscript_numbers.do` recomputes the numbers quoted in the manuscript (design, sample, estimates) and writes them to `output/estimates/Check_manuscript_numbers_results.csv`.

Significance notation in the appendix tables and figures: `** p<0.01, * p<0.05, + p<0.1`.

## Documents

| File | Description |
|---|---|
| `documents/Preregistration_plan_2025-05-09.docx` | Pre-analysis plan, version of 9 May 2025, registered in the AEA RCT Registry (https://www.socialscienceregistry.org/trials/15829) during fieldwork, before the endline data were received (Appendix H) |

## Not included

- **Raw administrative school data.** `Table_A1.do` and `Table_A2.do` are included, but their data (`Table_A1.dta`, `Table_A2.dta`) are available on request for privacy reasons; `00_master.do` skips the two tables when the files are not in `data/`. The KIFIR 2024 school register and the NABC 2022 school-level file are not distributed either.
- **`Data_L1.do`** builds the Appendix L analysis file from the raw data of the earlier experiment, which are not distributed. The resulting file, `data/Appendix_L_experiment_clean_1v.dta`, is included, so `Table_L1.do` runs without it.
- **Appendices B to E** show the experimental flow, the behavior items, the essays and the teacher questionnaire. They contain no estimates.
