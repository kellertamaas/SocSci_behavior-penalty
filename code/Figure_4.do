*===============================================================================
* Figure_4.do
* Figure 4. Double standards in essay grades: gender stereotypes and the behavior penalty
*===============================================================================

* GLOBAL MACROS
if "$ROOT" == "" global ROOT "C:/path/to/SocSci_behavior-penalty"
global DATA "$ROOT/data"
global FIG  "$ROOT/output/figures"
global EST  "$ROOT/output/estimates"
global LOGS "$ROOT/logs"

version 19
clear all
set more off
set linesize 120

foreach d in logs output output/figures output/tables output/estimates {
    capture mkdir "$ROOT/`d'"
}
cd "$EST"


capture log close f4
log using "$LOGS/Figure_4.log", text replace name(f4)

*===============================================================================
* SECTION 1. Gender coding, standardized essay grade
*===============================================================================
use "$DATA/experiment_clean_labeled_3v.dta", clear
* check: girl = 1 for a girl name
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm
egen z_wg = std(wg)

postfile PM int j str5 who double(est lo hi) using Figure_4_marks, replace
postfile PL double x str5 who double(est lo hi) using Figure_4_lines, replace

*===============================================================================
* SECTION 2. Frequency specification: markers
*===============================================================================
capture drop nb_*
quietly tab nb, ge(nb_)
capture drop gnb_*
foreach v of varlist nb_2-nb_7 {
    quietly gen byte gnb_`v' = girl * `v'
}
regress z_wg girl nb_2 nb_3 nb_4 nb_5 nb_6 nb_7 gnb_nb_2 gnb_nb_3 gnb_nb_4 gnb_nb_5 gnb_nb_6 gnb_nb_7, cluster(token)

* gap at 0 misbehaviors: b1
quietly lincom girl
post PM (0) ("gap") (r(estimate)) (r(lb)) (r(ub))
post PM (0) ("boys") (0) (0) (0)
post PM (0) ("girls") (0) (0) (0)
quietly lincom girl + gnb_nb_2
post PM (1) ("gap") (r(estimate)) (r(lb)) (r(ub))
quietly lincom nb_2
post PM (1) ("boys") (r(estimate)) (r(lb)) (r(ub))
quietly lincom nb_2 + gnb_nb_2
post PM (1) ("girls") (r(estimate)) (r(lb)) (r(ub))
quietly lincom girl + gnb_nb_3
post PM (2) ("gap") (r(estimate)) (r(lb)) (r(ub))
quietly lincom nb_3
post PM (2) ("boys") (r(estimate)) (r(lb)) (r(ub))
quietly lincom nb_3 + gnb_nb_3
post PM (2) ("girls") (r(estimate)) (r(lb)) (r(ub))
quietly lincom girl + gnb_nb_4
post PM (3) ("gap") (r(estimate)) (r(lb)) (r(ub))
quietly lincom nb_4
post PM (3) ("boys") (r(estimate)) (r(lb)) (r(ub))
quietly lincom nb_4 + gnb_nb_4
post PM (3) ("girls") (r(estimate)) (r(lb)) (r(ub))
quietly lincom girl + gnb_nb_5
post PM (4) ("gap") (r(estimate)) (r(lb)) (r(ub))
quietly lincom nb_5
post PM (4) ("boys") (r(estimate)) (r(lb)) (r(ub))
quietly lincom nb_5 + gnb_nb_5
post PM (4) ("girls") (r(estimate)) (r(lb)) (r(ub))
quietly lincom girl + gnb_nb_6
post PM (5) ("gap") (r(estimate)) (r(lb)) (r(ub))
quietly lincom nb_6
post PM (5) ("boys") (r(estimate)) (r(lb)) (r(ub))
quietly lincom nb_6 + gnb_nb_6
post PM (5) ("girls") (r(estimate)) (r(lb)) (r(ub))
quietly lincom girl + gnb_nb_7
post PM (6) ("gap") (r(estimate)) (r(lb)) (r(ub))
quietly lincom nb_7
post PM (6) ("boys") (r(estimate)) (r(lb)) (r(ub))
quietly lincom nb_7 + gnb_nb_7
post PM (6) ("girls") (r(estimate)) (r(lb)) (r(ub))
postclose PM

*===============================================================================
* SECTION 3. Linear-count specification: lines on a grid of 0.25 misbehaviors
*===============================================================================
gen nbc = nb
assert inrange(nbc, 0, 6)
gen gnbc = girl*nbc
regress z_wg girl nbc gnbc, cluster(token)
scalar B1L = _b[girl]
scalar B2L = _b[nbc]
scalar B3L = _b[gnbc]

forvalues k = 0/24 {
    local xx = `k'/4
    if `k' == 0 {
        post PL (0) ("boys") (0) (0) (0)
        post PL (0) ("girls") (0) (0) (0)
    }
    else {
        quietly lincom `xx'*nbc
        post PL (`xx') ("boys") (r(estimate)) (r(lb)) (r(ub))
        quietly lincom `xx'*nbc + `xx'*gnbc
        post PL (`xx') ("girls") (r(estimate)) (r(lb)) (r(ub))
    }
    quietly lincom girl + `xx'*gnbc
    post PL (`xx') ("gap") (r(estimate)) (r(lb)) (r(ub))
}
postclose PL

* identity check: gap = girls line minus boys line in the model with the common reference
* (girls: (b2 + b3) N, boys: - b1 + b2 N relative to well-behaved girls) at N = 3
assert reldif(B1L + 3*B3L, (B2L + B3L)*3 - (-B1L + B2L*3)) < 1e-10
* number of misbehaviors at which the gap changes sign
di as result "gap changes sign at N = " -B1L/B3L
* gap at the endpoints and the penalty difference at 6
di as result "gap at 0: " B1L "   gap at 6: " B1L + 6*B3L "   boys b2: " B2L "   girls b2+b3: " B2L + B3L

*===============================================================================
* SECTION 4. Figure
*===============================================================================
use Figure_4_lines, clear
reshape wide est lo hi, i(x) j(who) string
save Figure_4_lines, replace
use Figure_4_marks, clear
reshape wide est lo hi, i(j) j(who) string
save Figure_4_marks, replace
use Figure_4_lines, clear
append using Figure_4_marks

* arrow end points in panel A at 5.6 misbehaviors
scalar A5b = B2L*5.6
scalar A5g = (B2L + B3L)*5.6

* Panel A: behavior penalty by gender, own baseline
twoway ///
    (rarea loboys hiboys x if x < ., color("navy%15") lwidth(none)) ///
    (rarea logirls higirls x if x < ., color("cranberry%15") lwidth(none)) ///
    (rcap loboys hiboys j, lcolor("navy%45") lwidth(thin) msize(small)) ///
    (rcap logirls higirls j, lcolor("cranberry%45") lwidth(thin) msize(small)) ///
    (line estboys x, lcolor("navy") lwidth(thick)) ///
    (line estgirls x, lcolor("cranberry") lwidth(thick)) ///
    (scatter estboys j, msymbol(diamond) mcolor("navy") msize(medium)) ///
    (scatter estgirls j, msymbol(triangle) mcolor("cranberry") msize(medium)) ///
    (pcarrowi `=A5b' 5.6 `=A5g' 5.6, lcolor(black) mcolor(black) lwidth(medthick) msize(large)), ///
    yline(0, lcolor(red) lwidth(thin) lpattern(dash)) ///
    xlabel(0 `" "0" "well-behaved" "' 1 "1" 2 "2" 3 "3" 4 "4" 5 "5" 6 `" "6" "misbehaved" "', labsize(small)) ///
    ylabel(-0.6(0.2)0.4, format(%3.1f) angle(0) labsize(small) nogrid) ///
    yscale(range(-0.65 0.45)) xscale(range(-0.3 6.5)) ///
    ytitle("Essay grade relative to own well-behaved group, SD", size(small)) ///
    xtitle("Number of misbehaviors described in the vignette", size(small)) ///
    title("{bf:A. Behavior penalty by gender}", size(medium)) ///
    legend(order(5 "Boys, linear model" 6 "Girls, linear model" 7 "Boys, by count [{&beta}{sub:2}]" 8 "Girls, by count [{&beta}{sub:2} + {&beta}{sub:3}]" 3 "95% confidence interval, by count") ///
        cols(2) size(vsmall) position(6) symxsize(5) region(lcolor(none))) ///
    graphregion(color(white) margin(l=2 r=2 t=2 b=2)) plotregion(margin(small)) ysize(5) xsize(6) name(PA, replace)

* Panel B: gender gap (girls minus boys)
twoway ///
    (rarea logap higap x if x < ., color("gs12%50") lwidth(none)) ///
    (rcap logap higap j, lcolor("black%50") lwidth(thin) msize(small)) ///
    (line estgap x, lcolor("black") lwidth(thick)) ///
    (scatter estgap j, msymbol(square) mcolor("black") msize(medium)) ///
    (pcarrowi 0.04 -0.35 0.28 -0.35, lcolor(cranberry) mcolor(cranberry) lwidth(medthick) msize(large)) ///
    (pcarrowi -0.04 -0.35 -0.28 -0.35, lcolor(navy) mcolor(navy) lwidth(medthick) msize(large)), ///
    yline(0, lcolor(red) lwidth(thin) lpattern(dash)) ///
    xlabel(0 `" "0" "well-behaved" "' 1 "1" 2 "2" 3 "3" 4 "4" 5 "5" 6 `" "6" "misbehaved" "', labsize(small)) ///
    ylabel(-0.6(0.2)0.4, format(%3.1f) angle(0) labsize(small) nogrid) ///
    yscale(range(-0.65 0.45)) xscale(range(-0.9 6.5)) ///
    ytitle("Gender gap in essay grade (girls minus boys), SD", size(small)) ///
    xtitle("Number of misbehaviors described in the vignette", size(small)) ///
    title("{bf:B. Gender gap}", size(medium)) ///
    text(0.30 -0.25 "Girl-favoring gap", size(vsmall) placement(e)) ///
    text(-0.30 -0.25 "Boy-favoring gap", size(vsmall) placement(e)) ///
    legend(order(3 "Gender gap, linear model" 1 "95% confidence interval, linear model" 4 "Gender gap, by count ({&beta}{sub:1} + {&beta}{sub:3})" 2 "95% confidence interval, by count") ///
        cols(2) size(vsmall) position(6) symxsize(5) region(lcolor(none))) ///
    graphregion(color(white) margin(l=2 r=2 t=2 b=2)) plotregion(margin(small)) ysize(5) xsize(6) name(PB, replace)

graph combine PA PB, cols(2) imargin(small) graphregion(color(white)) ysize(4.6) xsize(6.8)
graph export "$FIG/Figure_4.png", width(2800) replace
graph export "$FIG/Figure_4.svg", replace

di as result _n "Figure_4.do finished"
log close f4
shellout using "$FIG/Figure_4.png"
