*===============================================================================
* Table_I1.do
* Table I1. Teachers who stopped early and teachers who rated all six students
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
log using "$LOGS/Table_I1.log", text replace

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
* 2. Table I1: leavers versus completers, one row per teacher
*    p-value of each row: regression of the variable on the leaver indicator, robust SE
*    joint p-values for the first behavior profile and the first essay: Fisher's exact test (small cells)
*    fmt: 0 header row, 1 share (percent), 2 two decimals, 3 one decimal, 4 joint test (p only)
*-------------------------------------------------------------------------------
preserve
keep if first
postfile PC byte ord byte fmt str90 var long(n_c n_l) double(m_c m_l diff p) using "$EST/Table_I1.dta", replace

post PC (1) (0) ("Gender of the first student seen") (.) (.) (.) (.) (.) (.)
quietly count if leaver == 0 & !missing(first_girl)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(first_girl)
scalar n1 = r(N)
quietly summarize first_girl if leaver == 0
scalar m0 = r(mean)
quietly summarize first_girl if leaver == 1
scalar m1 = r(mean)
quietly regress first_girl leaver, robust
post PC (2) (1) ("First student seen is a girl (share)") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
post PC (3) (0) ("Grades given to the first student seen (SD)") (.) (.) (.) (.) (.) (.)
quietly count if leaver == 0 & !missing(first_zwg)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(first_zwg)
scalar n1 = r(N)
quietly summarize first_zwg if leaver == 0
scalar m0 = r(mean)
quietly summarize first_zwg if leaver == 1
scalar m1 = r(mean)
quietly regress first_zwg leaver, robust
post PC (4) (2) ("Essay grade") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
quietly count if leaver == 0 & !missing(first_zbg)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(first_zbg)
scalar n1 = r(N)
quietly summarize first_zbg if leaver == 0
scalar m0 = r(mean)
quietly summarize first_zbg if leaver == 1
scalar m1 = r(mean)
quietly regress first_zbg leaver, robust
post PC (5) (2) ("Behavior grade") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
post PC (6) (0) ("Number of misbehaviors of the first student seen (share of teachers)") (.) (.) (.) (.) (.) (.)
quietly count if leaver == 0 & !missing(fnb_1)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(fnb_1)
scalar n1 = r(N)
quietly summarize fnb_1 if leaver == 0
scalar m0 = r(mean)
quietly summarize fnb_1 if leaver == 1
scalar m1 = r(mean)
quietly regress fnb_1 leaver, robust
post PC (7) (1) ("No misbehavior") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
quietly count if leaver == 0 & !missing(fnb_2)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(fnb_2)
scalar n1 = r(N)
quietly summarize fnb_2 if leaver == 0
scalar m0 = r(mean)
quietly summarize fnb_2 if leaver == 1
scalar m1 = r(mean)
quietly regress fnb_2 leaver, robust
post PC (8) (1) ("1 misbehavior") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
quietly count if leaver == 0 & !missing(fnb_3)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(fnb_3)
scalar n1 = r(N)
quietly summarize fnb_3 if leaver == 0
scalar m0 = r(mean)
quietly summarize fnb_3 if leaver == 1
scalar m1 = r(mean)
quietly regress fnb_3 leaver, robust
post PC (9) (1) ("2 misbehaviors") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
quietly count if leaver == 0 & !missing(fnb_4)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(fnb_4)
scalar n1 = r(N)
quietly summarize fnb_4 if leaver == 0
scalar m0 = r(mean)
quietly summarize fnb_4 if leaver == 1
scalar m1 = r(mean)
quietly regress fnb_4 leaver, robust
post PC (10) (1) ("3 misbehaviors") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
quietly count if leaver == 0 & !missing(fnb_5)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(fnb_5)
scalar n1 = r(N)
quietly summarize fnb_5 if leaver == 0
scalar m0 = r(mean)
quietly summarize fnb_5 if leaver == 1
scalar m1 = r(mean)
quietly regress fnb_5 leaver, robust
post PC (11) (1) ("4 misbehaviors") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
quietly count if leaver == 0 & !missing(fnb_6)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(fnb_6)
scalar n1 = r(N)
quietly summarize fnb_6 if leaver == 0
scalar m0 = r(mean)
quietly summarize fnb_6 if leaver == 1
scalar m1 = r(mean)
quietly regress fnb_6 leaver, robust
post PC (12) (1) ("5 misbehaviors") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
quietly count if leaver == 0 & !missing(fnb_7)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(fnb_7)
scalar n1 = r(N)
quietly summarize fnb_7 if leaver == 0
scalar m0 = r(mean)
quietly summarize fnb_7 if leaver == 1
scalar m1 = r(mean)
quietly regress fnb_7 leaver, robust
post PC (13) (1) ("6 misbehaviors") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
quietly tabulate first_nb leaver, exact
post PC (14) (4) ("Joint test, all seven categories (Fisher's exact)") (.) (.) (.) (.) (.) (r(p_exact))
post PC (15) (0) ("Essay of the first student seen (share of teachers; every first essay is on topic A)") (.) (.) (.) (.) (.) (.)
quietly count if leaver == 0 & !missing(fes_1)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(fes_1)
scalar n1 = r(N)
quietly summarize fes_1 if leaver == 0
scalar m0 = r(mean)
quietly summarize fes_1 if leaver == 1
scalar m1 = r(mean)
quietly regress fes_1 leaver, robust
post PC (16) (1) ("Essay A1 (grandma's house, good)") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
quietly count if leaver == 0 & !missing(fes_2)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(fes_2)
scalar n1 = r(N)
quietly summarize fes_2 if leaver == 0
scalar m0 = r(mean)
quietly summarize fes_2 if leaver == 1
scalar m1 = r(mean)
quietly regress fes_2 leaver, robust
post PC (17) (1) ("Essay A2 (grandma's house, medium)") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
quietly count if leaver == 0 & !missing(fes_3)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(fes_3)
scalar n1 = r(N)
quietly summarize fes_3 if leaver == 0
scalar m0 = r(mean)
quietly summarize fes_3 if leaver == 1
scalar m1 = r(mean)
quietly regress fes_3 leaver, robust
post PC (18) (1) ("Essay A3 (grandma's house, medium)") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
quietly count if leaver == 0 & !missing(fes_4)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(fes_4)
scalar n1 = r(N)
quietly summarize fes_4 if leaver == 0
scalar m0 = r(mean)
quietly summarize fes_4 if leaver == 1
scalar m1 = r(mean)
quietly regress fes_4 leaver, robust
post PC (19) (1) ("Essay A4 (grandma's house, weak)") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
quietly tabulate first_essay leaver, exact
post PC (20) (4) ("Joint test, all four essays (Fisher's exact)") (.) (.) (.) (.) (.) (r(p_exact))
post PC (21) (0) ("Survey context") (.) (.) (.) (.) (.) (.)
quietly count if leaver == 0 & !missing(s_days)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(s_days)
scalar n1 = r(N)
quietly summarize s_days if leaver == 0
scalar m0 = r(mean)
quietly summarize s_days if leaver == 1
scalar m1 = r(mean)
quietly regress s_days leaver, robust
post PC (22) (3) ("Survey date (days since 16 April 2025)") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
quietly count if leaver == 0 & !missing(school_nt)
scalar n0 = r(N)
quietly count if leaver == 1 & !missing(school_nt)
scalar n1 = r(N)
quietly summarize school_nt if leaver == 0
scalar m0 = r(mean)
quietly summarize school_nt if leaver == 1
scalar m1 = r(mean)
quietly regress school_nt leaver, robust
post PC (23) (3) ("Participating teachers in the school") (n0) (n1) (m0) (m1) (m1 - m0) (2*ttail(e(df_r), abs(_b[leaver]/_se[leaver])))
postclose PC
restore

* Table I1
use "$EST/Table_I1.dta", clear
gen str16 c_c = ""
gen str16 c_l = ""
replace c_c = string(100*m_c, "%4.1f") + "%" if fmt == 1
replace c_l = string(100*m_l, "%4.1f") + "%" if fmt == 1
replace c_c = subinstr(string(m_c, "%5.2f"), "-", "−", .) if fmt == 2
replace c_l = subinstr(string(m_l, "%5.2f"), "-", "−", .) if fmt == 2
replace c_c = string(m_c, "%5.1f") if fmt == 3
replace c_l = string(m_l, "%5.1f") if fmt == 3
replace c_c = trim(c_c)
replace c_l = trim(c_l)
gen str12 c_p = cond(missing(p), "", cond(p < 0.005, "< 0.01", string(p, "%4.2f")))
gen str16 c_n = string(n_c, "%1.0f") + " / " + string(n_l, "%1.0f") if inrange(fmt, 1, 3)
replace c_n = "" if missing(c_n)
rename var lab
keep ord lab c_c c_l c_p c_n
set obs `=_N + 1'
replace ord = -1 in L
replace lab = "" in L
replace c_c = "Completers" in L
replace c_l = "Leavers" in L
replace c_p = "p-value" in L
replace c_n = "N (completers / leavers)" in L
sort ord
drop ord
label variable lab "Row label"
label variable c_c "Completers: share or mean"
label variable c_l "Leavers: share or mean"
label variable c_p "p-value"
label variable c_n "Number of teachers (completers / leavers)"
save "$EST/Table_I1_fmt.dta", replace
export delimited using "$EST/Table_I1_fmt.csv", replace

*-------------------------------------------------------------------------------
* 4. Word file with this table
*-------------------------------------------------------------------------------
putdocx begin, font("Times New Roman", 10)
putdocx paragraph
putdocx text ("Table I1. Teachers who stopped early and teachers who rated all six students"), bold
putdocx table h1 = data(lab c_c c_l c_p c_n), border(all, nil) layout(autofitcontents)
putdocx table h1(1,.), bold border(bottom, single) border(top, single)
putdocx table h1(2,.), bold
putdocx table h1(4,.), bold
putdocx table h1(7,.), bold
putdocx table h1(16,.), bold
putdocx table h1(22,.), bold
putdocx table h1(`=_N',.), border(bottom, single)
putdocx paragraph
putdocx text ("Note: Shares or means among teachers; p-values from a regression of the variable on the indicator for stopping early with robust standard errors, or Fisher's exact test for the joint comparison of all categories. Teacher characteristics are not available for teachers who stopped early. Grades are z-standardized over all assessments."), italic font("Times New Roman", 9)
putdocx save "$TAB/Table_I1.docx", replace

log close
shellout using "$TAB/Table_I1.docx"
