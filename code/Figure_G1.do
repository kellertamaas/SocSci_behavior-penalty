*===============================================================================
* Figure_G1.do
* Figures G1 and G2. Gender gap in the essay grade and score and its variation with teacher characteristics and perceptions
*===============================================================================

* GLOBAL MACROS
if "$ROOT" == "" global ROOT "C:/path/to/SocSci_behavior-penalty"
global DATA "$ROOT/data"
global FIG  "$ROOT/output/figures"
global EST  "$ROOT/output/estimates"
global LOGS "$ROOT/logs"
global NCL  368

version 19
clear all
set more off
set linesize 120

foreach d in logs output output/figures output/tables output/estimates {
    capture mkdir "$ROOT/`d'"
}


capture log close _all
log using "$LOGS/Figure_G1.log", text replace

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

scalar KMUL = invt($NCL-1, 0.975) + invt($NCL-1, 0.80)

*-------------------------------------------------------------------------------
* 3. Baseline gap and eight separate models per outcome, results collected with postfile
*    out = 1: essay grade (z_wg); out = 2: essay score (z_ws); ord = 0: baseline gap
*-------------------------------------------------------------------------------
postfile PF byte out byte ord str70 term double(b se lo hi p mde n ncl) using "$EST/Figure_G1_post.dta", replace

regress z_wg girl, cluster(token)
post PF (1) (0) ("Baseline gender gap (girls − boys)") (_b[girl]) (_se[girl]) (_b[girl]-invttail(e(df_r),0.025)*_se[girl]) (_b[girl]+invttail(e(df_r),0.025)*_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (KMUL*_se[girl]) (e(N)) (e(N_clust))
regress z_wg girl m_fem g_fem, cluster(token)
post PF (1) (1) ("Girl × female teacher (yes = 1)") (_b[g_fem]) (_se[g_fem]) (_b[g_fem]-invttail(e(df_r),0.025)*_se[g_fem]) (_b[g_fem]+invttail(e(df_r),0.025)*_se[g_fem]) (2*ttail(e(df_r),abs(_b[g_fem]/_se[g_fem]))) (KMUL*_se[g_fem]) (e(N)) (e(N_clust))
regress z_wg girl m_age g_age, cluster(token)
post PF (1) (2) ("Girl × teacher age (10 years)") (_b[g_age]) (_se[g_age]) (_b[g_age]-invttail(e(df_r),0.025)*_se[g_age]) (_b[g_age]+invttail(e(df_r),0.025)*_se[g_age]) (2*ttail(e(df_r),abs(_b[g_age]/_se[g_age]))) (KMUL*_se[g_age]) (e(N)) (e(N_clust))
regress z_wg girl m_exp g_exp, cluster(token)
post PF (1) (3) ("Girl × teaching experience (10 years)") (_b[g_exp]) (_se[g_exp]) (_b[g_exp]-invttail(e(df_r),0.025)*_se[g_exp]) (_b[g_exp]+invttail(e(df_r),0.025)*_se[g_exp]) (2*ttail(e(df_r),abs(_b[g_exp]/_se[g_exp]))) (KMUL*_se[g_exp]) (e(N)) (e(N_clust))
regress z_wg girl m_edu g_edu, cluster(token)
post PF (1) (4) ("Girl × master's degree or higher (yes = 1)") (_b[g_edu]) (_se[g_edu]) (_b[g_edu]-invttail(e(df_r),0.025)*_se[g_edu]) (_b[g_edu]+invttail(e(df_r),0.025)*_se[g_edu]) (2*ttail(e(df_r),abs(_b[g_edu]/_se[g_edu]))) (KMUL*_se[g_edu]) (e(N)) (e(N_clust))
regress z_wg girl m_pb g_pb, cluster(token)
post PF (1) (5) ("Girl × perceived % of boys misbehaving (10 points)") (_b[g_pb]) (_se[g_pb]) (_b[g_pb]-invttail(e(df_r),0.025)*_se[g_pb]) (_b[g_pb]+invttail(e(df_r),0.025)*_se[g_pb]) (2*ttail(e(df_r),abs(_b[g_pb]/_se[g_pb]))) (KMUL*_se[g_pb]) (e(N)) (e(N_clust))
regress z_wg girl m_pg g_pg, cluster(token)
post PF (1) (6) ("Girl × perceived % of girls misbehaving (10 points)") (_b[g_pg]) (_se[g_pg]) (_b[g_pg]-invttail(e(df_r),0.025)*_se[g_pg]) (_b[g_pg]+invttail(e(df_r),0.025)*_se[g_pg]) (2*ttail(e(df_r),abs(_b[g_pg]/_se[g_pg]))) (KMUL*_se[g_pg]) (e(N)) (e(N_clust))
regress z_wg girl m_dpg g_dpg, cluster(token)
post PF (1) (7) ("Girl × perceived % of girls minus boys misbehaving (10 points)") (_b[g_dpg]) (_se[g_dpg]) (_b[g_dpg]-invttail(e(df_r),0.025)*_se[g_dpg]) (_b[g_dpg]+invttail(e(df_r),0.025)*_se[g_dpg]) (2*ttail(e(df_r),abs(_b[g_dpg]/_se[g_dpg]))) (KMUL*_se[g_dpg]) (e(N)) (e(N_clust))
regress z_wg girl m_g23 g_g23, cluster(token)
post PF (1) (8) ("Girl × more girls than boys among the 3 best-behaved (yes = 1)") (_b[g_g23]) (_se[g_g23]) (_b[g_g23]-invttail(e(df_r),0.025)*_se[g_g23]) (_b[g_g23]+invttail(e(df_r),0.025)*_se[g_g23]) (2*ttail(e(df_r),abs(_b[g_g23]/_se[g_g23]))) (KMUL*_se[g_g23]) (e(N)) (e(N_clust))

regress z_ws girl, cluster(token)
post PF (2) (0) ("Baseline gender gap (girls − boys)") (_b[girl]) (_se[girl]) (_b[girl]-invttail(e(df_r),0.025)*_se[girl]) (_b[girl]+invttail(e(df_r),0.025)*_se[girl]) (2*ttail(e(df_r),abs(_b[girl]/_se[girl]))) (KMUL*_se[girl]) (e(N)) (e(N_clust))
regress z_ws girl m_fem g_fem, cluster(token)
post PF (2) (1) ("Girl × female teacher (yes = 1)") (_b[g_fem]) (_se[g_fem]) (_b[g_fem]-invttail(e(df_r),0.025)*_se[g_fem]) (_b[g_fem]+invttail(e(df_r),0.025)*_se[g_fem]) (2*ttail(e(df_r),abs(_b[g_fem]/_se[g_fem]))) (KMUL*_se[g_fem]) (e(N)) (e(N_clust))
regress z_ws girl m_age g_age, cluster(token)
post PF (2) (2) ("Girl × teacher age (10 years)") (_b[g_age]) (_se[g_age]) (_b[g_age]-invttail(e(df_r),0.025)*_se[g_age]) (_b[g_age]+invttail(e(df_r),0.025)*_se[g_age]) (2*ttail(e(df_r),abs(_b[g_age]/_se[g_age]))) (KMUL*_se[g_age]) (e(N)) (e(N_clust))
regress z_ws girl m_exp g_exp, cluster(token)
post PF (2) (3) ("Girl × teaching experience (10 years)") (_b[g_exp]) (_se[g_exp]) (_b[g_exp]-invttail(e(df_r),0.025)*_se[g_exp]) (_b[g_exp]+invttail(e(df_r),0.025)*_se[g_exp]) (2*ttail(e(df_r),abs(_b[g_exp]/_se[g_exp]))) (KMUL*_se[g_exp]) (e(N)) (e(N_clust))
regress z_ws girl m_edu g_edu, cluster(token)
post PF (2) (4) ("Girl × master's degree or higher (yes = 1)") (_b[g_edu]) (_se[g_edu]) (_b[g_edu]-invttail(e(df_r),0.025)*_se[g_edu]) (_b[g_edu]+invttail(e(df_r),0.025)*_se[g_edu]) (2*ttail(e(df_r),abs(_b[g_edu]/_se[g_edu]))) (KMUL*_se[g_edu]) (e(N)) (e(N_clust))
regress z_ws girl m_pb g_pb, cluster(token)
post PF (2) (5) ("Girl × perceived % of boys misbehaving (10 points)") (_b[g_pb]) (_se[g_pb]) (_b[g_pb]-invttail(e(df_r),0.025)*_se[g_pb]) (_b[g_pb]+invttail(e(df_r),0.025)*_se[g_pb]) (2*ttail(e(df_r),abs(_b[g_pb]/_se[g_pb]))) (KMUL*_se[g_pb]) (e(N)) (e(N_clust))
regress z_ws girl m_pg g_pg, cluster(token)
post PF (2) (6) ("Girl × perceived % of girls misbehaving (10 points)") (_b[g_pg]) (_se[g_pg]) (_b[g_pg]-invttail(e(df_r),0.025)*_se[g_pg]) (_b[g_pg]+invttail(e(df_r),0.025)*_se[g_pg]) (2*ttail(e(df_r),abs(_b[g_pg]/_se[g_pg]))) (KMUL*_se[g_pg]) (e(N)) (e(N_clust))
regress z_ws girl m_dpg g_dpg, cluster(token)
post PF (2) (7) ("Girl × perceived % of girls minus boys misbehaving (10 points)") (_b[g_dpg]) (_se[g_dpg]) (_b[g_dpg]-invttail(e(df_r),0.025)*_se[g_dpg]) (_b[g_dpg]+invttail(e(df_r),0.025)*_se[g_dpg]) (2*ttail(e(df_r),abs(_b[g_dpg]/_se[g_dpg]))) (KMUL*_se[g_dpg]) (e(N)) (e(N_clust))
regress z_ws girl m_g23 g_g23, cluster(token)
post PF (2) (8) ("Girl × more girls than boys among the 3 best-behaved (yes = 1)") (_b[g_g23]) (_se[g_g23]) (_b[g_g23]-invttail(e(df_r),0.025)*_se[g_g23]) (_b[g_g23]+invttail(e(df_r),0.025)*_se[g_g23]) (2*ttail(e(df_r),abs(_b[g_g23]/_se[g_g23]))) (KMUL*_se[g_g23]) (e(N)) (e(N_clust))
postclose PF

*-------------------------------------------------------------------------------
* 4. Holm correction over the eight interactions (baseline gap excluded), by outcome
*-------------------------------------------------------------------------------
use "$EST/Figure_G1_post.dta", clear
gen byte fam = ord >= 1
bysort out fam (p): gen long k = _n if fam == 1
gen double p_holm = min(1, p*(8 - k + 1)) if fam == 1
bysort out fam (p): replace p_holm = max(p_holm[_n-1], p_holm) if fam == 1 & _n > 1
drop k fam
sort out ord
format b se lo hi p mde p_holm %7.3f
list out ord term b se p p_holm mde n ncl, noobs clean
export delimited using "$EST/Figure_G1_post.csv", replace
save "$EST/Figure_G1_post.dta", replace

*-------------------------------------------------------------------------------
* 5. Figures: baseline gap (row 1) and the eight interaction coefficients (rows 3 to 10)
*-------------------------------------------------------------------------------
gen double y = cond(ord == 0, 1, ord + 2)
gen str12 c_string = subinstr(string(b, "%5.2f"), "-", "−", .)
replace c_string = "0.00" if c_string == "−0.00"
replace c_string = c_string + cond(p < 0.01, "**", cond(p < 0.05, "*", cond(p < 0.1, "+", "")))
assert mde < 0.5   // every MDE band starts inside the x-axis range
gen double lo_lo = -0.5
gen double lo_hi = -mde
gen double hi_lo = mde
gen double hi_hi = 0.5
tempfile pl
save `pl'

* Figure G1: essay grade
keep if out == 1
twoway ///
    (rbar lo_lo lo_hi y, horizontal barwidth(0.7) color("gs13%40") lcolor(none)) ///
    (rbar hi_lo hi_hi y, horizontal barwidth(0.7) color("gs13%40") lcolor(none)) ///
    (rcap hi lo y, horizontal lcolor("black") lwidth(medthin)) ///
    (scatter y b, msymbol(square) mcolor("black") mlabel(c_string) mlabpos(12) mlabcolor(black) mlabsize(small)) ///
    , ylabel(1 "Baseline gender gap (girls − boys)" 3 "Girl × female teacher (yes = 1)" 4 "Girl × teacher age (10 years)" 5 "Girl × teaching experience (10 years)" 6 "Girl × master's degree or higher (yes = 1)" 7 "Girl × perceived % of boys misbehaving (10 points)" 8 "Girl × perceived % of girls misbehaving (10 points)" 9 "Girl × perceived % of girls minus boys misbehaving (10 points)" 10 "Girl × more girls than boys among the 3 best-behaved (yes = 1)", angle(0) labsize(small) grid glwidth(vthin) glcolor(gs14)) ///
    yscale(reverse range(0.5 10.5)) ytitle("") yline(2, lcolor(gs10) lwidth(thin)) ///
    xscale(range(-0.5 0.5)) xlabel(-0.5(0.25)0.5, format(%4.2f) labsize(small) grid glwidth(vthin) glcolor(gs14)) ///
    xline(0, lpattern(dash) lcolor(red)) ///
    xtitle("Essay grade (SD). Top row: gender gap (girls − boys)." "Other rows: change in the gap per unit of the moderator", size(small)) ///
    legend(order(4 "Coefficient" 3 "95% confidence interval" 1 "Beyond MDE at 80% power") rows(1) size(2.9) symxsize(*0.5) pos(6) span region(lcolor(none))) ///
    text(0 -0.02 "{&larr} More boy-favoring", size(vsmall) placement(w)) ///
    text(0 0.02 "More girl-favoring {&rarr}", size(vsmall) placement(e)) ///
    note("** p < 0.01, * p < 0.05, + p < 0.1", size(vsmall)) graphregion(color(white)) xsize(12) ysize(7)
graph export "$FIG/Figure_G1.png", replace width(2400)

* Figure G2: essay score
use `pl', clear
keep if out == 2
twoway ///
    (rbar lo_lo lo_hi y, horizontal barwidth(0.7) color("gs13%40") lcolor(none)) ///
    (rbar hi_lo hi_hi y, horizontal barwidth(0.7) color("gs13%40") lcolor(none)) ///
    (rcap hi lo y, horizontal lcolor("black") lwidth(medthin)) ///
    (scatter y b, msymbol(square) mcolor("black") mlabel(c_string) mlabpos(12) mlabcolor(black) mlabsize(small)) ///
    , ylabel(1 "Baseline gender gap (girls − boys)" 3 "Girl × female teacher (yes = 1)" 4 "Girl × teacher age (10 years)" 5 "Girl × teaching experience (10 years)" 6 "Girl × master's degree or higher (yes = 1)" 7 "Girl × perceived % of boys misbehaving (10 points)" 8 "Girl × perceived % of girls misbehaving (10 points)" 9 "Girl × perceived % of girls minus boys misbehaving (10 points)" 10 "Girl × more girls than boys among the 3 best-behaved (yes = 1)", angle(0) labsize(small) grid glwidth(vthin) glcolor(gs14)) ///
    yscale(reverse range(0.5 10.5)) ytitle("") yline(2, lcolor(gs10) lwidth(thin)) ///
    xscale(range(-0.5 0.5)) xlabel(-0.5(0.25)0.5, format(%4.2f) labsize(small) grid glwidth(vthin) glcolor(gs14)) ///
    xline(0, lpattern(dash) lcolor(red)) ///
    xtitle("Essay score (SD). Top row: gender gap (girls − boys)." "Other rows: change in the gap per unit of the moderator", size(small)) ///
    legend(order(4 "Coefficient" 3 "95% confidence interval" 1 "Beyond MDE at 80% power") rows(1) size(2.9) symxsize(*0.5) pos(6) span region(lcolor(none))) ///
    text(0 -0.02 "{&larr} More boy-favoring", size(vsmall) placement(w)) ///
    text(0 0.02 "More girl-favoring {&rarr}", size(vsmall) placement(e)) ///
    note("** p < 0.01, * p < 0.05, + p < 0.1", size(vsmall)) graphregion(color(white)) xsize(12) ysize(7)
graph export "$FIG/Figure_G2.png", replace width(2400)

log close
shellout using "$FIG/Figure_G1.png"
