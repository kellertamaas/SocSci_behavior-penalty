*===============================================================================
* Figure_A1.do
* Figure A1. Respondent teachers' gender distribution with 95% confidence intervals, alongside official statistics on the gender distribution of primary school teachers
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

capture log close _all
log using "$LOGS/Figure_A1.log", text replace

use "$DATA/experiment_clean_labeled_3v.dta", clear
bysort token: keep if _n == 1                      // one row per teacher
keep if !missing(t_female)
assert _N == 310
tab t_female

label define t_female 0 "Male" 1 "Female", replace
label value t_female t_female

contract t_female , freq(n) perc(p) nomiss

gen se = sqrt((p/100 * (1-p/100))/`r(sum)')
gen lb = p - 1.96*se*100
gen ub = p + 1.96*se*100

gen national = 16 if t_female == 0                 // national statistics, percent
replace national = 84 if t_female == 1
list, noobs clean
save "$EST/Figure_A1_estimates.dta", replace

levelsof t_female, local(y)
graph twoway ///
(rcap lb ub t_female, horizontal lcolor("42 120 214") lwidth(medthin)) ///
(scatter t_female p, ms(O) msize(medium) mcolor("42 120 214") mlcolor(white) mlwidth(vvthin)) ///
(scatter t_female national, ms(T) msize(medium) mcolor("235 104 52") mlcolor(white) mlwidth(vvthin)) , ///
ytitle("", size(medium)) ///
ylabel(`y', valuelabel labsize(medium) nogrid angle(0)) yscale(reverse range(-0.5 1.5)) ///
xtitle("Percent", size(medium)) ///
xlabel(0(10)100, labsize(medium) grid glwidth(vthin) glcolor(gs14) angle(0)) ///
legend(order(2 "Sample, with 95% CI" 3 "National statistics") rows(1) size(medium) region(lstyle(none))) ///
scheme(s1mono) ysize(3) xsize(6.4)
graph export "$FIG/Figure_A1.png", replace width(3000)
graph export "$FIG/Figure_A1.svg", replace

log close
shellout using "$FIG/Figure_A1.png"
