*===============================================================================
* Figure_5.do
* Figure 5. Behavior-based gender gap in essay grades under hypothetical shares of misbehaving students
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


capture log close f5
log using "$LOGS/Figure_5.log", text replace name(f5)

use "$DATA/experiment_clean_labeled_3v.dta", clear
* check: girl = 1 for a girl name
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm

egen z_wg = std(wg)

gen girl_talking    = girl*talking
gen girl_shouting   = girl*shouting
gen girl_walking    = girl*walking
gen girl_untidiness = girl*untidiness
gen girl_tardines   = girl*tardines
gen girl_teasing    = girl*teasing

* Equation 2, domain specification: Y = a + b1 Girl + sum b2k B_k + sum b3k (Girl x B_k)
regress z_wg talking shouting walking untidiness tardines teasing girl girl_talking girl_shouting girl_walking girl_untidiness girl_tardines girl_teasing, cluster(token)
scalar B1 = _b[girl]

*-------------------------------------------------------------------------------
* Gap for hypothetical shares of misbehaving boys (sb) and girls (sg), the same share in all six
* domains: boys' term = - sb x sum(b2k), girls' term = sg x sum(b2k + b3k), gap = b1 + both terms
*-------------------------------------------------------------------------------
local SUMB "(talking + shouting + walking + untidiness + tardines + teasing)"
local SUMG "(talking + shouting + walking + untidiness + tardines + teasing + girl_talking + girl_shouting + girl_walking + girl_untidiness + girl_tardines + girl_teasing)"

postfile PF str10 grid int row double(est lo hi) str5 part using "$EST/Figure_5_estimates", replace
foreach g in complement equal {
    forvalues i = 1/11 {
        local sb = (`i' - 1)/10
        local sg = cond("`g'" == "complement", (11 - `i')/10, (`i' - 1)/10)
        lincom -`sb'*`SUMB'
        post PF ("`g'") (`i') (r(estimate)) (r(lb)) (r(ub)) ("BOYS")
        lincom `sg'*`SUMG'
        post PF ("`g'") (`i') (r(estimate)) (r(lb)) (r(ub)) ("GIRLS")
        lincom girl - `sb'*`SUMB' + `sg'*`SUMG'
        post PF ("`g'") (`i') (r(estimate)) (r(lb)) (r(ub)) ("TOT")
    }
}
postclose PF

*-------------------------------------------------------------------------------
* Figure. Navy diamond: behavior penalty among boys, weighted by the share of misbehaving boys.
* Cranberry triangle: behavior penalty among girls. Black square: gender gap (girls minus boys).
* Dashed line: b1, the gap if all students are well-behaved.
*-------------------------------------------------------------------------------
use "$EST/Figure_5_estimates.dta", clear
gen double ypos = row
replace ypos = ypos - 0.25 if part == "BOYS"
replace ypos = ypos + 0.25 if part == "TOT"

local YLA ""
forvalues s = 1/11 {
    local YLA `"`YLA' `s' "Boys `=strofreal((`s' - 1)*10, "%3.0f")'% | Girls `=strofreal((11 - `s')*10, "%3.0f")'%""'
}
local YLB ""
forvalues s = 1/11 {
    local YLB `"`YLB' `s' "Boys `=strofreal((`s' - 1)*10, "%3.0f")'% | Girls `=strofreal((`s' - 1)*10, "%3.0f")'%""'
}

* Panel A: complementary shares
twoway ///
    (pci 0.5 `=B1' 11.7 `=B1' if grid == "complement", lcolor(black) lwidth(thin) lpattern(dash)) ///
    (rcap lo hi ypos if grid == "complement" & part == "BOYS", horizontal lcolor("navy") lwidth(medthin)) ///
    (rcap lo hi ypos if grid == "complement" & part == "GIRLS", horizontal lcolor("cranberry") lwidth(medthin)) ///
    (rcap lo hi ypos if grid == "complement" & part == "TOT", horizontal lcolor("black") lwidth(medthin)) ///
    (scatter ypos est if grid == "complement" & part == "BOYS", msymbol(diamond) mcolor("navy") msize(medsmall)) ///
    (scatter ypos est if grid == "complement" & part == "GIRLS", msymbol(triangle) mcolor("cranberry") msize(medsmall)) ///
    (scatter ypos est if grid == "complement" & part == "TOT", msymbol(square) mcolor("black") msize(medsmall)), ///
    xline(0, lcolor(red) lwidth(thin) lpattern(dash)) ///
    ylabel(`YLA', angle(0) labsize(small) nogrid) ///
    xlabel(-0.4(0.2)0.6, format(%3.1f) labsize(small)) ///
    yscale(reverse range(0.4 12.2)) xscale(range(-0.42 0.62)) ///
    ytitle("") xtitle("Gap in the essay grade, SD (girls minus boys)", size(small)) ///
    text(11.9 -0.02 "{&larr} Boy-favoring gap", size(vsmall) placement(w)) ///
    text(11.9 0.02 "Girl-favoring gap {&rarr}", size(vsmall) placement(e)) ///
    title("{bf:A. Complementary shares}", size(medium)) legend(off) ///
    graphregion(color(white) margin(l=2 r=2 t=2 b=2)) plotregion(margin(small)) ysize(5) xsize(8) name(PA, replace)

* Panel B: equal shares
twoway ///
    (pci 0.5 `=B1' 11.7 `=B1' if grid == "equal", lcolor(black) lwidth(thin) lpattern(dash)) ///
    (rcap lo hi ypos if grid == "equal" & part == "BOYS", horizontal lcolor("navy") lwidth(medthin)) ///
    (rcap lo hi ypos if grid == "equal" & part == "GIRLS", horizontal lcolor("cranberry") lwidth(medthin)) ///
    (rcap lo hi ypos if grid == "equal" & part == "TOT", horizontal lcolor("black") lwidth(medthin)) ///
    (scatter ypos est if grid == "equal" & part == "BOYS", msymbol(diamond) mcolor("navy") msize(medsmall)) ///
    (scatter ypos est if grid == "equal" & part == "GIRLS", msymbol(triangle) mcolor("cranberry") msize(medsmall)) ///
    (scatter ypos est if grid == "equal" & part == "TOT", msymbol(square) mcolor("black") msize(medsmall)), ///
    xline(0, lcolor(red) lwidth(thin) lpattern(dash)) ///
    ylabel(`YLB', angle(0) labsize(small) nogrid) ///
    xlabel(-0.4(0.2)0.6, format(%3.1f) labsize(small)) ///
    yscale(reverse range(0.4 12.2)) xscale(range(-0.42 0.62)) ///
    ytitle("") xtitle("Gap in the essay grade, SD (girls minus boys)", size(small)) ///
    text(11.9 -0.02 "{&larr} Boy-favoring gap", size(vsmall) placement(w)) ///
    text(11.9 0.02 "Girl-favoring gap {&rarr}", size(vsmall) placement(e)) ///
    title("{bf:B. Equal shares}", size(medium)) legend(off) ///
    graphregion(color(white) margin(l=2 r=2 t=2 b=2)) plotregion(margin(small)) ysize(5) xsize(8) name(PB, replace)

* one legend for both panels, at the bottom (the plots with if 1==0 only create the keys)
twoway ///
    (line ypos est if 1==0, lcolor(black) lwidth(thin) lpattern(dash)) ///
    (rcap lo hi ypos if 1==0, horizontal lcolor("black") lwidth(medthin)) ///
    (scatter ypos est if 1==0, msymbol(diamond) mcolor("navy") msize(medsmall)) ///
    (scatter ypos est if 1==0, msymbol(triangle) mcolor("cranberry") msize(medsmall)) ///
    (scatter ypos est if 1==0, msymbol(square) mcolor("black") msize(medsmall)), ///
    legend(order(3 "Behavior penalty among boys [{&beta}{sub:2}]" 4 "Behavior penalty among girls [{&beta}{sub:2} + {&beta}{sub:3}]" 5 "Gender gap" 1 "Gap if all students are well-behaved [{&beta}{sub:1}]" 2 "95% confidence interval") ///
        cols(2) size(vsmall) position(6) symxsize(4) colgap(*3) region(lcolor(none))) ///
    xscale(off) yscale(off) xlabel(none) ylabel(none) xtitle("") ytitle("") ///
    plotregion(style(none) margin(zero)) graphregion(color(white) margin(zero)) ///
    ysize(1) xsize(16) fysize(19) name(LG, replace)
	


graph combine PA PB, cols(2) imargin(small) graphregion(color(white)) name(PAB, replace)
* text scaled up with iscale so that it matches the text size of Figures 2 and 3
graph combine PAB LG, cols(1) imargin(zero) iscale(*1.21) graphregion(color(white)) xsize(16) ysize(12) name(F5, replace)

graph export "$FIG/Figure_5.png", width(2800) replace
graph export "$FIG/Figure_5.svg", replace

log close f5
shellout using "$FIG/Figure_5.png"
