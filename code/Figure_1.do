*===============================================================================
* Figure_1.do
* Figure 1. Teachers' perceptions of student misbehavior: percentages of misbehaving boys and girls
*===============================================================================

* GLOBAL MACROS
if "$ROOT" == "" global ROOT "C:/path/to/SocSci_behavior-penalty"
global DATA "$ROOT/data"
global FIG  "$ROOT/output/figures"
global LOGS "$ROOT/logs"

version 19
clear all
set more off
set linesize 120

foreach d in logs output output/figures output/tables output/estimates {
    capture mkdir "$ROOT/`d'"
}


capture log close _all
log using "$LOGS/Figure_1.log", text replace name(f1)

* coding check on the experiment data (girl = 1 for a girl name)
use "$DATA/experiment_clean_labeled_3v.dta", clear
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm
assert _N == 2025

* one row per teacher who reported the composition of the own class
keep if student == 1 & !missing(n_talking)
count
assert r(N) == 310
keep token T15_1 T15_2 n_boy_* n_girl_*

* percent of the boys and of the girls of the own class who show each misbehavior
foreach k in talking shouting walking untidiness tardines teasing {
    gen p_boy_`k'  = 100 * n_boy_`k'  / T15_1
    gen p_girl_`k' = 100 * n_girl_`k' / T15_2
}
keep token p_boy_* p_girl_*
rename (p_boy_talking p_boy_shouting p_boy_walking p_boy_untidiness p_boy_tardines p_boy_teasing) (p_boy1 p_boy2 p_boy3 p_boy4 p_boy5 p_boy6)
rename (p_girl_talking p_girl_shouting p_girl_walking p_girl_untidiness p_girl_tardines p_girl_teasing) (p_girl1 p_girl2 p_girl3 p_girl4 p_girl5 p_girl6)
reshape long p_boy p_girl, i(token) j(disruption)
collapse (mean) m_girl = p_girl m_boy = p_boy (sd) sd_girl = p_girl sd_boy = p_boy (count) n_girl = p_girl n_boy = p_boy, by(disruption)

gen hi_girl = m_girl + invttail(n_girl - 1, 0.025)*(sd_girl / sqrt(n_girl))
gen lo_girl = m_girl - invttail(n_girl - 1, 0.025)*(sd_girl / sqrt(n_girl))
gen hi_boy  = m_boy  + invttail(n_boy  - 1, 0.025)*(sd_boy  / sqrt(n_boy))
gen lo_boy  = m_boy  - invttail(n_boy  - 1, 0.025)*(sd_boy  / sqrt(n_boy))

* vertical positions: the first domain at the top, girls above boys
gen y = 7 - disruption
gen yg = 10*y + 2
gen yb = 10*y - 2
list disruption m_girl lo_girl hi_girl m_boy lo_boy hi_boy n_girl n_boy, noobs

* boys navy and girls cranberry, as in the other figures
graph twoway ///
(rcap lo_girl hi_girl yg, horizontal lcolor("cranberry") lwidth(medthin)) ///
(scatter yg m_girl, ms(O) msize(medium) mcolor("cranberry") mlcolor(white) mlwidth(vvthin)) ///
(rcap lo_boy hi_boy yb, horizontal lcolor("navy") lwidth(medthin)) ///
(scatter yb m_boy, ms(O) msize(medium) mcolor("navy") mlcolor(white) mlwidth(vvthin)) , ///
ytitle("", size(vsmall))  ///
ylabel( 60 "Talking out of turn" 50 "Shouting out" 40 "Walking around" 30 "Untidiness" 20 "Arriving late" 10 "Verbal aggression", labsize(small) nogrid  angle(0))  ///
xtitle("Percent", size(small))  ///
xlabel(0(5)40 , labsize(small) grid glwidth(vthin) glcolor(gs14)  angle(0) ) ///
yline(15, lwidth(vthin) lcolor(gs13)) ///
yline(25, lwidth(vthin) lcolor(gs13)) ///
yline(35, lwidth(vthin) lcolor(gs13)) ///
yline(45, lwidth(vthin) lcolor(gs13)) ///
yline(55, lwidth(vthin) lcolor(gs13)) ///
legend(order(2 "Girls" 4 "Boys") rows(1) size(vsmall) region(lstyle(none))) ///
scheme(s1mono) ysize(7.2) xsize(9.2) name(F1, replace)

graph combine F1, cols(1)  graphregion(color(white)) xsize(9.2) ysize(7.2)

graph export "$FIG/Figure_1.png", width(2800) replace
graph export "$FIG/Figure_1.svg", replace

log close f1
shellout using "$FIG/Figure_1.png"
