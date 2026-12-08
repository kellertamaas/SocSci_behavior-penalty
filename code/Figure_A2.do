*===============================================================================
* Figure_A2.do
* Figure A2. Respondent teachers' age distribution with 95% confidence intervals, alongside official statistics on the age distribution of primary school teachers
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
log using "$LOGS/Figure_A2.log", text replace

use "$DATA/experiment_clean_labeled_3v.dta", clear
bysort token: keep if _n == 1                      // one row per teacher
keep if !missing(t_age)
assert _N == 310
recode t_age (min/29 = 1) (30/39 = 2) (40/49 = 3) (50/59 = 4) (60/max = 5)

label define t_age 1 "  -29" 2 "30-39" 3 "40-49" 4 "50-59" 5 "60+", replace
label value t_age t_age
tab t_age

contract t_age , freq(n) perc(p) nomiss

gen se = sqrt((p/100 * (1-p/100))/`r(sum)')
gen lb = p - 1.96*se*100
gen ub = p + 1.96*se*100

gen national = 6.4 if t_age == 1                   // national statistics, percent
replace national = 14.6 if t_age == 2
replace national = 29.7 if t_age == 3
replace national = 35.7 if t_age == 4
replace national = 13.6 if t_age == 5
list, noobs clean
save "$EST/Figure_A2_estimates.dta", replace

levelsof t_age, local(y)
graph twoway ///
(rcap lb ub t_age, horizontal lcolor("42 120 214") lwidth(medthin)) ///
(scatter t_age p, ms(O) msize(medium) mcolor("42 120 214") mlcolor(white) mlwidth(vvthin)) ///
(scatter t_age national, ms(T) msize(medium) mcolor("235 104 52") mlcolor(white) mlwidth(vvthin)) , ///
ytitle("", size(medium)) ///
ylabel(`y', valuelabel labsize(medium) nogrid angle(0)) yscale(reverse range(0.5 5.5)) ///
xtitle("Percent", size(medium)) ///
xlabel(0(5)50, labsize(medium) grid glwidth(vthin) glcolor(gs14) angle(0)) ///
legend(order(2 "Sample, with 95% CI" 3 "National statistics") rows(1) size(medium) region(lstyle(none))) ///
scheme(s1mono) ysize(4) xsize(6.4)
graph export "$FIG/Figure_A2.png", replace width(3000)
graph export "$FIG/Figure_A2.svg", replace

log close
shellout using "$FIG/Figure_A2.png"
