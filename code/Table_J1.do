*===============================================================================
* Table_J1.do
* Table J1. Learning effects: gender gap in the first and second half of the sequence, Equation (1)
*===============================================================================

* GLOBAL MACROS
if "$ROOT" == "" global ROOT "C:/path/to/SocSci_behavior-penalty"
global DATA "$ROOT/data"
global TAB  "$ROOT/output/tables"
global EST  "$ROOT/output/estimates"
global LOGS "$ROOT/logs"

version 19
clear all
set more off
set linesize 120

foreach d in logs output output/figures output/tables output/estimates {
    capture mkdir "$ROOT/`d'"
}


capture log close _all
log using "$LOGS/Table_J1.log", text replace

*-------------------------------------------------------------------------------
* 1. Data, gender coding check, outcomes, completers and leavers, first student seen
*-------------------------------------------------------------------------------
use "$DATA/experiment_clean_labeled_3v.dta", clear
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm
assert _N == 2025

egen z_bg  = std(bg)
egen z_bgs = std(bg_score)
egen z_wg  = std(wg)
egen z_ws  = std(wg_score)

bysort token: gen byte nrated = _N
bysort token: gen byte first = _n == 1
bysort token: egen byte maxst = max(student)
assert maxst == nrated          // students are rated in order 1, 2, ..., nrated
gen byte leaver = nrated < 6
quietly count if first
assert r(N) == 368
quietly count if first & leaver == 0
assert r(N) == 318
quietly count if first & leaver == 1
assert r(N) == 50

* the first student each teacher saw (student == 1): gender, grades given, number of misbehaviors (nb), essay
assert inrange(nb, 0, 6)
assert inrange(essay, 1, 8)    // essays 1 to 4 = topic A (grandma's house), 5 to 8 = topic B (Lake Balaton)
gen byte f_girl = girl if student == 1
gen double f_zwg = z_wg if student == 1
gen double f_zbg = z_bg if student == 1
gen byte f_nb = nb if student == 1
gen byte f_essay = essay if student == 1
bysort token: egen byte first_girl = max(f_girl)
bysort token: egen double first_zwg = max(f_zwg)
bysort token: egen double first_zbg = max(f_zbg)
bysort token: egen byte first_nb = max(f_nb)
bysort token: egen byte first_essay = max(f_essay)
quietly tabulate first_nb if first
assert r(r) == 7
quietly tabulate first_essay if first
assert r(r) == 4      // every teacher sees a topic-A essay first: only essays 1 to 4 occur as first essay
quietly tabulate first_nb, generate(fnb_)       // fnb_1 ... fnb_7 = 0 ... 6 misbehaviors
quietly tabulate first_essay, generate(fes_)    // fes_1 ... fes_4 = essay 1 ... 4

* survey context
gen double s_days = survey_date - td(16apr2025)   // days since the first survey day
bysort school_id: gen long s_teach = _N if first   // participating teachers in the school (one row per teacher)
bysort school_id: egen long school_nt = max(s_teach)

* domain specification: girl x each behavior
gen byte gX_talking    = girl * talking
gen byte gX_shouting   = girl * shouting
gen byte gX_walking    = girl * walking
gen byte gX_untidiness = girl * untidiness
gen byte gX_tardines   = girl * tardines
gen byte gX_teasing    = girl * teasing

* frequency specification: dummies for 1 to 6 misbehaviors (reference 0), girl x each dummy
quietly tabulate nb, generate(nb_)
assert r(r) == 7
gen byte gF_2 = girl * nb_2
gen byte gF_3 = girl * nb_3
gen byte gF_4 = girl * nb_4
gen byte gF_5 = girl * nb_5
gen byte gF_6 = girl * nb_6
gen byte gF_7 = girl * nb_7

* variable labels for every variable created above
label variable z_bg      "Behavior grade, z-standardized over the 2,025 assessments"
label variable z_bgs     "Behavior score, z-standardized over the 2,025 assessments"
label variable z_wg      "Essay grade, z-standardized over the 2,025 assessments"
label variable z_ws      "Essay score, z-standardized over the 2,025 assessments"
label variable nrated    "Number of vignette students rated by the teacher"
label variable first     "First row of the teacher (1 = one row per teacher)"
label variable maxst     "Highest vignette rank rated by the teacher"
label variable leaver    "Leaver: teacher rated fewer than six students (1 = yes)"
label variable f_girl    "First student is a girl (rank 1 rows only)"
label variable f_zwg     "Essay grade given to the first student (rank 1 rows only)"
label variable f_zbg     "Behavior grade given to the first student (rank 1 rows only)"
label variable f_nb      "Number of misbehaviors of the first student (rank 1 rows only)"
label variable f_essay   "Essay of the first student (rank 1 rows only)"
label variable first_girl  "First student seen is a girl (1 = yes), by teacher"
label variable first_zwg   "Essay grade given to the first student (SD), by teacher"
label variable first_zbg   "Behavior grade given to the first student (SD), by teacher"
label variable first_nb    "Number of misbehaviors of the first student (0 to 6), by teacher"
label variable first_essay "Essay of the first student (1 to 4), by teacher"
label variable fnb_1 "First student: no misbehavior"
label variable fnb_2 "First student: 1 misbehavior"
label variable fnb_3 "First student: 2 misbehaviors"
label variable fnb_4 "First student: 3 misbehaviors"
label variable fnb_5 "First student: 4 misbehaviors"
label variable fnb_6 "First student: 5 misbehaviors"
label variable fnb_7 "First student: 6 misbehaviors"
label variable fes_1 "First essay: A1 (grandma's house, good)"
label variable fes_2 "First essay: A2 (grandma's house, medium)"
label variable fes_3 "First essay: A3 (grandma's house, medium)"
label variable fes_4 "First essay: A4 (grandma's house, weak)"
label variable s_days    "Survey date, days since 16 April 2025"
label variable s_teach   "Participating teachers in the school (rank 1 rows only)"
label variable school_nt "Participating teachers in the school"
label variable gX_talking    "Girl x talking out of turn"
label variable gX_shouting   "Girl x shouting"
label variable gX_walking    "Girl x walking around"
label variable gX_untidiness "Girl x untidiness"
label variable gX_tardines   "Girl x tardiness"
label variable gX_teasing    "Girl x teasing"
label variable nb_1 "No misbehavior (reference)"
label variable nb_2 "1 misbehavior"
label variable nb_3 "2 misbehaviors"
label variable nb_4 "3 misbehaviors"
label variable nb_5 "4 misbehaviors"
label variable nb_6 "5 misbehaviors"
label variable nb_7 "6 misbehaviors"
label variable gF_2 "Girl x 1 misbehavior"
label variable gF_3 "Girl x 2 misbehaviors"
label variable gF_4 "Girl x 3 misbehaviors"
label variable gF_5 "Girl x 4 misbehaviors"
label variable gF_6 "Girl x 5 misbehaviors"
label variable gF_7 "Girl x 6 misbehaviors"


*-------------------------------------------------------------------------------
* 2. Late indicator and Equation (1) with the late interaction, one model per outcome (all teachers)
*    tno: 1 girl (pi1), 2 late, 3 late x girl, 4 gender gap in vignettes 4 to 6 (pi1 + late x girl)
*-------------------------------------------------------------------------------
gen byte late = student >= 4
label variable late "Late: vignette rank 4 to 6 (1 = yes), rank 1 to 3 = 0"
tabulate student late

postfile PE byte out byte tno str60 term double(b se p) long(n ncl) using "$EST/Table_J1_coefs.dta", replace

* behavior grade
quietly regress z_bg i.girl##i.late, cluster(token)
post PE (1) (1) ("Girl (π1: gender gap, vignette students 1 to 3)") (_b[1.girl]) (_se[1.girl]) (2*ttail(e(df_r), abs(_b[1.girl]/_se[1.girl]))) (e(N)) (e(N_clust))
post PE (1) (2) ("Late (boys, vignette students 4 to 6 versus 1 to 3)") (_b[1.late]) (_se[1.late]) (2*ttail(e(df_r), abs(_b[1.late]/_se[1.late]))) (e(N)) (e(N_clust))
post PE (1) (3) ("Late × girl (change in π1)") (_b[1.girl#1.late]) (_se[1.girl#1.late]) (2*ttail(e(df_r), abs(_b[1.girl#1.late]/_se[1.girl#1.late]))) (e(N)) (e(N_clust))
quietly lincom 1.girl + 1.girl#1.late
post PE (1) (4) ("Gender gap, vignette students 4 to 6 (π1 + late × girl)") (r(estimate)) (r(se)) (r(p)) (e(N)) (e(N_clust))

* behavior score
quietly regress z_bgs i.girl##i.late, cluster(token)
post PE (2) (1) ("Girl (π1: gender gap, vignette students 1 to 3)") (_b[1.girl]) (_se[1.girl]) (2*ttail(e(df_r), abs(_b[1.girl]/_se[1.girl]))) (e(N)) (e(N_clust))
post PE (2) (2) ("Late (boys, vignette students 4 to 6 versus 1 to 3)") (_b[1.late]) (_se[1.late]) (2*ttail(e(df_r), abs(_b[1.late]/_se[1.late]))) (e(N)) (e(N_clust))
post PE (2) (3) ("Late × girl (change in π1)") (_b[1.girl#1.late]) (_se[1.girl#1.late]) (2*ttail(e(df_r), abs(_b[1.girl#1.late]/_se[1.girl#1.late]))) (e(N)) (e(N_clust))
quietly lincom 1.girl + 1.girl#1.late
post PE (2) (4) ("Gender gap, vignette students 4 to 6 (π1 + late × girl)") (r(estimate)) (r(se)) (r(p)) (e(N)) (e(N_clust))

* essay grade
quietly regress z_wg i.girl##i.late, cluster(token)
post PE (3) (1) ("Girl (π1: gender gap, vignette students 1 to 3)") (_b[1.girl]) (_se[1.girl]) (2*ttail(e(df_r), abs(_b[1.girl]/_se[1.girl]))) (e(N)) (e(N_clust))
post PE (3) (2) ("Late (boys, vignette students 4 to 6 versus 1 to 3)") (_b[1.late]) (_se[1.late]) (2*ttail(e(df_r), abs(_b[1.late]/_se[1.late]))) (e(N)) (e(N_clust))
post PE (3) (3) ("Late × girl (change in π1)") (_b[1.girl#1.late]) (_se[1.girl#1.late]) (2*ttail(e(df_r), abs(_b[1.girl#1.late]/_se[1.girl#1.late]))) (e(N)) (e(N_clust))
quietly lincom 1.girl + 1.girl#1.late
post PE (3) (4) ("Gender gap, vignette students 4 to 6 (π1 + late × girl)") (r(estimate)) (r(se)) (r(p)) (e(N)) (e(N_clust))

* essay score (one score is missing: 2,024 assessments)
quietly regress z_ws i.girl##i.late, cluster(token)
post PE (4) (1) ("Girl (π1: gender gap, vignette students 1 to 3)") (_b[1.girl]) (_se[1.girl]) (2*ttail(e(df_r), abs(_b[1.girl]/_se[1.girl]))) (e(N)) (e(N_clust))
post PE (4) (2) ("Late (boys, vignette students 4 to 6 versus 1 to 3)") (_b[1.late]) (_se[1.late]) (2*ttail(e(df_r), abs(_b[1.late]/_se[1.late]))) (e(N)) (e(N_clust))
post PE (4) (3) ("Late × girl (change in π1)") (_b[1.girl#1.late]) (_se[1.girl#1.late]) (2*ttail(e(df_r), abs(_b[1.girl#1.late]/_se[1.girl#1.late]))) (e(N)) (e(N_clust))
quietly lincom 1.girl + 1.girl#1.late
post PE (4) (4) ("Gender gap, vignette students 4 to 6 (π1 + late × girl)") (r(estimate)) (r(se)) (r(p)) (e(N)) (e(N_clust))
postclose PE

*-------------------------------------------------------------------------------
* 3. Table J1: results file and formatted table (coefficient, standard error on the row below)
*-------------------------------------------------------------------------------
use "$EST/Table_J1_coefs.dta", clear
label variable out  "Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score"
label variable tno  "Term: 1 girl (pi1), 2 late, 3 late x girl, 4 gender gap in vignettes 4 to 6 (pi1 + late x girl)"
label variable term "Term label"
label variable b    "Coefficient (SD of the outcome)"
label variable se   "Standard error clustered by teacher"
label variable p    "Two-sided p-value (t, df = clusters - 1)"
label variable n    "Number of assessments in the model"
label variable ncl  "Number of teachers in the model"
format b se p %8.3f
export delimited using "$EST/Table_J1_coefs.csv", replace
save "$EST/Table_J1_coefs.dta", replace

gen str12 cb = subinstr(string(b, "%5.2f"), "-", "−", .) + cond(p < 0.01, "**", cond(p < 0.05, "*", cond(p < 0.1, "+", "")))
replace cb = subinstr(cb, "−0.00", "0.00", .)
gen str10 cs = "(" + string(se, "%4.2f") + ")"
gen str14 cn = trim(string(n, "%5.0fc")) + " (" + string(ncl, "%1.0f") + ")"
label variable cb "Coefficient with stars"
label variable cs "Standard error in parentheses"
label variable cn "Assessments (teachers)"
keep out tno term cb cs cn
tempfile lc
save `lc'
reshape wide cb cs cn, i(tno term) j(out)
expand 2
bysort tno: gen byte k = _n
gen str60 d1 = cond(k == 1, term, "")
gen str14 d2 = cond(k == 1, cb1, cs1)
gen str14 d3 = cond(k == 1, cb2, cs2)
gen str14 d4 = cond(k == 1, cb3, cs3)
gen str14 d5 = cond(k == 1, cb4, cs4)
gen int so = tno * 10 + k
keep so d1-d5
tempfile hc
save `hc'
* number of assessments (teachers)
use `lc', clear
keep if tno == 1
keep out tno term cn
reshape wide cn, i(tno term) j(out)
gen str60 d1 = "Assessments (teachers)"
gen str14 d2 = cn1
gen str14 d3 = cn2
gen str14 d4 = cn3
gen str14 d5 = cn4
gen int so = 300
keep so d1-d5
append using `hc'
set obs `=_N + 1'
replace so = 0 in L
replace d2 = "Behavior grade" in L
replace d3 = "Behavior score" in L
replace d4 = "Essay grade" in L
replace d5 = "Essay score" in L
sort so
drop so
label variable d1 "Term"
label variable d2 "Behavior grade: coefficient, then standard error below"
label variable d3 "Behavior score: coefficient, then standard error below"
label variable d4 "Essay grade: coefficient, then standard error below"
label variable d5 "Essay score: coefficient, then standard error below"
save "$EST/Table_J1_fmt.dta", replace
export delimited using "$EST/Table_J1_fmt.csv", replace

*-------------------------------------------------------------------------------
* 4. Word file with this table
*-------------------------------------------------------------------------------
putdocx begin, font("Times New Roman", 10)
putdocx paragraph
putdocx text ("Table J1. Learning effects: gender gap in the first and second half of the sequence, Equation (1)"), bold
putdocx table t1 = data(d1 d2 d3 d4 d5), border(all, nil) layout(autofitcontents)
putdocx table t1(1,.), bold border(bottom, single) border(top, single)
putdocx table t1(`=_N',.), border(bottom, single)
putdocx paragraph
putdocx text ("Note: Equation (1) with the gender term interacted with a late indicator (vignette students 4 to 6 versus 1 to 3), all teachers. π1 is the gender gap (girls − boys) among vignette students 1 to 3; late is the difference between the second and the first three vignette students for boys; late × girl shows how the gender gap differs in the second half. The fourth row is the gender gap in the second half (π1 + late × girl). Standard errors clustered by teacher in parentheses below the coefficients; ** p < 0.01, * p < 0.05, + p < 0.1. The last row gives the number of assessments (teachers)."), italic font("Times New Roman", 9)
putdocx save "$TAB/Table_J1.docx", replace

log close
shellout using "$TAB/Table_J1.docx"
