*===============================================================================
* Table_L1.do
* Table L1. Gender gap in grades in the Hungarian grading experiment with in-service teachers
*===============================================================================

* GLOBAL MACROS
if "$ROOT" == "" global ROOT "C:/path/to/SocSci_behavior-penalty"
global DATA "$ROOT/data/Appendix_L_experiment_clean_1v.dta"
global TAB  "$ROOT/output/tables"
global LOGS "$ROOT/logs"
global TMP  "`c(tmpdir)'/Table_L1.log"
global EST  "$ROOT/output/estimates/Table_L1_estimates.dta"

version 19
clear all
set more off
set linesize 120
capture log close _all
log using "$TMP", text replace

*------------------------------------------------------------------------------
* 1. Data and checks
*------------------------------------------------------------------------------
use "$DATA", clear
isid teacher_id test_id
assert inlist(girl, 0, 1) & inlist(roma, 0, 1) & inlist(subject, 0, 1)
assert (subject == 1) == (test_id >= 7)
tabulate girl subject
tabulate roma girl
summarize grade if subject == 0
summarize grade if subject == 1
egen z_grade = std(grade)

*------------------------------------------------------------------------------
* 2. Models. Gender and ethnicity of the fictive name are randomized, so the models include the
*    test fixed effects (each test was graded under different names) and no further controls.
*    Coefficient on girl = grade of girl names minus grade of boy names (negative: boy-favoring).
*------------------------------------------------------------------------------
postfile PE int m double(b se p broma seroma proma bc sec pc bz sez N teach r2) using "$EST", replace

* (1) literacy
regress z_grade girl roma i.test_id if subject == 0, cluster(teacher_id)
scalar bz  = _b[girl]
scalar sez = _se[girl]
regress grade girl roma i.test_id if subject == 0, cluster(teacher_id)
post PE (1) (_b[girl]) (_se[girl]) (2*ttail(e(df_r), abs(_b[girl]/_se[girl]))) (_b[roma]) (_se[roma]) (2*ttail(e(df_r), abs(_b[roma]/_se[roma]))) (_b[_cons]) (_se[_cons]) (2*ttail(e(df_r), abs(_b[_cons]/_se[_cons]))) (bz) (sez) (e(N)) (e(N_clust)) (e(r2))

* (2) mathematics
regress z_grade girl roma i.test_id if subject == 1, cluster(teacher_id)
scalar bz  = _b[girl]
scalar sez = _se[girl]
regress grade girl roma i.test_id if subject == 1, cluster(teacher_id)
post PE (2) (_b[girl]) (_se[girl]) (2*ttail(e(df_r), abs(_b[girl]/_se[girl]))) (_b[roma]) (_se[roma]) (2*ttail(e(df_r), abs(_b[roma]/_se[roma]))) (_b[_cons]) (_se[_cons]) (2*ttail(e(df_r), abs(_b[_cons]/_se[_cons]))) (bz) (sez) (e(N)) (e(N_clust)) (e(r2))
postclose PE

*------------------------------------------------------------------------------
* 3. Strings for the table (stars: ** p<0.01, * p<0.05, + p<0.1; two decimals)
*------------------------------------------------------------------------------
use "$EST", clear
gen str10 v1  = cond(abs(b) < 0.005, "0.00", string(b, "%4.2f")) + cond(p < 0.01, "**", cond(p < 0.05, "*", cond(p < 0.1, "+", "")))
gen str10 v2  = "(" + string(se, "%4.2f") + ")"
gen str10 v3  = cond(p < 0.005, "<0.01", string(p, "%4.2f"))
gen str10 v4  = cond(abs(bz) < 0.005, "0.00", string(bz, "%4.2f")) + cond(p < 0.01, "**", cond(p < 0.05, "*", cond(p < 0.1, "+", "")))
gen str10 v5  = "(" + string(sez, "%4.2f") + ")"
gen str10 v6  = cond(abs(broma) < 0.005, "0.00", string(broma, "%4.2f")) + cond(proma < 0.01, "**", cond(proma < 0.05, "*", cond(proma < 0.1, "+", "")))
gen str10 v7  = "(" + string(seroma, "%4.2f") + ")"
gen str10 v8  = cond(abs(bc) < 0.005, "0.00", string(bc, "%4.2f")) + cond(pc < 0.01, "**", cond(pc < 0.05, "*", cond(pc < 0.1, "+", "")))
gen str10 v9  = "(" + string(sec, "%4.2f") + ")"
gen str10 v10 = "Yes"
gen str10 v11 = string(N, "%9.0fc")
gen str10 v12 = string(teach, "%9.0fc")
gen str10 v13 = string(r2, "%4.2f")
list m v1-v13, noobs abbreviate(12)
keep m v1-v13
reshape long v, i(m) j(r)
reshape wide v, i(r) j(m)
gen str40 lab = ""
replace lab = "Girl (grade points)"          if r == 1
replace lab = "Girl, p-value"                if r == 3
replace lab = "Girl (SD of the grade)"       if r == 4
replace lab = "Roma-sounding name"           if r == 6
replace lab = "Constant"                     if r == 8
replace lab = "Test fixed effects"           if r == 10
replace lab = "Observations"                 if r == 11
replace lab = "Teachers"                     if r == 12
replace lab = "R-squared"                    if r == 13
order lab, before(v1)
drop r
export delimited using "$TAB/Table_L1.csv", replace

*------------------------------------------------------------------------------
* 4. Copy-ready table in Word
*------------------------------------------------------------------------------
putdocx begin, font("Times New Roman", 9)
putdocx paragraph
putdocx text ("Table L1. Gender gap in grades in the Hungarian grading experiment with in-service teachers"), bold
putdocx table t1 = data(lab v1 v2), varnames layout(fixed) width(6in)
putdocx table t1(1, 1) = ("")
putdocx table t1(1, 2) = ("(1) Literacy")
putdocx table t1(1, 3) = ("(2) Mathematics")
putdocx paragraph
putdocx text ("Note: Outcome is the grade from 1 to 5 given by in-service teachers to six tests of real students with randomly assigned fictive names. Girl is the grade given to a girl's name minus the grade given to a boy's name, so a negative value is a boy-favoring gap. The SD row divides the grade by its standard deviation over all 2,478 assessments. Both models include test fixed effects. Robust standard errors, clustered by teacher, in parentheses. ** p < 0.01, * p < 0.05, + p < 0.1. Source: replication data of the experiment in Kisfalusi, Hermann and Keller (2025); the main text of the article reports gender estimates only for all tests pooled."), font("Times New Roman", 8)
putdocx save "$TAB/Table_L1.docx", replace

log close
copy "$TMP" "$LOGS/Table_L1.log", replace
shellout using "$TAB/Table_L1.docx"
