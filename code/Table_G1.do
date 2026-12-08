*===============================================================================
* Table_G1.do
* Table G1. Gender gap in the essay evaluation and teacher characteristics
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
log using "$LOGS/Appendix_G_Table_G1.log", text replace

*-------------------------------------------------------------------------------
* 1. Data, gender coding check, outcome
*-------------------------------------------------------------------------------
use "$DATA/experiment_clean_labeled_3v.dta", clear
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm
assert _N == 2025
egen z_wg = std(wg)             // essay grade (1 to 5), standardized
egen z_ws = std(wg_score)       // essay score (0 to 100), standardized

*-------------------------------------------------------------------------------
* 2. Moderators
*-------------------------------------------------------------------------------
replace t_edu = . if t_edu == 9
gen byte master = (t_edu == 2) if !missing(t_edu)
gen double pb = (100*n_boy_talking/T15_1 + 100*n_boy_shouting/T15_1 + 100*n_boy_walking/T15_1 + 100*n_boy_untidiness/T15_1 + 100*n_boy_tardines/T15_1 + 100*n_boy_teasing/T15_1)/6
gen double pg = (100*n_girl_talking/T15_2 + 100*n_girl_shouting/T15_2 + 100*n_girl_walking/T15_2 + 100*n_girl_untidiness/T15_2 + 100*n_girl_tardines/T15_2 + 100*n_girl_teasing/T15_2)/6

gen double dpg = pg - pb
gen byte girls23 = (y_jo_lany >= 2) if !missing(y_jo_lany)   // 0, 1 girls = 0 (more boys among the 3 best-behaved); 2, 3 girls = 1 (more girls)
assert y_jo_lany + y_jo_fiu == 3 if !missing(y_jo_lany, y_jo_fiu)

gen byte cc = !missing(wg_score, t_female, t_age, t_exp, master, pb, pg, girls23)
bysort token: gen byte first = _n == 1
quietly count if first & cc
scalar NT = r(N)
quietly count if cc
scalar NA = r(N)
di as text "Teachers: " NT "  assessments: " NA
keep if cc == 1

* centered at the teacher-level mean; age, experience and perceived shares in 10-unit steps
quietly summarize t_female if first
gen double m_fem = t_female - r(mean)
quietly summarize t_age if first
gen double m_age = (t_age - r(mean)) / 10
quietly summarize t_exp if first
gen double m_exp = (t_exp - r(mean)) / 10
quietly summarize master if first
gen double m_edu = master - r(mean)
quietly summarize pb if first
gen double m_pb = (pb - r(mean)) / 10
quietly summarize pg if first
gen double m_pg = (pg - r(mean)) / 10
quietly summarize dpg if first
gen double m_dpg = (dpg - r(mean)) / 10
quietly summarize girls23 if first
gen double m_g23 = girls23 - r(mean)
gen double g_fem = girl * m_fem
gen double g_age = girl * m_age
gen double g_exp = girl * m_exp
gen double g_edu = girl * m_edu
gen double g_pb  = girl * m_pb
gen double g_pg  = girl * m_pg
gen double g_dpg = girl * m_dpg
gen double g_g23 = girl * m_g23

label var girl  "Girl (gender gap at the average teacher)"
label var m_fem "Female teacher"
label var m_age "Teacher age (per 10 years)"
label var m_exp "Teaching experience (per 10 years)"
label var m_edu "Master's degree or higher"
label var m_pb  "Perceived % of boys misbehaving (per 10 points)"
label var m_pg  "Perceived % of girls misbehaving (per 10 points)"
label var g_fem "Girl x female teacher"
label var g_age "Girl x age"
label var g_exp "Girl x experience"
label var g_edu "Girl x master's degree or higher"
label var g_pb  "Girl x perceived % of boys misbehaving"
label var g_pg  "Girl x perceived % of girls misbehaving"
label var m_dpg "Perceived % of girls minus % of boys misbehaving (per 10 points)"
label var m_g23 "More girls than boys among the 3 best-behaved"
label var g_dpg "Girl x perceived % girls minus % boys misbehaving"
label var g_g23 "Girl x more girls among the 3 best-behaved"

*-------------------------------------------------------------------------------
* Table G1: outcome z_wg; baseline model and eight separate models with one interaction each
*-------------------------------------------------------------------------------
postfile PC byte out byte mod str70 mname double(b_g se_g p_g b_m se_m p_m b_i se_i p_i) long(n ncl) using "$EST/Appendix_G_Table_G1_post.dta", replace
regress z_wg girl, cluster(token)
post PC (1) (0) ("No moderator (baseline gender gap)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (.) (.) (.) (.) (.) (.) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G1.doc", replace word dec(3) ctitle("(0) Baseline gap") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G1.doc", replace word dec(3) ctitle("(0) Baseline gap") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_wg girl m_fem g_fem, cluster(token)
post PC (1) (1) ("Female teacher (yes = 1)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_fem]) (_se[m_fem]) (2*ttail(e(df_r),abs(_b[m_fem]/_se[m_fem]))) (_b[g_fem]) (_se[g_fem]) (2*ttail(e(df_r),abs(_b[g_fem]/_se[g_fem]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(1) Female teacher") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(1) Female teacher") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_wg girl m_age g_age, cluster(token)
post PC (1) (2) ("Teacher age (per 10 years)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_age]) (_se[m_age]) (2*ttail(e(df_r),abs(_b[m_age]/_se[m_age]))) (_b[g_age]) (_se[g_age]) (2*ttail(e(df_r),abs(_b[g_age]/_se[g_age]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(2) Age") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(2) Age") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_wg girl m_exp g_exp, cluster(token)
post PC (1) (3) ("Teaching experience (per 10 years)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_exp]) (_se[m_exp]) (2*ttail(e(df_r),abs(_b[m_exp]/_se[m_exp]))) (_b[g_exp]) (_se[g_exp]) (2*ttail(e(df_r),abs(_b[g_exp]/_se[g_exp]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(3) Experience") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(3) Experience") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_wg girl m_edu g_edu, cluster(token)
post PC (1) (4) ("Master’s degree or higher (yes = 1)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_edu]) (_se[m_edu]) (2*ttail(e(df_r),abs(_b[m_edu]/_se[m_edu]))) (_b[g_edu]) (_se[g_edu]) (2*ttail(e(df_r),abs(_b[g_edu]/_se[g_edu]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(4) Education") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(4) Education") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_wg girl m_pb g_pb, cluster(token)
post PC (1) (5) ("Perceived % of boys misbehaving (per 10 points)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_pb]) (_se[m_pb]) (2*ttail(e(df_r),abs(_b[m_pb]/_se[m_pb]))) (_b[g_pb]) (_se[g_pb]) (2*ttail(e(df_r),abs(_b[g_pb]/_se[g_pb]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(5) Perceived boys") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(5) Perceived boys") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_wg girl m_pg g_pg, cluster(token)
post PC (1) (6) ("Perceived % of girls misbehaving (per 10 points)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_pg]) (_se[m_pg]) (2*ttail(e(df_r),abs(_b[m_pg]/_se[m_pg]))) (_b[g_pg]) (_se[g_pg]) (2*ttail(e(df_r),abs(_b[g_pg]/_se[g_pg]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(6) Perceived girls") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(6) Perceived girls") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_wg girl m_dpg g_dpg, cluster(token)
post PC (1) (7) ("Perceived % of girls minus boys misbehaving (per 10 points)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_dpg]) (_se[m_dpg]) (2*ttail(e(df_r),abs(_b[m_dpg]/_se[m_dpg]))) (_b[g_dpg]) (_se[g_dpg]) (2*ttail(e(df_r),abs(_b[g_dpg]/_se[g_dpg]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(7) Girls minus boys") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(7) Girls minus boys") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_wg girl m_g23 g_g23, cluster(token)
post PC (1) (8) ("More girls than boys among the 3 best-behaved (yes = 1)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_g23]) (_se[m_g23]) (2*ttail(e(df_r),abs(_b[m_g23]/_se[m_g23]))) (_b[g_g23]) (_se[g_g23]) (2*ttail(e(df_r),abs(_b[g_g23]/_se[g_g23]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(8) Best-behaved") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G1.doc", append word dec(3) ctitle("(8) Best-behaved") label addstat(Teachers, e(N_clust))
}
sleep 6000

*-------------------------------------------------------------------------------
* Table G2: outcome z_ws; baseline model and eight separate models with one interaction each
*-------------------------------------------------------------------------------
regress z_ws girl, cluster(token)
post PC (2) (0) ("No moderator (baseline gender gap)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (.) (.) (.) (.) (.) (.) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G2.doc", replace word dec(3) ctitle("(0) Baseline gap") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G2.doc", replace word dec(3) ctitle("(0) Baseline gap") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_ws girl m_fem g_fem, cluster(token)
post PC (2) (1) ("Female teacher (yes = 1)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_fem]) (_se[m_fem]) (2*ttail(e(df_r),abs(_b[m_fem]/_se[m_fem]))) (_b[g_fem]) (_se[g_fem]) (2*ttail(e(df_r),abs(_b[g_fem]/_se[g_fem]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(1) Female teacher") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(1) Female teacher") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_ws girl m_age g_age, cluster(token)
post PC (2) (2) ("Teacher age (per 10 years)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_age]) (_se[m_age]) (2*ttail(e(df_r),abs(_b[m_age]/_se[m_age]))) (_b[g_age]) (_se[g_age]) (2*ttail(e(df_r),abs(_b[g_age]/_se[g_age]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(2) Age") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(2) Age") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_ws girl m_exp g_exp, cluster(token)
post PC (2) (3) ("Teaching experience (per 10 years)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_exp]) (_se[m_exp]) (2*ttail(e(df_r),abs(_b[m_exp]/_se[m_exp]))) (_b[g_exp]) (_se[g_exp]) (2*ttail(e(df_r),abs(_b[g_exp]/_se[g_exp]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(3) Experience") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(3) Experience") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_ws girl m_edu g_edu, cluster(token)
post PC (2) (4) ("Master’s degree or higher (yes = 1)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_edu]) (_se[m_edu]) (2*ttail(e(df_r),abs(_b[m_edu]/_se[m_edu]))) (_b[g_edu]) (_se[g_edu]) (2*ttail(e(df_r),abs(_b[g_edu]/_se[g_edu]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(4) Education") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(4) Education") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_ws girl m_pb g_pb, cluster(token)
post PC (2) (5) ("Perceived % of boys misbehaving (per 10 points)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_pb]) (_se[m_pb]) (2*ttail(e(df_r),abs(_b[m_pb]/_se[m_pb]))) (_b[g_pb]) (_se[g_pb]) (2*ttail(e(df_r),abs(_b[g_pb]/_se[g_pb]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(5) Perceived boys") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(5) Perceived boys") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_ws girl m_pg g_pg, cluster(token)
post PC (2) (6) ("Perceived % of girls misbehaving (per 10 points)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_pg]) (_se[m_pg]) (2*ttail(e(df_r),abs(_b[m_pg]/_se[m_pg]))) (_b[g_pg]) (_se[g_pg]) (2*ttail(e(df_r),abs(_b[g_pg]/_se[g_pg]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(6) Perceived girls") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(6) Perceived girls") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_ws girl m_dpg g_dpg, cluster(token)
post PC (2) (7) ("Perceived % of girls minus boys misbehaving (per 10 points)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_dpg]) (_se[m_dpg]) (2*ttail(e(df_r),abs(_b[m_dpg]/_se[m_dpg]))) (_b[g_dpg]) (_se[g_dpg]) (2*ttail(e(df_r),abs(_b[g_dpg]/_se[g_dpg]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(7) Girls minus boys") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(7) Girls minus boys") label addstat(Teachers, e(N_clust))
}
sleep 6000
regress z_ws girl m_g23 g_g23, cluster(token)
post PC (2) (8) ("More girls than boys among the 3 best-behaved (yes = 1)") (_b[girl]) (_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (_b[m_g23]) (_se[m_g23]) (2*ttail(e(df_r),abs(_b[m_g23]/_se[m_g23]))) (_b[g_g23]) (_se[g_g23]) (2*ttail(e(df_r),abs(_b[g_g23]/_se[g_g23]))) (e(N)) (e(N_clust))
capture outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(8) Best-behaved") label addstat(Teachers, e(N_clust))
if _rc {
    sleep 10000   // file still locked by another program: wait and try once more
    outreg2 using "$TAB/Table_G2.doc", append word dec(3) ctitle("(8) Best-behaved") label addstat(Teachers, e(N_clust))
}
sleep 6000

postclose PC

*-------------------------------------------------------------------------------
* Copy-ready Word table (putdocx): one panel per outcome; one row per model
* cell = coefficient (SE) with stars; girl = gap at the average teacher; Girl x M = change in the gap per unit of M
*-------------------------------------------------------------------------------
use "$EST/Appendix_G_Table_G1_post.dta", clear
gen str22 c_g = subinstr(string(b_g, "%5.2f"), "-", "−", .) + cond(p_g < 0.01, "**", cond(p_g < 0.05, "*", cond(p_g < 0.1, "+", ""))) + " (" + string(se_g, "%4.2f") + ")"
gen str22 c_m = cond(mod == 0, "", subinstr(string(b_m, "%5.2f"), "-", "−", .) + cond(p_m < 0.01, "**", cond(p_m < 0.05, "*", cond(p_m < 0.1, "+", ""))) + " (" + string(se_m, "%4.2f") + ")")
gen str22 c_i = cond(mod == 0, "", subinstr(string(b_i, "%5.2f"), "-", "−", .) + cond(p_i < 0.01, "**", cond(p_i < 0.05, "*", cond(p_i < 0.1, "+", ""))) + " (" + string(se_i, "%4.2f") + ")")
keep out mod mname c_g c_m c_i n ncl
sort out mod
tempfile tp
save `tp'

putdocx begin, font("Times New Roman", 10)
putdocx paragraph
putdocx text ("Table G1. Gender gap in the essay evaluation and teacher characteristics: baseline gap and eight separate models with one interaction each"), bold
putdocx paragraph
putdocx text ("Each row is a separate OLS model with the standardized outcome, girl, one moderator M (centered at its sample mean) and girl × M. Girl is the gender gap (girls − boys) at the average teacher; girl × M is the change in the gap per unit of M. Standard errors clustered by teacher in parentheses. ** p < 0.01, * p < 0.05, + p < 0.1."), font("Times New Roman", 9)

use `tp', clear
keep if out == 1
quietly summarize n
local NN : display %5.0fc r(max)
quietly summarize ncl
local NC = r(max)
keep mname c_g c_m c_i
set obs 10
replace mname = "Model (moderator M)" in 10
replace c_g = "Girl (gap at the average teacher)" in 10
replace c_m = "Moderator M" in 10
replace c_i = "Girl × M" in 10
gen byte so = _n
replace so = 0 in 10
sort so
putdocx paragraph
putdocx text ("Panel A. Essay grade (1 to 5), standardized"), bold
putdocx table g1 = data(mname c_g c_m c_i), border(all, nil) layout(autofitcontents)
putdocx table g1(1,.), bold border(bottom, single) border(top, single)
putdocx table g1(10,.), border(bottom, single)
putdocx paragraph
putdocx text ("Assessments: `NN'; teachers: `NC'."), italic font("Times New Roman", 9)

use `tp', clear
keep if out == 2
quietly summarize n
local NN : display %5.0fc r(max)
quietly summarize ncl
local NC = r(max)
keep mname c_g c_m c_i
set obs 10
replace mname = "Model (moderator M)" in 10
replace c_g = "Girl (gap at the average teacher)" in 10
replace c_m = "Moderator M" in 10
replace c_i = "Girl × M" in 10
gen byte so = _n
replace so = 0 in 10
sort so
putdocx paragraph
putdocx text ("Panel B. Essay score (0 to 100), standardized"), bold
putdocx table g2 = data(mname c_g c_m c_i), border(all, nil) layout(autofitcontents)
putdocx table g2(1,.), bold border(bottom, single) border(top, single)
putdocx table g2(10,.), border(bottom, single)
putdocx paragraph
putdocx text ("Assessments: `NN'; teachers: `NC'."), italic font("Times New Roman", 9)

putdocx save "$TAB/Table_G1_copyready.docx", replace

log close
shellout using "$TAB/Table_G1_copyready.docx"
