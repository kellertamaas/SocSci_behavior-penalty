*===============================================================================
* Table_K1.do
* Table K1. Figure 2 models, domain specification, without and with essay fixed effects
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
log using "$LOGS/Table_K1.log", text replace

*-------------------------------------------------------------------------------
* 1. Data, gender coding check, outcomes, interaction terms
*-------------------------------------------------------------------------------
use "$DATA/experiment_clean_labeled_3v.dta", clear
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm
assert _N == 2025
assert inrange(essay, 1, 8)

egen z_bg = std(bg)
egen z_bg_score = std(bg_score)

gen byte gX_talking = girl * talking
gen byte gX_shouting = girl * shouting
gen byte gX_walking = girl * walking
gen byte gX_untidiness = girl * untidiness
gen byte gX_tardines = girl * tardines
gen byte gX_teasing = girl * teasing

*-------------------------------------------------------------------------------
* 2. Models: 1 = Behavior grade without essay FE, 2 = Behavior grade with essay FE,
*            3 = Behavior score without essay FE, 4 = Behavior score with essay FE
*    tno: 1 girl (beta1), 2 to 7 behavior terms (beta2), 8 to 13 girl x behavior terms (beta3)
*-------------------------------------------------------------------------------
postfile PE byte mod byte tno str60 term double(b se p) long(n ncl) using "$EST/Table_K1_coefs.dta", replace
postfile PF byte mod double(r2 fF fdf1 fdf2 fp) long(n ncl) using "$EST/Table_K1_fe.dta", replace

* model 1
quietly regress z_bg girl talking shouting walking untidiness tardines teasing gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing, cluster(token)
post PE (1) (1) ("Girl (β1)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r), abs(_b[girl]/_se[girl]))) (e(N)) (e(N_clust))
post PE (1) (2) ("Talking out of turn (β2)") (_b[talking]) (_se[talking]) (2*ttail(e(df_r), abs(_b[talking]/_se[talking]))) (e(N)) (e(N_clust))
post PE (1) (3) ("Shouting out (β2)") (_b[shouting]) (_se[shouting]) (2*ttail(e(df_r), abs(_b[shouting]/_se[shouting]))) (e(N)) (e(N_clust))
post PE (1) (4) ("Walking around (β2)") (_b[walking]) (_se[walking]) (2*ttail(e(df_r), abs(_b[walking]/_se[walking]))) (e(N)) (e(N_clust))
post PE (1) (5) ("Untidiness (β2)") (_b[untidiness]) (_se[untidiness]) (2*ttail(e(df_r), abs(_b[untidiness]/_se[untidiness]))) (e(N)) (e(N_clust))
post PE (1) (6) ("Arriving late (β2)") (_b[tardines]) (_se[tardines]) (2*ttail(e(df_r), abs(_b[tardines]/_se[tardines]))) (e(N)) (e(N_clust))
post PE (1) (7) ("Verbal aggression (β2)") (_b[teasing]) (_se[teasing]) (2*ttail(e(df_r), abs(_b[teasing]/_se[teasing]))) (e(N)) (e(N_clust))
post PE (1) (8) ("Talking out of turn × girl (β3)") (_b[gX_talking]) (_se[gX_talking]) (2*ttail(e(df_r), abs(_b[gX_talking]/_se[gX_talking]))) (e(N)) (e(N_clust))
post PE (1) (9) ("Shouting out × girl (β3)") (_b[gX_shouting]) (_se[gX_shouting]) (2*ttail(e(df_r), abs(_b[gX_shouting]/_se[gX_shouting]))) (e(N)) (e(N_clust))
post PE (1) (10) ("Walking around × girl (β3)") (_b[gX_walking]) (_se[gX_walking]) (2*ttail(e(df_r), abs(_b[gX_walking]/_se[gX_walking]))) (e(N)) (e(N_clust))
post PE (1) (11) ("Untidiness × girl (β3)") (_b[gX_untidiness]) (_se[gX_untidiness]) (2*ttail(e(df_r), abs(_b[gX_untidiness]/_se[gX_untidiness]))) (e(N)) (e(N_clust))
post PE (1) (12) ("Arriving late × girl (β3)") (_b[gX_tardines]) (_se[gX_tardines]) (2*ttail(e(df_r), abs(_b[gX_tardines]/_se[gX_tardines]))) (e(N)) (e(N_clust))
post PE (1) (13) ("Verbal aggression × girl (β3)") (_b[gX_teasing]) (_se[gX_teasing]) (2*ttail(e(df_r), abs(_b[gX_teasing]/_se[gX_teasing]))) (e(N)) (e(N_clust))
post PF (1) (e(r2)) (.) (.) (.) (.) (e(N)) (e(N_clust))

* model 2 (essay FE); joint test of the seven essay dummies
quietly regress z_bg girl talking shouting walking untidiness tardines teasing gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing i.essay, cluster(token)
post PE (2) (1) ("Girl (β1)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r), abs(_b[girl]/_se[girl]))) (e(N)) (e(N_clust))
post PE (2) (2) ("Talking out of turn (β2)") (_b[talking]) (_se[talking]) (2*ttail(e(df_r), abs(_b[talking]/_se[talking]))) (e(N)) (e(N_clust))
post PE (2) (3) ("Shouting out (β2)") (_b[shouting]) (_se[shouting]) (2*ttail(e(df_r), abs(_b[shouting]/_se[shouting]))) (e(N)) (e(N_clust))
post PE (2) (4) ("Walking around (β2)") (_b[walking]) (_se[walking]) (2*ttail(e(df_r), abs(_b[walking]/_se[walking]))) (e(N)) (e(N_clust))
post PE (2) (5) ("Untidiness (β2)") (_b[untidiness]) (_se[untidiness]) (2*ttail(e(df_r), abs(_b[untidiness]/_se[untidiness]))) (e(N)) (e(N_clust))
post PE (2) (6) ("Arriving late (β2)") (_b[tardines]) (_se[tardines]) (2*ttail(e(df_r), abs(_b[tardines]/_se[tardines]))) (e(N)) (e(N_clust))
post PE (2) (7) ("Verbal aggression (β2)") (_b[teasing]) (_se[teasing]) (2*ttail(e(df_r), abs(_b[teasing]/_se[teasing]))) (e(N)) (e(N_clust))
post PE (2) (8) ("Talking out of turn × girl (β3)") (_b[gX_talking]) (_se[gX_talking]) (2*ttail(e(df_r), abs(_b[gX_talking]/_se[gX_talking]))) (e(N)) (e(N_clust))
post PE (2) (9) ("Shouting out × girl (β3)") (_b[gX_shouting]) (_se[gX_shouting]) (2*ttail(e(df_r), abs(_b[gX_shouting]/_se[gX_shouting]))) (e(N)) (e(N_clust))
post PE (2) (10) ("Walking around × girl (β3)") (_b[gX_walking]) (_se[gX_walking]) (2*ttail(e(df_r), abs(_b[gX_walking]/_se[gX_walking]))) (e(N)) (e(N_clust))
post PE (2) (11) ("Untidiness × girl (β3)") (_b[gX_untidiness]) (_se[gX_untidiness]) (2*ttail(e(df_r), abs(_b[gX_untidiness]/_se[gX_untidiness]))) (e(N)) (e(N_clust))
post PE (2) (12) ("Arriving late × girl (β3)") (_b[gX_tardines]) (_se[gX_tardines]) (2*ttail(e(df_r), abs(_b[gX_tardines]/_se[gX_tardines]))) (e(N)) (e(N_clust))
post PE (2) (13) ("Verbal aggression × girl (β3)") (_b[gX_teasing]) (_se[gX_teasing]) (2*ttail(e(df_r), abs(_b[gX_teasing]/_se[gX_teasing]))) (e(N)) (e(N_clust))
quietly testparm i.essay
post PF (2) (e(r2)) (r(F)) (r(df)) (r(df_r)) (r(p)) (e(N)) (e(N_clust))

* model 3
quietly regress z_bg_score girl talking shouting walking untidiness tardines teasing gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing, cluster(token)
post PE (3) (1) ("Girl (β1)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r), abs(_b[girl]/_se[girl]))) (e(N)) (e(N_clust))
post PE (3) (2) ("Talking out of turn (β2)") (_b[talking]) (_se[talking]) (2*ttail(e(df_r), abs(_b[talking]/_se[talking]))) (e(N)) (e(N_clust))
post PE (3) (3) ("Shouting out (β2)") (_b[shouting]) (_se[shouting]) (2*ttail(e(df_r), abs(_b[shouting]/_se[shouting]))) (e(N)) (e(N_clust))
post PE (3) (4) ("Walking around (β2)") (_b[walking]) (_se[walking]) (2*ttail(e(df_r), abs(_b[walking]/_se[walking]))) (e(N)) (e(N_clust))
post PE (3) (5) ("Untidiness (β2)") (_b[untidiness]) (_se[untidiness]) (2*ttail(e(df_r), abs(_b[untidiness]/_se[untidiness]))) (e(N)) (e(N_clust))
post PE (3) (6) ("Arriving late (β2)") (_b[tardines]) (_se[tardines]) (2*ttail(e(df_r), abs(_b[tardines]/_se[tardines]))) (e(N)) (e(N_clust))
post PE (3) (7) ("Verbal aggression (β2)") (_b[teasing]) (_se[teasing]) (2*ttail(e(df_r), abs(_b[teasing]/_se[teasing]))) (e(N)) (e(N_clust))
post PE (3) (8) ("Talking out of turn × girl (β3)") (_b[gX_talking]) (_se[gX_talking]) (2*ttail(e(df_r), abs(_b[gX_talking]/_se[gX_talking]))) (e(N)) (e(N_clust))
post PE (3) (9) ("Shouting out × girl (β3)") (_b[gX_shouting]) (_se[gX_shouting]) (2*ttail(e(df_r), abs(_b[gX_shouting]/_se[gX_shouting]))) (e(N)) (e(N_clust))
post PE (3) (10) ("Walking around × girl (β3)") (_b[gX_walking]) (_se[gX_walking]) (2*ttail(e(df_r), abs(_b[gX_walking]/_se[gX_walking]))) (e(N)) (e(N_clust))
post PE (3) (11) ("Untidiness × girl (β3)") (_b[gX_untidiness]) (_se[gX_untidiness]) (2*ttail(e(df_r), abs(_b[gX_untidiness]/_se[gX_untidiness]))) (e(N)) (e(N_clust))
post PE (3) (12) ("Arriving late × girl (β3)") (_b[gX_tardines]) (_se[gX_tardines]) (2*ttail(e(df_r), abs(_b[gX_tardines]/_se[gX_tardines]))) (e(N)) (e(N_clust))
post PE (3) (13) ("Verbal aggression × girl (β3)") (_b[gX_teasing]) (_se[gX_teasing]) (2*ttail(e(df_r), abs(_b[gX_teasing]/_se[gX_teasing]))) (e(N)) (e(N_clust))
post PF (3) (e(r2)) (.) (.) (.) (.) (e(N)) (e(N_clust))

* model 4 (essay FE)
quietly regress z_bg_score girl talking shouting walking untidiness tardines teasing gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing i.essay, cluster(token)
post PE (4) (1) ("Girl (β1)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r), abs(_b[girl]/_se[girl]))) (e(N)) (e(N_clust))
post PE (4) (2) ("Talking out of turn (β2)") (_b[talking]) (_se[talking]) (2*ttail(e(df_r), abs(_b[talking]/_se[talking]))) (e(N)) (e(N_clust))
post PE (4) (3) ("Shouting out (β2)") (_b[shouting]) (_se[shouting]) (2*ttail(e(df_r), abs(_b[shouting]/_se[shouting]))) (e(N)) (e(N_clust))
post PE (4) (4) ("Walking around (β2)") (_b[walking]) (_se[walking]) (2*ttail(e(df_r), abs(_b[walking]/_se[walking]))) (e(N)) (e(N_clust))
post PE (4) (5) ("Untidiness (β2)") (_b[untidiness]) (_se[untidiness]) (2*ttail(e(df_r), abs(_b[untidiness]/_se[untidiness]))) (e(N)) (e(N_clust))
post PE (4) (6) ("Arriving late (β2)") (_b[tardines]) (_se[tardines]) (2*ttail(e(df_r), abs(_b[tardines]/_se[tardines]))) (e(N)) (e(N_clust))
post PE (4) (7) ("Verbal aggression (β2)") (_b[teasing]) (_se[teasing]) (2*ttail(e(df_r), abs(_b[teasing]/_se[teasing]))) (e(N)) (e(N_clust))
post PE (4) (8) ("Talking out of turn × girl (β3)") (_b[gX_talking]) (_se[gX_talking]) (2*ttail(e(df_r), abs(_b[gX_talking]/_se[gX_talking]))) (e(N)) (e(N_clust))
post PE (4) (9) ("Shouting out × girl (β3)") (_b[gX_shouting]) (_se[gX_shouting]) (2*ttail(e(df_r), abs(_b[gX_shouting]/_se[gX_shouting]))) (e(N)) (e(N_clust))
post PE (4) (10) ("Walking around × girl (β3)") (_b[gX_walking]) (_se[gX_walking]) (2*ttail(e(df_r), abs(_b[gX_walking]/_se[gX_walking]))) (e(N)) (e(N_clust))
post PE (4) (11) ("Untidiness × girl (β3)") (_b[gX_untidiness]) (_se[gX_untidiness]) (2*ttail(e(df_r), abs(_b[gX_untidiness]/_se[gX_untidiness]))) (e(N)) (e(N_clust))
post PE (4) (12) ("Arriving late × girl (β3)") (_b[gX_tardines]) (_se[gX_tardines]) (2*ttail(e(df_r), abs(_b[gX_tardines]/_se[gX_tardines]))) (e(N)) (e(N_clust))
post PE (4) (13) ("Verbal aggression × girl (β3)") (_b[gX_teasing]) (_se[gX_teasing]) (2*ttail(e(df_r), abs(_b[gX_teasing]/_se[gX_teasing]))) (e(N)) (e(N_clust))
quietly testparm i.essay
post PF (4) (e(r2)) (r(F)) (r(df)) (r(df_r)) (r(p)) (e(N)) (e(N_clust))

postclose PE
postclose PF

*-------------------------------------------------------------------------------
* 3. Results file and formatted table (coefficient, standard error on the row below)
*-------------------------------------------------------------------------------
use "$EST/Table_K1_fe.dta", clear
label variable mod "Model: 1 Behavior grade no FE, 2 Behavior grade essay FE, 3 Behavior score no FE, 4 Behavior score essay FE"
label variable r2  "R-squared"
label variable fF  "F test of the seven essay dummies"
label variable fp  "p-value of the joint test of the essay dummies"
save "$EST/Table_K1_fe.dta", replace
export delimited using "$EST/Table_K1_fe.csv", replace

gen str12 cr = string(r2, "%5.3f")
gen str12 cp = cond(mod == 1 | mod == 3, "", cond(fp < 0.01, "< 0.01", string(fp, "%4.2f")))
gen str14 cn = trim(string(n, "%5.0fc")) + " (" + string(ncl, "%1.0f") + ")"
gen str5 cfe = cond(mod == 1 | mod == 3, "No", "Yes")
keep mod cr cp cn cfe
tempfile lf
save `lf'

use "$EST/Table_K1_coefs.dta", clear
label variable mod  "Model: 1 Behavior grade no FE, 2 Behavior grade essay FE, 3 Behavior score no FE, 4 Behavior score essay FE"
label variable tno  "Term: 1 girl, 2 to 7 behavior terms, 8 to 13 girl x behavior terms"
label variable term "Term label"
label variable b    "Coefficient (SD of the outcome)"
label variable se   "Standard error clustered by teacher"
label variable p    "Two-sided p-value (t, df = clusters - 1)"
label variable n    "Number of assessments in the model"
label variable ncl  "Number of teachers in the model"
format b se p %8.3f
export delimited using "$EST/Table_K1_coefs.csv", replace
save "$EST/Table_K1_coefs.dta", replace

gen str12 cb = subinstr(string(b, "%5.2f"), "-", "−", .) + cond(p < 0.01, "**", cond(p < 0.05, "*", cond(p < 0.1, "+", "")))
replace cb = subinstr(cb, "−0.00", "0.00", .)
gen str10 cs = "(" + string(se, "%4.2f") + ")"
keep mod tno term cb cs
reshape wide cb cs, i(tno term) j(mod)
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

* bottom rows: essay FE, joint test, R-squared, assessments (teachers)
use `lf', clear
gen byte one = 1
reshape wide cr cp cn cfe, i(one) j(mod)
gen str60 d1 = "Essay fixed effects"
gen str14 d2 = cfe1
gen str14 d3 = cfe2
gen str14 d4 = cfe3
gen str14 d5 = cfe4
gen int so = 300
tempfile b1
save `b1'
replace d1 = "Joint test of essay dummies, p"
replace d2 = ""
replace d3 = cp2
replace d4 = ""
replace d5 = cp4
replace so = 301
tempfile b2
save `b2'
replace d1 = "R-squared"
replace d2 = cr1
replace d3 = cr2
replace d4 = cr3
replace d5 = cr4
replace so = 302
tempfile b3
save `b3'
replace d1 = "Assessments (teachers)"
replace d2 = cn1
replace d3 = cn2
replace d4 = cn3
replace d5 = cn4
replace so = 303
keep so d1-d5
append using `b1'
append using `b2'
append using `b3'
keep so d1-d5
append using `hc'

* two header rows
set obs `=_N + 2'
replace so = -2 in L
replace d2 = "Behavior grade" in L
replace d4 = "Behavior score" in L
replace so = -1 in `=_N - 1'
replace d2 = "No FE" in `=_N - 1'
replace d3 = "Essay FE" in `=_N - 1'
replace d4 = "No FE" in `=_N - 1'
replace d5 = "Essay FE" in `=_N - 1'
sort so
drop so
label variable d1 "Term"
label variable d2 "Behavior grade, no essay FE: coefficient, then standard error below"
label variable d3 "Behavior grade, essay FE: coefficient, then standard error below"
label variable d4 "Behavior score, no essay FE: coefficient, then standard error below"
label variable d5 "Behavior score, essay FE: coefficient, then standard error below"
save "$EST/Table_K1_fmt.dta", replace
export delimited using "$EST/Table_K1_fmt.csv", replace

*-------------------------------------------------------------------------------
* 4. Word file with this table
*-------------------------------------------------------------------------------
putdocx begin, font("Times New Roman", 10)
putdocx paragraph
putdocx text ("Table K1. Figure 2 models (domain specification) without and with essay fixed effects"), bold
putdocx table t1 = data(d1 d2 d3 d4 d5), border(all, nil) layout(autofitcontents)
putdocx table t1(1,.), bold
putdocx table t1(2,.), bold border(bottom, single)
putdocx table t1(1,.), border(top, single)
putdocx table t1(`=_N',.), border(bottom, single)
putdocx paragraph
putdocx text ("Note: Each outcome is a separate model with all terms of Equation (2), domain specification, estimated without and with essay fixed effects (seven dummies for the eight essays). Girl is the gender gap among well-behaved students (β1); the behavior terms are the penalties among boys (β2); the girl × terms show how the penalty among girls differs from boys (β3). Coefficients in standard deviations of the outcome. Standard errors clustered by teacher in parentheses below the coefficients; ** p < 0.01, * p < 0.05, + p < 0.1. The joint test is an F test that the seven essay dummies are zero. The last row gives the number of assessments (teachers)."), italic font("Times New Roman", 9)
putdocx save "$TAB/Table_K1.docx", replace

log close
shellout using "$TAB/Table_K1.docx"
