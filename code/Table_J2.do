*===============================================================================
* Table_J2.do
* Table J2. Learning effects: interactions with the late indicator, Equation (2), domain specification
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
log using "$LOGS/Table_J2.log", text replace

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
* 2. Late indicator, joint tests of the interactions with late (samp 1 = all teachers)
*    out 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score
*-------------------------------------------------------------------------------
gen byte late = student >= 4
label variable late "Late: vignette rank 4 to 6 (1 = yes), rank 1 to 3 = 0"
tabulate student late

postfile PL byte samp byte out str40 test double(stat df p) using "$EST/Table_J2_joint.dta", replace

* sample 1, outcome z_bg
quietly regress z_bg i.late##i.girl##(c.talking c.shouting c.walking c.untidiness c.tardines c.teasing) , cluster(token)
quietly testparm 1.late#1.girl 1.late#1.girl#c.talking 1.late#1.girl#c.shouting 1.late#1.girl#c.walking 1.late#1.girl#c.untidiness 1.late#1.girl#c.tardines 1.late#1.girl#c.teasing
post PL (1) (1) ("late x girl terms (7)") (r(F)) (r(df)) (r(p))
quietly testparm 1.late#c.talking 1.late#c.shouting 1.late#c.walking 1.late#c.untidiness 1.late#c.tardines 1.late#c.teasing
post PL (1) (1) ("late x behavior terms (6)") (r(F)) (r(df)) (r(p))
quietly testparm 1.late 1.late#1.girl 1.late#c.talking 1.late#c.shouting 1.late#c.walking 1.late#c.untidiness 1.late#c.tardines 1.late#c.teasing 1.late#1.girl#c.talking 1.late#1.girl#c.shouting 1.late#1.girl#c.walking 1.late#1.girl#c.untidiness 1.late#1.girl#c.tardines 1.late#1.girl#c.teasing
post PL (1) (1) ("all terms with late (14)") (r(F)) (r(df)) (r(p))

* sample 1, outcome z_bgs
quietly regress z_bgs i.late##i.girl##(c.talking c.shouting c.walking c.untidiness c.tardines c.teasing) , cluster(token)
quietly testparm 1.late#1.girl 1.late#1.girl#c.talking 1.late#1.girl#c.shouting 1.late#1.girl#c.walking 1.late#1.girl#c.untidiness 1.late#1.girl#c.tardines 1.late#1.girl#c.teasing
post PL (1) (2) ("late x girl terms (7)") (r(F)) (r(df)) (r(p))
quietly testparm 1.late#c.talking 1.late#c.shouting 1.late#c.walking 1.late#c.untidiness 1.late#c.tardines 1.late#c.teasing
post PL (1) (2) ("late x behavior terms (6)") (r(F)) (r(df)) (r(p))
quietly testparm 1.late 1.late#1.girl 1.late#c.talking 1.late#c.shouting 1.late#c.walking 1.late#c.untidiness 1.late#c.tardines 1.late#c.teasing 1.late#1.girl#c.talking 1.late#1.girl#c.shouting 1.late#1.girl#c.walking 1.late#1.girl#c.untidiness 1.late#1.girl#c.tardines 1.late#1.girl#c.teasing
post PL (1) (2) ("all terms with late (14)") (r(F)) (r(df)) (r(p))

* sample 1, outcome z_wg
quietly regress z_wg i.late##i.girl##(c.talking c.shouting c.walking c.untidiness c.tardines c.teasing) , cluster(token)
quietly testparm 1.late#1.girl 1.late#1.girl#c.talking 1.late#1.girl#c.shouting 1.late#1.girl#c.walking 1.late#1.girl#c.untidiness 1.late#1.girl#c.tardines 1.late#1.girl#c.teasing
post PL (1) (3) ("late x girl terms (7)") (r(F)) (r(df)) (r(p))
quietly testparm 1.late#c.talking 1.late#c.shouting 1.late#c.walking 1.late#c.untidiness 1.late#c.tardines 1.late#c.teasing
post PL (1) (3) ("late x behavior terms (6)") (r(F)) (r(df)) (r(p))
quietly testparm 1.late 1.late#1.girl 1.late#c.talking 1.late#c.shouting 1.late#c.walking 1.late#c.untidiness 1.late#c.tardines 1.late#c.teasing 1.late#1.girl#c.talking 1.late#1.girl#c.shouting 1.late#1.girl#c.walking 1.late#1.girl#c.untidiness 1.late#1.girl#c.tardines 1.late#1.girl#c.teasing
post PL (1) (3) ("all terms with late (14)") (r(F)) (r(df)) (r(p))

* sample 1, outcome z_ws
quietly regress z_ws i.late##i.girl##(c.talking c.shouting c.walking c.untidiness c.tardines c.teasing) , cluster(token)
quietly testparm 1.late#1.girl 1.late#1.girl#c.talking 1.late#1.girl#c.shouting 1.late#1.girl#c.walking 1.late#1.girl#c.untidiness 1.late#1.girl#c.tardines 1.late#1.girl#c.teasing
post PL (1) (4) ("late x girl terms (7)") (r(F)) (r(df)) (r(p))
quietly testparm 1.late#c.talking 1.late#c.shouting 1.late#c.walking 1.late#c.untidiness 1.late#c.tardines 1.late#c.teasing
post PL (1) (4) ("late x behavior terms (6)") (r(F)) (r(df)) (r(p))
quietly testparm 1.late 1.late#1.girl 1.late#c.talking 1.late#c.shouting 1.late#c.walking 1.late#c.untidiness 1.late#c.tardines 1.late#c.teasing 1.late#1.girl#c.talking 1.late#1.girl#c.shouting 1.late#1.girl#c.walking 1.late#1.girl#c.untidiness 1.late#1.girl#c.tardines 1.late#1.girl#c.teasing
post PL (1) (4) ("all terms with late (14)") (r(F)) (r(df)) (r(p))

postclose PL

*-------------------------------------------------------------------------------
* 3. Every interaction with late, with its standard error
*    tno: 1 late, 2 late x girl, 3 to 8 late x behavior, 9 to 14 late x girl x behavior
*-------------------------------------------------------------------------------
postfile PI byte samp byte out byte tno str60 term double(b se p) long(n ncl) using "$EST/Table_J2_coefs.dta", replace

quietly regress z_bg i.late##i.girl##(c.talking c.shouting c.walking c.untidiness c.tardines c.teasing), cluster(token)
post PI (1) (1) (1) ("Late (boys with no misbehavior)") (_b[1.late]) (_se[1.late]) (2*ttail(e(df_r), abs(_b[1.late]/_se[1.late]))) (e(N)) (e(N_clust))
post PI (1) (1) (2) ("Late × girl") (_b[1.late#1.girl]) (_se[1.late#1.girl]) (2*ttail(e(df_r), abs(_b[1.late#1.girl]/_se[1.late#1.girl]))) (e(N)) (e(N_clust))
post PI (1) (1) (3) ("Late × talking out of turn") (_b[1.late#c.talking]) (_se[1.late#c.talking]) (2*ttail(e(df_r), abs(_b[1.late#c.talking]/_se[1.late#c.talking]))) (e(N)) (e(N_clust))
post PI (1) (1) (4) ("Late × shouting") (_b[1.late#c.shouting]) (_se[1.late#c.shouting]) (2*ttail(e(df_r), abs(_b[1.late#c.shouting]/_se[1.late#c.shouting]))) (e(N)) (e(N_clust))
post PI (1) (1) (5) ("Late × walking around") (_b[1.late#c.walking]) (_se[1.late#c.walking]) (2*ttail(e(df_r), abs(_b[1.late#c.walking]/_se[1.late#c.walking]))) (e(N)) (e(N_clust))
post PI (1) (1) (6) ("Late × untidiness") (_b[1.late#c.untidiness]) (_se[1.late#c.untidiness]) (2*ttail(e(df_r), abs(_b[1.late#c.untidiness]/_se[1.late#c.untidiness]))) (e(N)) (e(N_clust))
post PI (1) (1) (7) ("Late × tardiness") (_b[1.late#c.tardines]) (_se[1.late#c.tardines]) (2*ttail(e(df_r), abs(_b[1.late#c.tardines]/_se[1.late#c.tardines]))) (e(N)) (e(N_clust))
post PI (1) (1) (8) ("Late × teasing") (_b[1.late#c.teasing]) (_se[1.late#c.teasing]) (2*ttail(e(df_r), abs(_b[1.late#c.teasing]/_se[1.late#c.teasing]))) (e(N)) (e(N_clust))
post PI (1) (1) (9) ("Late × girl × talking out of turn") (_b[1.late#1.girl#c.talking]) (_se[1.late#1.girl#c.talking]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.talking]/_se[1.late#1.girl#c.talking]))) (e(N)) (e(N_clust))
post PI (1) (1) (10) ("Late × girl × shouting") (_b[1.late#1.girl#c.shouting]) (_se[1.late#1.girl#c.shouting]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.shouting]/_se[1.late#1.girl#c.shouting]))) (e(N)) (e(N_clust))
post PI (1) (1) (11) ("Late × girl × walking around") (_b[1.late#1.girl#c.walking]) (_se[1.late#1.girl#c.walking]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.walking]/_se[1.late#1.girl#c.walking]))) (e(N)) (e(N_clust))
post PI (1) (1) (12) ("Late × girl × untidiness") (_b[1.late#1.girl#c.untidiness]) (_se[1.late#1.girl#c.untidiness]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.untidiness]/_se[1.late#1.girl#c.untidiness]))) (e(N)) (e(N_clust))
post PI (1) (1) (13) ("Late × girl × tardiness") (_b[1.late#1.girl#c.tardines]) (_se[1.late#1.girl#c.tardines]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.tardines]/_se[1.late#1.girl#c.tardines]))) (e(N)) (e(N_clust))
post PI (1) (1) (14) ("Late × girl × teasing") (_b[1.late#1.girl#c.teasing]) (_se[1.late#1.girl#c.teasing]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.teasing]/_se[1.late#1.girl#c.teasing]))) (e(N)) (e(N_clust))

quietly regress z_bgs i.late##i.girl##(c.talking c.shouting c.walking c.untidiness c.tardines c.teasing), cluster(token)
post PI (1) (2) (1) ("Late (boys with no misbehavior)") (_b[1.late]) (_se[1.late]) (2*ttail(e(df_r), abs(_b[1.late]/_se[1.late]))) (e(N)) (e(N_clust))
post PI (1) (2) (2) ("Late × girl") (_b[1.late#1.girl]) (_se[1.late#1.girl]) (2*ttail(e(df_r), abs(_b[1.late#1.girl]/_se[1.late#1.girl]))) (e(N)) (e(N_clust))
post PI (1) (2) (3) ("Late × talking out of turn") (_b[1.late#c.talking]) (_se[1.late#c.talking]) (2*ttail(e(df_r), abs(_b[1.late#c.talking]/_se[1.late#c.talking]))) (e(N)) (e(N_clust))
post PI (1) (2) (4) ("Late × shouting") (_b[1.late#c.shouting]) (_se[1.late#c.shouting]) (2*ttail(e(df_r), abs(_b[1.late#c.shouting]/_se[1.late#c.shouting]))) (e(N)) (e(N_clust))
post PI (1) (2) (5) ("Late × walking around") (_b[1.late#c.walking]) (_se[1.late#c.walking]) (2*ttail(e(df_r), abs(_b[1.late#c.walking]/_se[1.late#c.walking]))) (e(N)) (e(N_clust))
post PI (1) (2) (6) ("Late × untidiness") (_b[1.late#c.untidiness]) (_se[1.late#c.untidiness]) (2*ttail(e(df_r), abs(_b[1.late#c.untidiness]/_se[1.late#c.untidiness]))) (e(N)) (e(N_clust))
post PI (1) (2) (7) ("Late × tardiness") (_b[1.late#c.tardines]) (_se[1.late#c.tardines]) (2*ttail(e(df_r), abs(_b[1.late#c.tardines]/_se[1.late#c.tardines]))) (e(N)) (e(N_clust))
post PI (1) (2) (8) ("Late × teasing") (_b[1.late#c.teasing]) (_se[1.late#c.teasing]) (2*ttail(e(df_r), abs(_b[1.late#c.teasing]/_se[1.late#c.teasing]))) (e(N)) (e(N_clust))
post PI (1) (2) (9) ("Late × girl × talking out of turn") (_b[1.late#1.girl#c.talking]) (_se[1.late#1.girl#c.talking]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.talking]/_se[1.late#1.girl#c.talking]))) (e(N)) (e(N_clust))
post PI (1) (2) (10) ("Late × girl × shouting") (_b[1.late#1.girl#c.shouting]) (_se[1.late#1.girl#c.shouting]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.shouting]/_se[1.late#1.girl#c.shouting]))) (e(N)) (e(N_clust))
post PI (1) (2) (11) ("Late × girl × walking around") (_b[1.late#1.girl#c.walking]) (_se[1.late#1.girl#c.walking]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.walking]/_se[1.late#1.girl#c.walking]))) (e(N)) (e(N_clust))
post PI (1) (2) (12) ("Late × girl × untidiness") (_b[1.late#1.girl#c.untidiness]) (_se[1.late#1.girl#c.untidiness]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.untidiness]/_se[1.late#1.girl#c.untidiness]))) (e(N)) (e(N_clust))
post PI (1) (2) (13) ("Late × girl × tardiness") (_b[1.late#1.girl#c.tardines]) (_se[1.late#1.girl#c.tardines]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.tardines]/_se[1.late#1.girl#c.tardines]))) (e(N)) (e(N_clust))
post PI (1) (2) (14) ("Late × girl × teasing") (_b[1.late#1.girl#c.teasing]) (_se[1.late#1.girl#c.teasing]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.teasing]/_se[1.late#1.girl#c.teasing]))) (e(N)) (e(N_clust))

quietly regress z_wg i.late##i.girl##(c.talking c.shouting c.walking c.untidiness c.tardines c.teasing), cluster(token)
post PI (1) (3) (1) ("Late (boys with no misbehavior)") (_b[1.late]) (_se[1.late]) (2*ttail(e(df_r), abs(_b[1.late]/_se[1.late]))) (e(N)) (e(N_clust))
post PI (1) (3) (2) ("Late × girl") (_b[1.late#1.girl]) (_se[1.late#1.girl]) (2*ttail(e(df_r), abs(_b[1.late#1.girl]/_se[1.late#1.girl]))) (e(N)) (e(N_clust))
post PI (1) (3) (3) ("Late × talking out of turn") (_b[1.late#c.talking]) (_se[1.late#c.talking]) (2*ttail(e(df_r), abs(_b[1.late#c.talking]/_se[1.late#c.talking]))) (e(N)) (e(N_clust))
post PI (1) (3) (4) ("Late × shouting") (_b[1.late#c.shouting]) (_se[1.late#c.shouting]) (2*ttail(e(df_r), abs(_b[1.late#c.shouting]/_se[1.late#c.shouting]))) (e(N)) (e(N_clust))
post PI (1) (3) (5) ("Late × walking around") (_b[1.late#c.walking]) (_se[1.late#c.walking]) (2*ttail(e(df_r), abs(_b[1.late#c.walking]/_se[1.late#c.walking]))) (e(N)) (e(N_clust))
post PI (1) (3) (6) ("Late × untidiness") (_b[1.late#c.untidiness]) (_se[1.late#c.untidiness]) (2*ttail(e(df_r), abs(_b[1.late#c.untidiness]/_se[1.late#c.untidiness]))) (e(N)) (e(N_clust))
post PI (1) (3) (7) ("Late × tardiness") (_b[1.late#c.tardines]) (_se[1.late#c.tardines]) (2*ttail(e(df_r), abs(_b[1.late#c.tardines]/_se[1.late#c.tardines]))) (e(N)) (e(N_clust))
post PI (1) (3) (8) ("Late × teasing") (_b[1.late#c.teasing]) (_se[1.late#c.teasing]) (2*ttail(e(df_r), abs(_b[1.late#c.teasing]/_se[1.late#c.teasing]))) (e(N)) (e(N_clust))
post PI (1) (3) (9) ("Late × girl × talking out of turn") (_b[1.late#1.girl#c.talking]) (_se[1.late#1.girl#c.talking]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.talking]/_se[1.late#1.girl#c.talking]))) (e(N)) (e(N_clust))
post PI (1) (3) (10) ("Late × girl × shouting") (_b[1.late#1.girl#c.shouting]) (_se[1.late#1.girl#c.shouting]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.shouting]/_se[1.late#1.girl#c.shouting]))) (e(N)) (e(N_clust))
post PI (1) (3) (11) ("Late × girl × walking around") (_b[1.late#1.girl#c.walking]) (_se[1.late#1.girl#c.walking]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.walking]/_se[1.late#1.girl#c.walking]))) (e(N)) (e(N_clust))
post PI (1) (3) (12) ("Late × girl × untidiness") (_b[1.late#1.girl#c.untidiness]) (_se[1.late#1.girl#c.untidiness]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.untidiness]/_se[1.late#1.girl#c.untidiness]))) (e(N)) (e(N_clust))
post PI (1) (3) (13) ("Late × girl × tardiness") (_b[1.late#1.girl#c.tardines]) (_se[1.late#1.girl#c.tardines]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.tardines]/_se[1.late#1.girl#c.tardines]))) (e(N)) (e(N_clust))
post PI (1) (3) (14) ("Late × girl × teasing") (_b[1.late#1.girl#c.teasing]) (_se[1.late#1.girl#c.teasing]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.teasing]/_se[1.late#1.girl#c.teasing]))) (e(N)) (e(N_clust))

quietly regress z_ws i.late##i.girl##(c.talking c.shouting c.walking c.untidiness c.tardines c.teasing), cluster(token)
post PI (1) (4) (1) ("Late (boys with no misbehavior)") (_b[1.late]) (_se[1.late]) (2*ttail(e(df_r), abs(_b[1.late]/_se[1.late]))) (e(N)) (e(N_clust))
post PI (1) (4) (2) ("Late × girl") (_b[1.late#1.girl]) (_se[1.late#1.girl]) (2*ttail(e(df_r), abs(_b[1.late#1.girl]/_se[1.late#1.girl]))) (e(N)) (e(N_clust))
post PI (1) (4) (3) ("Late × talking out of turn") (_b[1.late#c.talking]) (_se[1.late#c.talking]) (2*ttail(e(df_r), abs(_b[1.late#c.talking]/_se[1.late#c.talking]))) (e(N)) (e(N_clust))
post PI (1) (4) (4) ("Late × shouting") (_b[1.late#c.shouting]) (_se[1.late#c.shouting]) (2*ttail(e(df_r), abs(_b[1.late#c.shouting]/_se[1.late#c.shouting]))) (e(N)) (e(N_clust))
post PI (1) (4) (5) ("Late × walking around") (_b[1.late#c.walking]) (_se[1.late#c.walking]) (2*ttail(e(df_r), abs(_b[1.late#c.walking]/_se[1.late#c.walking]))) (e(N)) (e(N_clust))
post PI (1) (4) (6) ("Late × untidiness") (_b[1.late#c.untidiness]) (_se[1.late#c.untidiness]) (2*ttail(e(df_r), abs(_b[1.late#c.untidiness]/_se[1.late#c.untidiness]))) (e(N)) (e(N_clust))
post PI (1) (4) (7) ("Late × tardiness") (_b[1.late#c.tardines]) (_se[1.late#c.tardines]) (2*ttail(e(df_r), abs(_b[1.late#c.tardines]/_se[1.late#c.tardines]))) (e(N)) (e(N_clust))
post PI (1) (4) (8) ("Late × teasing") (_b[1.late#c.teasing]) (_se[1.late#c.teasing]) (2*ttail(e(df_r), abs(_b[1.late#c.teasing]/_se[1.late#c.teasing]))) (e(N)) (e(N_clust))
post PI (1) (4) (9) ("Late × girl × talking out of turn") (_b[1.late#1.girl#c.talking]) (_se[1.late#1.girl#c.talking]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.talking]/_se[1.late#1.girl#c.talking]))) (e(N)) (e(N_clust))
post PI (1) (4) (10) ("Late × girl × shouting") (_b[1.late#1.girl#c.shouting]) (_se[1.late#1.girl#c.shouting]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.shouting]/_se[1.late#1.girl#c.shouting]))) (e(N)) (e(N_clust))
post PI (1) (4) (11) ("Late × girl × walking around") (_b[1.late#1.girl#c.walking]) (_se[1.late#1.girl#c.walking]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.walking]/_se[1.late#1.girl#c.walking]))) (e(N)) (e(N_clust))
post PI (1) (4) (12) ("Late × girl × untidiness") (_b[1.late#1.girl#c.untidiness]) (_se[1.late#1.girl#c.untidiness]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.untidiness]/_se[1.late#1.girl#c.untidiness]))) (e(N)) (e(N_clust))
post PI (1) (4) (13) ("Late × girl × tardiness") (_b[1.late#1.girl#c.tardines]) (_se[1.late#1.girl#c.tardines]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.tardines]/_se[1.late#1.girl#c.tardines]))) (e(N)) (e(N_clust))
post PI (1) (4) (14) ("Late × girl × teasing") (_b[1.late#1.girl#c.teasing]) (_se[1.late#1.girl#c.teasing]) (2*ttail(e(df_r), abs(_b[1.late#1.girl#c.teasing]/_se[1.late#1.girl#c.teasing]))) (e(N)) (e(N_clust))

postclose PI

*-------------------------------------------------------------------------------
* 4. Table J2: results files and formatted table (coefficient, standard error on the row below)
*-------------------------------------------------------------------------------
use "$EST/Table_J2_coefs.dta", clear
label variable samp "Sample: 1 all teachers"
label variable out  "Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score"
label variable tno  "Term: 1 late, 2 late x girl, 3 to 8 late x behavior, 9 to 14 late x girl x behavior"
label variable term "Term label"
label variable b    "Coefficient (SD of the outcome)"
label variable se   "Standard error clustered by teacher"
label variable p    "Two-sided p-value (t, df = clusters - 1)"
label variable n    "Number of assessments in the model"
label variable ncl  "Number of teachers in the model"
format b se p %8.3f
export delimited using "$EST/Table_J2_coefs.csv", replace
save "$EST/Table_J2_coefs.dta", replace
use "$EST/Table_J2_joint.dta", clear
label variable samp "Sample: 1 all teachers"
label variable out  "Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score"
label variable test "Joint Wald test of the terms with late"
label variable stat "Wald F statistic"
label variable df   "Numerator degrees of freedom"
label variable p    "p-value of the joint test"
format stat p %8.3f
list, noobs clean
export delimited using "$EST/Table_J2_joint.csv", replace
save "$EST/Table_J2_joint.dta", replace

use "$EST/Table_J2_coefs.dta", clear
gen str12 cb = subinstr(string(b, "%5.2f"), "-", "−", .) + cond(p < 0.01, "**", cond(p < 0.05, "*", cond(p < 0.1, "+", "")))
replace cb = subinstr(cb, "−0.00", "0.00", .)
gen str10 cs = "(" + string(se, "%4.2f") + ")"
gen str14 cn = trim(string(n, "%5.0fc")) + " (" + string(ncl, "%1.0f") + ")"
label variable cb "Coefficient with stars"
label variable cs "Standard error in parentheses"
label variable cn "Assessments (teachers)"
keep samp out tno term cb cs cn
tempfile lc
save `lc'
* coefficient rows: coefficient on one row, standard error on the row below
reshape wide cb cs cn, i(samp tno term) j(out)
expand 2
bysort samp tno: gen byte k = _n
gen str60 d1 = cond(k == 1, term, "")
gen str14 d2 = cond(k == 1, cb1, cs1)
gen str14 d3 = cond(k == 1, cb2, cs2)
gen str14 d4 = cond(k == 1, cb3, cs3)
gen str14 d5 = cond(k == 1, cb4, cs4)
gen int so = tno * 10 + k
keep samp so d1-d5
tempfile hc
save `hc'
* joint Wald tests of the interactions with late
use "$EST/Table_J2_joint.dta", clear
gen byte tn = 1 if test == "late x girl terms (7)"
replace tn = 2 if test == "late x behavior terms (6)"
keep if !missing(tn)
gen str14 ps = cond(p < 0.005, "p < 0.01", "p = " + string(p, "%4.2f"))
keep samp out tn ps
reshape wide ps, i(samp tn) j(out)
gen str60 d1 = cond(tn == 1, "Joint test: late × gender terms (7 terms)", "Joint test: late × behavior terms (6 terms)")
gen str14 d2 = ps1
gen str14 d3 = ps2
gen str14 d4 = ps3
gen str14 d5 = ps4
gen int so = 200 + tn
keep samp so d1-d5
tempfile ht
save `ht'
* number of assessments (teachers)
use `lc', clear
keep if tno == 1
keep samp out tno term cn
reshape wide cn, i(samp tno term) j(out)
gen str60 d1 = "Assessments (teachers)"
gen str14 d2 = cn1
gen str14 d3 = cn2
gen str14 d4 = cn3
gen str14 d5 = cn4
gen int so = 300
keep samp so d1-d5
append using `hc'
append using `ht'
label variable d1 "Term"
label variable d2 "Behavior grade: coefficient, then standard error below"
label variable d3 "Behavior score: coefficient, then standard error below"
label variable d4 "Essay grade: coefficient, then standard error below"
label variable d5 "Essay score: coefficient, then standard error below"
label variable so "Row order"
sort samp so
tempfile h11
save `h11'

use `h11', clear
drop samp
set obs `=_N + 1'
replace so = 0 in L
replace d2 = "Behavior grade" in L
replace d3 = "Behavior score" in L
replace d4 = "Essay grade" in L
replace d5 = "Essay score" in L
sort so
drop so
save "$EST/Table_J2_fmt.dta", replace
export delimited using "$EST/Table_J2_fmt.csv", replace

*-------------------------------------------------------------------------------
* 5. Word file with this table
*-------------------------------------------------------------------------------
putdocx begin, font("Times New Roman", 10)
putdocx paragraph
putdocx text ("Table J2. Learning effects: interactions with the late indicator, Equation (2), domain specification"), bold
putdocx table t1 = data(d1 d2 d3 d4 d5), border(all, nil) layout(autofitcontents)
putdocx table t1(1,.), bold border(bottom, single) border(top, single)
putdocx table t1(`=_N',.), border(bottom, single)
putdocx paragraph
putdocx text ("Note: Each outcome is a separate model with all terms of Equation (2), domain specification, interacted with the late indicator (vignette students 4 to 6 versus 1 to 3), all teachers; the table shows the interaction terms only. Late is the difference in the assessment of boys with no described misbehavior between the second three and the first three vignette students. Late × girl shows how the gender gap among students with no described misbehavior differs in the second half. Late × behavior terms show how the behavior penalty among boys differs in the second half; late × girl × behavior terms show how the difference between girls and boys in that penalty differs. Standard errors clustered by teacher in parentheses below the coefficients; ** p < 0.01, * p < 0.05, + p < 0.1. The last rows give the p-values of joint Wald tests and the number of assessments (teachers)."), italic font("Times New Roman", 9)
putdocx save "$TAB/Table_J2.docx", replace

log close
shellout using "$TAB/Table_J2.docx"
