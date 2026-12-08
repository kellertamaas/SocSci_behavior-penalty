*===============================================================================
* Table_I4.do
* Table I4. Behavior score (Figure 2), domain specification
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
log using "$LOGS/Table_I4.log", text replace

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
* 2. Equation (2), behavior score, domain specification; samp 1 all teachers, 2 completers, 3 leavers
*    tno: 0 girl (beta1), 1 to 6 behavior terms (beta2), 7 to 12 girl x behavior terms (beta3)
*-------------------------------------------------------------------------------
postfile PF byte out byte spec byte samp byte tno str50 term double(b se p lo hi) long(n ncl) using "$EST/Table_I4_coefs.dta", replace

quietly regress z_bgs girl talking shouting walking untidiness tardines teasing gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing , cluster(token)
post PF (2) (1) (1) (0) ("Girl (β1: gap among well-behaved students)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[girl]-invttail(e(df_r),0.025)*_se[girl]) (_b[girl]+invttail(e(df_r),0.025)*_se[girl]) (e(N)) (e(N_clust))
post PF (2) (1) (1) (1) ("Talking out of turn (β2)") (_b[talking]) (_se[talking]) (2*ttail(e(df_r),abs(_b[talking]/_se[talking]))) (_b[talking]-invttail(e(df_r),0.025)*_se[talking]) (_b[talking]+invttail(e(df_r),0.025)*_se[talking]) (e(N)) (e(N_clust))
post PF (2) (1) (1) (2) ("Shouting (β2)") (_b[shouting]) (_se[shouting]) (2*ttail(e(df_r),abs(_b[shouting]/_se[shouting]))) (_b[shouting]-invttail(e(df_r),0.025)*_se[shouting]) (_b[shouting]+invttail(e(df_r),0.025)*_se[shouting]) (e(N)) (e(N_clust))
post PF (2) (1) (1) (3) ("Walking around (β2)") (_b[walking]) (_se[walking]) (2*ttail(e(df_r),abs(_b[walking]/_se[walking]))) (_b[walking]-invttail(e(df_r),0.025)*_se[walking]) (_b[walking]+invttail(e(df_r),0.025)*_se[walking]) (e(N)) (e(N_clust))
post PF (2) (1) (1) (4) ("Untidiness (β2)") (_b[untidiness]) (_se[untidiness]) (2*ttail(e(df_r),abs(_b[untidiness]/_se[untidiness]))) (_b[untidiness]-invttail(e(df_r),0.025)*_se[untidiness]) (_b[untidiness]+invttail(e(df_r),0.025)*_se[untidiness]) (e(N)) (e(N_clust))
post PF (2) (1) (1) (5) ("Tardiness (β2)") (_b[tardines]) (_se[tardines]) (2*ttail(e(df_r),abs(_b[tardines]/_se[tardines]))) (_b[tardines]-invttail(e(df_r),0.025)*_se[tardines]) (_b[tardines]+invttail(e(df_r),0.025)*_se[tardines]) (e(N)) (e(N_clust))
post PF (2) (1) (1) (6) ("Teasing (β2)") (_b[teasing]) (_se[teasing]) (2*ttail(e(df_r),abs(_b[teasing]/_se[teasing]))) (_b[teasing]-invttail(e(df_r),0.025)*_se[teasing]) (_b[teasing]+invttail(e(df_r),0.025)*_se[teasing]) (e(N)) (e(N_clust))
post PF (2) (1) (1) (7) ("Girl × talking out of turn (β3)") (_b[gX_talking]) (_se[gX_talking]) (2*ttail(e(df_r),abs(_b[gX_talking]/_se[gX_talking]))) (_b[gX_talking]-invttail(e(df_r),0.025)*_se[gX_talking]) (_b[gX_talking]+invttail(e(df_r),0.025)*_se[gX_talking]) (e(N)) (e(N_clust))
post PF (2) (1) (1) (8) ("Girl × shouting (β3)") (_b[gX_shouting]) (_se[gX_shouting]) (2*ttail(e(df_r),abs(_b[gX_shouting]/_se[gX_shouting]))) (_b[gX_shouting]-invttail(e(df_r),0.025)*_se[gX_shouting]) (_b[gX_shouting]+invttail(e(df_r),0.025)*_se[gX_shouting]) (e(N)) (e(N_clust))
post PF (2) (1) (1) (9) ("Girl × walking around (β3)") (_b[gX_walking]) (_se[gX_walking]) (2*ttail(e(df_r),abs(_b[gX_walking]/_se[gX_walking]))) (_b[gX_walking]-invttail(e(df_r),0.025)*_se[gX_walking]) (_b[gX_walking]+invttail(e(df_r),0.025)*_se[gX_walking]) (e(N)) (e(N_clust))
post PF (2) (1) (1) (10) ("Girl × untidiness (β3)") (_b[gX_untidiness]) (_se[gX_untidiness]) (2*ttail(e(df_r),abs(_b[gX_untidiness]/_se[gX_untidiness]))) (_b[gX_untidiness]-invttail(e(df_r),0.025)*_se[gX_untidiness]) (_b[gX_untidiness]+invttail(e(df_r),0.025)*_se[gX_untidiness]) (e(N)) (e(N_clust))
post PF (2) (1) (1) (11) ("Girl × tardiness (β3)") (_b[gX_tardines]) (_se[gX_tardines]) (2*ttail(e(df_r),abs(_b[gX_tardines]/_se[gX_tardines]))) (_b[gX_tardines]-invttail(e(df_r),0.025)*_se[gX_tardines]) (_b[gX_tardines]+invttail(e(df_r),0.025)*_se[gX_tardines]) (e(N)) (e(N_clust))
post PF (2) (1) (1) (12) ("Girl × teasing (β3)") (_b[gX_teasing]) (_se[gX_teasing]) (2*ttail(e(df_r),abs(_b[gX_teasing]/_se[gX_teasing]))) (_b[gX_teasing]-invttail(e(df_r),0.025)*_se[gX_teasing]) (_b[gX_teasing]+invttail(e(df_r),0.025)*_se[gX_teasing]) (e(N)) (e(N_clust))

quietly regress z_bgs girl talking shouting walking untidiness tardines teasing gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing if leaver == 0, cluster(token)
post PF (2) (1) (2) (0) ("Girl (β1: gap among well-behaved students)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[girl]-invttail(e(df_r),0.025)*_se[girl]) (_b[girl]+invttail(e(df_r),0.025)*_se[girl]) (e(N)) (e(N_clust))
post PF (2) (1) (2) (1) ("Talking out of turn (β2)") (_b[talking]) (_se[talking]) (2*ttail(e(df_r),abs(_b[talking]/_se[talking]))) (_b[talking]-invttail(e(df_r),0.025)*_se[talking]) (_b[talking]+invttail(e(df_r),0.025)*_se[talking]) (e(N)) (e(N_clust))
post PF (2) (1) (2) (2) ("Shouting (β2)") (_b[shouting]) (_se[shouting]) (2*ttail(e(df_r),abs(_b[shouting]/_se[shouting]))) (_b[shouting]-invttail(e(df_r),0.025)*_se[shouting]) (_b[shouting]+invttail(e(df_r),0.025)*_se[shouting]) (e(N)) (e(N_clust))
post PF (2) (1) (2) (3) ("Walking around (β2)") (_b[walking]) (_se[walking]) (2*ttail(e(df_r),abs(_b[walking]/_se[walking]))) (_b[walking]-invttail(e(df_r),0.025)*_se[walking]) (_b[walking]+invttail(e(df_r),0.025)*_se[walking]) (e(N)) (e(N_clust))
post PF (2) (1) (2) (4) ("Untidiness (β2)") (_b[untidiness]) (_se[untidiness]) (2*ttail(e(df_r),abs(_b[untidiness]/_se[untidiness]))) (_b[untidiness]-invttail(e(df_r),0.025)*_se[untidiness]) (_b[untidiness]+invttail(e(df_r),0.025)*_se[untidiness]) (e(N)) (e(N_clust))
post PF (2) (1) (2) (5) ("Tardiness (β2)") (_b[tardines]) (_se[tardines]) (2*ttail(e(df_r),abs(_b[tardines]/_se[tardines]))) (_b[tardines]-invttail(e(df_r),0.025)*_se[tardines]) (_b[tardines]+invttail(e(df_r),0.025)*_se[tardines]) (e(N)) (e(N_clust))
post PF (2) (1) (2) (6) ("Teasing (β2)") (_b[teasing]) (_se[teasing]) (2*ttail(e(df_r),abs(_b[teasing]/_se[teasing]))) (_b[teasing]-invttail(e(df_r),0.025)*_se[teasing]) (_b[teasing]+invttail(e(df_r),0.025)*_se[teasing]) (e(N)) (e(N_clust))
post PF (2) (1) (2) (7) ("Girl × talking out of turn (β3)") (_b[gX_talking]) (_se[gX_talking]) (2*ttail(e(df_r),abs(_b[gX_talking]/_se[gX_talking]))) (_b[gX_talking]-invttail(e(df_r),0.025)*_se[gX_talking]) (_b[gX_talking]+invttail(e(df_r),0.025)*_se[gX_talking]) (e(N)) (e(N_clust))
post PF (2) (1) (2) (8) ("Girl × shouting (β3)") (_b[gX_shouting]) (_se[gX_shouting]) (2*ttail(e(df_r),abs(_b[gX_shouting]/_se[gX_shouting]))) (_b[gX_shouting]-invttail(e(df_r),0.025)*_se[gX_shouting]) (_b[gX_shouting]+invttail(e(df_r),0.025)*_se[gX_shouting]) (e(N)) (e(N_clust))
post PF (2) (1) (2) (9) ("Girl × walking around (β3)") (_b[gX_walking]) (_se[gX_walking]) (2*ttail(e(df_r),abs(_b[gX_walking]/_se[gX_walking]))) (_b[gX_walking]-invttail(e(df_r),0.025)*_se[gX_walking]) (_b[gX_walking]+invttail(e(df_r),0.025)*_se[gX_walking]) (e(N)) (e(N_clust))
post PF (2) (1) (2) (10) ("Girl × untidiness (β3)") (_b[gX_untidiness]) (_se[gX_untidiness]) (2*ttail(e(df_r),abs(_b[gX_untidiness]/_se[gX_untidiness]))) (_b[gX_untidiness]-invttail(e(df_r),0.025)*_se[gX_untidiness]) (_b[gX_untidiness]+invttail(e(df_r),0.025)*_se[gX_untidiness]) (e(N)) (e(N_clust))
post PF (2) (1) (2) (11) ("Girl × tardiness (β3)") (_b[gX_tardines]) (_se[gX_tardines]) (2*ttail(e(df_r),abs(_b[gX_tardines]/_se[gX_tardines]))) (_b[gX_tardines]-invttail(e(df_r),0.025)*_se[gX_tardines]) (_b[gX_tardines]+invttail(e(df_r),0.025)*_se[gX_tardines]) (e(N)) (e(N_clust))
post PF (2) (1) (2) (12) ("Girl × teasing (β3)") (_b[gX_teasing]) (_se[gX_teasing]) (2*ttail(e(df_r),abs(_b[gX_teasing]/_se[gX_teasing]))) (_b[gX_teasing]-invttail(e(df_r),0.025)*_se[gX_teasing]) (_b[gX_teasing]+invttail(e(df_r),0.025)*_se[gX_teasing]) (e(N)) (e(N_clust))

quietly regress z_bgs girl talking shouting walking untidiness tardines teasing gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing if leaver == 1, cluster(token)
post PF (2) (1) (3) (0) ("Girl (β1: gap among well-behaved students)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[girl]-invttail(e(df_r),0.025)*_se[girl]) (_b[girl]+invttail(e(df_r),0.025)*_se[girl]) (e(N)) (e(N_clust))
post PF (2) (1) (3) (1) ("Talking out of turn (β2)") (_b[talking]) (_se[talking]) (2*ttail(e(df_r),abs(_b[talking]/_se[talking]))) (_b[talking]-invttail(e(df_r),0.025)*_se[talking]) (_b[talking]+invttail(e(df_r),0.025)*_se[talking]) (e(N)) (e(N_clust))
post PF (2) (1) (3) (2) ("Shouting (β2)") (_b[shouting]) (_se[shouting]) (2*ttail(e(df_r),abs(_b[shouting]/_se[shouting]))) (_b[shouting]-invttail(e(df_r),0.025)*_se[shouting]) (_b[shouting]+invttail(e(df_r),0.025)*_se[shouting]) (e(N)) (e(N_clust))
post PF (2) (1) (3) (3) ("Walking around (β2)") (_b[walking]) (_se[walking]) (2*ttail(e(df_r),abs(_b[walking]/_se[walking]))) (_b[walking]-invttail(e(df_r),0.025)*_se[walking]) (_b[walking]+invttail(e(df_r),0.025)*_se[walking]) (e(N)) (e(N_clust))
post PF (2) (1) (3) (4) ("Untidiness (β2)") (_b[untidiness]) (_se[untidiness]) (2*ttail(e(df_r),abs(_b[untidiness]/_se[untidiness]))) (_b[untidiness]-invttail(e(df_r),0.025)*_se[untidiness]) (_b[untidiness]+invttail(e(df_r),0.025)*_se[untidiness]) (e(N)) (e(N_clust))
post PF (2) (1) (3) (5) ("Tardiness (β2)") (_b[tardines]) (_se[tardines]) (2*ttail(e(df_r),abs(_b[tardines]/_se[tardines]))) (_b[tardines]-invttail(e(df_r),0.025)*_se[tardines]) (_b[tardines]+invttail(e(df_r),0.025)*_se[tardines]) (e(N)) (e(N_clust))
post PF (2) (1) (3) (6) ("Teasing (β2)") (_b[teasing]) (_se[teasing]) (2*ttail(e(df_r),abs(_b[teasing]/_se[teasing]))) (_b[teasing]-invttail(e(df_r),0.025)*_se[teasing]) (_b[teasing]+invttail(e(df_r),0.025)*_se[teasing]) (e(N)) (e(N_clust))
post PF (2) (1) (3) (7) ("Girl × talking out of turn (β3)") (_b[gX_talking]) (_se[gX_talking]) (2*ttail(e(df_r),abs(_b[gX_talking]/_se[gX_talking]))) (_b[gX_talking]-invttail(e(df_r),0.025)*_se[gX_talking]) (_b[gX_talking]+invttail(e(df_r),0.025)*_se[gX_talking]) (e(N)) (e(N_clust))
post PF (2) (1) (3) (8) ("Girl × shouting (β3)") (_b[gX_shouting]) (_se[gX_shouting]) (2*ttail(e(df_r),abs(_b[gX_shouting]/_se[gX_shouting]))) (_b[gX_shouting]-invttail(e(df_r),0.025)*_se[gX_shouting]) (_b[gX_shouting]+invttail(e(df_r),0.025)*_se[gX_shouting]) (e(N)) (e(N_clust))
post PF (2) (1) (3) (9) ("Girl × walking around (β3)") (_b[gX_walking]) (_se[gX_walking]) (2*ttail(e(df_r),abs(_b[gX_walking]/_se[gX_walking]))) (_b[gX_walking]-invttail(e(df_r),0.025)*_se[gX_walking]) (_b[gX_walking]+invttail(e(df_r),0.025)*_se[gX_walking]) (e(N)) (e(N_clust))
post PF (2) (1) (3) (10) ("Girl × untidiness (β3)") (_b[gX_untidiness]) (_se[gX_untidiness]) (2*ttail(e(df_r),abs(_b[gX_untidiness]/_se[gX_untidiness]))) (_b[gX_untidiness]-invttail(e(df_r),0.025)*_se[gX_untidiness]) (_b[gX_untidiness]+invttail(e(df_r),0.025)*_se[gX_untidiness]) (e(N)) (e(N_clust))
post PF (2) (1) (3) (11) ("Girl × tardiness (β3)") (_b[gX_tardines]) (_se[gX_tardines]) (2*ttail(e(df_r),abs(_b[gX_tardines]/_se[gX_tardines]))) (_b[gX_tardines]-invttail(e(df_r),0.025)*_se[gX_tardines]) (_b[gX_tardines]+invttail(e(df_r),0.025)*_se[gX_tardines]) (e(N)) (e(N_clust))
post PF (2) (1) (3) (12) ("Girl × teasing (β3)") (_b[gX_teasing]) (_se[gX_teasing]) (2*ttail(e(df_r),abs(_b[gX_teasing]/_se[gX_teasing]))) (_b[gX_teasing]-invttail(e(df_r),0.025)*_se[gX_teasing]) (_b[gX_teasing]+invttail(e(df_r),0.025)*_se[gX_teasing]) (e(N)) (e(N_clust))

postclose PF

* joint test: do completers and leavers differ in any coefficient? (all terms interacted with leaver)
postfile PT byte out byte spec double(F df p) using "$EST/Table_I4_joint.dta", replace

quietly regress z_bgs i.leaver##i.girl##(c.talking c.shouting c.walking c.untidiness c.tardines c.teasing), cluster(token)
scalar FJ = .
scalar DJ = .
scalar PJ = .
capture testparm 1.leaver 1.leaver#1.girl 1.leaver#c.talking 1.leaver#c.shouting 1.leaver#c.walking 1.leaver#c.untidiness 1.leaver#c.tardines 1.leaver#c.teasing 1.leaver#1.girl#c.talking 1.leaver#1.girl#c.shouting 1.leaver#1.girl#c.walking 1.leaver#1.girl#c.untidiness 1.leaver#1.girl#c.tardines 1.leaver#1.girl#c.teasing
if _rc == 0 {
    scalar FJ = r(F)
    scalar DJ = r(df)
    scalar PJ = r(p)
}
post PT (2) (1) (FJ) (DJ) (PJ)

postclose PT

*-------------------------------------------------------------------------------
* 3. Table I4: results file, difference completers - leavers, coefficient with the standard error on the row below
*-------------------------------------------------------------------------------
use "$EST/Table_I4_coefs.dta", clear
gen byte omit = (se == 0 | missing(se))
label variable omit "Coefficient not estimable: term dropped or standard error zero (1 = yes)"
label variable out  "Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score"
label variable spec "Specification: 1 domain, 2 frequency"
label variable samp "Sample: 1 all teachers, 2 completers, 3 leavers"
label variable tno  "Term number: 0 girl (beta1), 1 to 6 behavior terms (beta2), 7 to 12 girl x behavior terms (beta3)"
label variable term "Term label"
label variable b    "Coefficient (SD of the outcome)"
label variable se   "Standard error clustered by teacher"
label variable p    "Two-sided p-value (t, df = clusters - 1)"
label variable lo   "Lower limit of the 95% confidence interval"
label variable hi   "Upper limit of the 95% confidence interval"
label variable n    "Number of assessments in the model"
label variable ncl  "Number of teachers in the model"
replace b = . if omit
replace se = . if omit
replace p = . if omit
replace lo = . if omit
replace hi = . if omit
format b se p lo hi %8.3f
export delimited using "$EST/Table_I4_coefs.csv", replace
save "$EST/Table_I4_coefs.dta", replace

use "$EST/Table_I4_joint.dta", clear
label variable out "Outcome: 1 behavior grade, 2 behavior score, 3 essay grade, 4 essay score"
label variable spec "Specification: 1 domain, 2 frequency"
label variable F  "Wald F: all coefficients equal in completers and leavers"
label variable df "Numerator degrees of freedom"
label variable p  "p-value of the joint test"
format F p %8.3f
list, noobs clean
export delimited using "$EST/Table_I4_joint.csv", replace
save "$EST/Table_I4_joint.dta", replace
local jp = cond(missing(p[1]), "not estimable", cond(p[1] < 0.005, "p < 0.01", "p = " + string(p[1], "%4.2f")))
local jf = string(F[1], "%4.2f")

* coefficient on one row, standard error on the row below
use "$EST/Table_I4_coefs.dta", clear
gen str12 cb = cond(omit == 1, "omitted", subinstr(string(b, "%5.2f"), "-", "−", .) + cond(p < 0.01, "**", cond(p < 0.05, "*", cond(p < 0.1, "+", ""))))
gen str10 cs = cond(omit == 1, "", "(" + string(se, "%4.2f") + ")")
keep out spec samp tno term b se p n ncl cb cs omit
reshape wide b se p n ncl cb cs omit, i(out spec tno term) j(samp)
gen double dif = b2 - b3
gen double dse = sqrt(se2^2 + se3^2)
gen double dz = dif / dse
gen double dp = 2 * (1 - normal(abs(dz)))
gen str12 cdb = cond(missing(dif), "", subinstr(string(dif, "%5.2f"), "-", "−", .) + cond(dp < 0.01, "**", cond(dp < 0.05, "*", cond(dp < 0.1, "+", ""))))
gen str10 cds = cond(missing(dif), "", "(" + string(dse, "%4.2f") + ")")
replace cb1 = subinstr(cb1, "−0.00", "0.00", .)
replace cb2 = subinstr(cb2, "−0.00", "0.00", .)
replace cb3 = subinstr(cb3, "−0.00", "0.00", .)
replace cdb = subinstr(cdb, "−0.00", "0.00", .)
label variable cb1 "All teachers: coefficient with stars"
label variable cs1 "All teachers: standard error in parentheses"
label variable cb2 "Completers: coefficient with stars"
label variable cs2 "Completers: standard error in parentheses"
label variable cb3 "Leavers: coefficient with stars"
label variable cs3 "Leavers: standard error in parentheses"
label variable dif "Completers minus leavers"
label variable dse "Standard error of the difference (independent samples)"
label variable dz  "z statistic of the difference"
label variable dp  "Two-sided p-value of the difference"
label variable cdb "Difference with stars"
label variable cds "Standard error of the difference in parentheses"
sort out spec tno
quietly summarize n1 if tno == 0
local N1 = trim(string(r(max), "%5.0fc"))
quietly summarize n2 if tno == 0
local N2 = trim(string(r(max), "%5.0fc"))
quietly summarize n3 if tno == 0
local N3 = trim(string(r(max), "%5.0fc"))
quietly summarize ncl3 if tno == 0
local C3 = r(max)
keep tno term cb1 cs1 cb2 cs2 cb3 cs3 cdb cds
expand 2
bysort tno: gen byte k = _n
gen str60 d1 = cond(k == 1, term, "")
gen str12 d2 = cond(k == 1, cb1, cs1)
gen str12 d3 = cond(k == 1, cb2, cs2)
gen str12 d4 = cond(k == 1, cb3, cs3)
gen str12 d5 = cond(k == 1, cdb, cds)
gen str120 nt = "Assessments: all teachers, `N1'; completers, `N2'; leavers, `N3' (`C3' teachers)."
sort tno k
gen int so = _n
keep so d1-d5 nt
set obs `=_N + 1'
replace so = 0 in L
replace d2 = "All teachers (368)" in L
replace d3 = "Completers (318)" in L
replace d4 = "Leavers (50)" in L
replace d5 = "Completers − leavers" in L
replace nt = nt[1] in L
sort so
drop so
label variable d1 "Term"
label variable d2 "All teachers: coefficient, then standard error below"
label variable d3 "Completers: coefficient, then standard error below"
label variable d4 "Leavers: coefficient, then standard error below"
label variable d5 "Completers - leavers: difference, then standard error below"
label variable nt "Table note: number of assessments and teachers"
save "$EST/Table_I4_fmt.dta", replace
export delimited using "$EST/Table_I4_fmt.csv", replace

*-------------------------------------------------------------------------------
* 4. Word file with this table
*-------------------------------------------------------------------------------
local nt = nt[1]
putdocx begin, font("Times New Roman", 10)
putdocx paragraph
putdocx text ("Table I4. Behavior score (Figure 2), domain specification"), bold
putdocx table t1 = data(d1 d2 d3 d4 d5), border(all, nil) layout(autofitcontents)
putdocx table t1(1,.), bold border(bottom, single) border(top, single)
putdocx table t1(`=_N',.), border(bottom, single)
putdocx paragraph
putdocx text ("`nt'"), italic font("Times New Roman", 9)
putdocx paragraph
putdocx text ("Note: Equation (2); the standard error clustered by teacher is in parentheses below each coefficient. The last column is the difference between completers and leavers, with the standard error of the difference below it (z-test for independent samples). ** p < 0.01, * p < 0.05, + p < 0.1. β1 is the gender gap with no misbehavior, β2 the behavior terms and β3 the gender-by-behavior terms. Joint test that all coefficients are equal in completers and leavers: F = `jf', `jp'."), italic font("Times New Roman", 9)
putdocx save "$TAB/Table_I4.docx", replace

log close
shellout using "$TAB/Table_I4.docx"
