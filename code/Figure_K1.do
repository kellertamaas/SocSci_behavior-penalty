*===============================================================================
* Figure_K1.do
* Figure K1. Figure 2 re-estimated with essay fixed effects: behavior assessment
*===============================================================================

* GLOBAL MACROS
if "$ROOT" == "" global ROOT "C:/path/to/SocSci_behavior-penalty"
global DATA "$ROOT/data"
global EST  "$ROOT/output/estimates"
global FIG  "$ROOT/output/figures"
global LOGS "$ROOT/logs"
global NCL  368
global VIFG 1.3125
global C_GRID "226 225 220"

version 19
clear all
set more off
set linesize 120

foreach d in logs output output/figures output/tables output/estimates {
    capture mkdir "$ROOT/`d'"
}
cd "$EST"



capture log close f2
log using "$LOGS/Figure_K1.log", text replace name(f2)

scalar KMUL = invt($NCL-1, 0.975) + invt($NCL-1, 0.80)
scalar TC   = invt($NCL-1, 0.975)
di as text "MDE multiplier = " as result KMUL


*===============================================================================
* SECTION 0. Data preparation, once, at the beginning of the file.
*            (1) the behavior grade and the behavior score are z-standardized.
*===============================================================================
use "$DATA/experiment_clean_labeled_3v.dta", clear
* check: girl = 1 for a girl name
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm

* z-standardization of the two outcomes over all non-missing assessments
egen z_bg       = std(bg)
egen z_bg_score = std(bg_score)
quietly count if missing(bg)
di as text "bg missing: " as result r(N)
quietly count if missing(bg_score)
di as text "bg_score missing: " as result r(N)
summarize bg bg_score z_bg z_bg_score

save Figure_K1_data, replace


*===============================================================================
* SECTION 1. Four models, each in its own block. Results are posted to one file.
*            Domain blocks: six domain indicators, each interacted with girl.
*            Frequency blocks: dummies for 1 to 6 misbehaviors, reference 0.
*===============================================================================

postfile PF str10 outcome str10 spec str6 fam str24 term str24 glab ///
    double(b_sd se_sd p lo hi mde rmde) using Figure_K1_h2b, replace

*-------------------------------------------------------------------------------
* MODEL: bg, domain specification
*-------------------------------------------------------------------------------
use Figure_K1_data, clear
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm

local BEH talking shouting walking untidiness tardines teasing
local S = sqrt($VIFG)

capture drop gX_*
foreach v of local BEH {
    quietly gen byte gX_`v' = girl * `v'
}
unab IX : gX_*

quietly regress z_bg girl `BEH' `IX' i.essay, cluster(token)

* cells at the reference: no misbehavior at all
quietly count if girl==0 & nb==0 & e(sample)
local r0 = r(N)
quietly count if girl==1 & nb==0 & e(sample)
local r1 = r(N)
local mde_ref = KMUL*sqrt(1/`r0' + 1/`r1')

* the gender coefficient at the reference
quietly lincom girl
post PF ("bg") ("domain") ("girl") ("girl") ("Girl (well-behaved)") ///
    (r(estimate)) (r(se)) (r(p)) (r(lb)) (r(ub)) ///
    (`mde_ref') (KMUL*r(se))

foreach v of local BEH {

    quietly count if girl==0 & `v'==1 & e(sample)
    local k0 = r(N)
    quietly count if girl==1 & `v'==1 & e(sample)
    local k1 = r(N)

    * contrast-defining cells: B_k = 1 against B_k = 0, the other five fixed
    quietly count if girl==0 & `v'==0 & e(sample)
    local a0 = r(N)
    quietly count if girl==1 & `v'==0 & e(sample)
    local a1 = r(N)
    local mde_main = KMUL*sqrt(1/`a0'+1/`k0')*`S'
    local mde_ix   = KMUL*sqrt(1/`a0'+1/`a1'+1/`k0'+1/`k1')*`S'

    quietly lincom `v'
    post PF ("bg") ("domain") ("main") ("`v'") ("") ///
        (r(estimate)) (r(se)) (r(p)) (r(lb)) (r(ub)) ///
        (`mde_main') (KMUL*r(se))

    quietly lincom gX_`v'
    post PF ("bg") ("domain") ("inter") ("gX_`v'") ("") ///
        (r(estimate)) (r(se)) (r(p)) (r(lb)) (r(ub)) ///
        (`mde_ix') (KMUL*r(se))
}

*-------------------------------------------------------------------------------
* MODEL: bg, frequency specification
*-------------------------------------------------------------------------------
use Figure_K1_data, clear
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm

capture drop nb_*
quietly tab nb, ge(nb_)
local BEH nb_2 nb_3 nb_4 nb_5 nb_6 nb_7

capture drop gX_*
foreach v of local BEH {
    quietly gen byte gX_`v' = girl * `v'
}
unab IX : gX_*

quietly regress z_bg girl `BEH' `IX' i.essay, cluster(token)

* cells at the reference: no misbehavior at all
quietly count if girl==0 & nb==0 & e(sample)
local r0 = r(N)
quietly count if girl==1 & nb==0 & e(sample)
local r1 = r(N)
local mde_ref = KMUL*sqrt(1/`r0' + 1/`r1')

* the gender coefficient at the reference
quietly lincom girl
post PF ("bg") ("frequency") ("girl") ("girl") ("Girl (well-behaved)") ///
    (r(estimate)) (r(se)) (r(p)) (r(lb)) (r(ub)) ///
    (`mde_ref') (KMUL*r(se))

foreach v of local BEH {

    quietly count if girl==0 & `v'==1 & e(sample)
    local k0 = r(N)
    quietly count if girl==1 & `v'==1 & e(sample)
    local k1 = r(N)

    * contrast-defining cells: the baseline is nb == 0
    local mde_main = KMUL*sqrt(1/`r0'+1/`k0')
    local mde_ix   = KMUL*sqrt(1/`r0'+1/`r1'+1/`k0'+1/`k1')

    quietly lincom `v'
    post PF ("bg") ("frequency") ("main") ("`v'") ("") ///
        (r(estimate)) (r(se)) (r(p)) (r(lb)) (r(ub)) ///
        (`mde_main') (KMUL*r(se))

    quietly lincom gX_`v'
    post PF ("bg") ("frequency") ("inter") ("gX_`v'") ("") ///
        (r(estimate)) (r(se)) (r(p)) (r(lb)) (r(ub)) ///
        (`mde_ix') (KMUL*r(se))
}

*-------------------------------------------------------------------------------
* MODEL: bg_score, domain specification
*-------------------------------------------------------------------------------
use Figure_K1_data, clear
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm

local BEH talking shouting walking untidiness tardines teasing
local S = sqrt($VIFG)

capture drop gX_*
foreach v of local BEH {
    quietly gen byte gX_`v' = girl * `v'
}
unab IX : gX_*

quietly regress z_bg_score girl `BEH' `IX' i.essay, cluster(token)

* cells at the reference: no misbehavior at all
quietly count if girl==0 & nb==0 & e(sample)
local r0 = r(N)
quietly count if girl==1 & nb==0 & e(sample)
local r1 = r(N)
local mde_ref = KMUL*sqrt(1/`r0' + 1/`r1')

* the gender coefficient at the reference
quietly lincom girl
post PF ("bg_score") ("domain") ("girl") ("girl") ("Girl (well-behaved)") ///
    (r(estimate)) (r(se)) (r(p)) (r(lb)) (r(ub)) ///
    (`mde_ref') (KMUL*r(se))

foreach v of local BEH {

    quietly count if girl==0 & `v'==1 & e(sample)
    local k0 = r(N)
    quietly count if girl==1 & `v'==1 & e(sample)
    local k1 = r(N)

    * contrast-defining cells: B_k = 1 against B_k = 0, the other five fixed
    quietly count if girl==0 & `v'==0 & e(sample)
    local a0 = r(N)
    quietly count if girl==1 & `v'==0 & e(sample)
    local a1 = r(N)
    local mde_main = KMUL*sqrt(1/`a0'+1/`k0')*`S'
    local mde_ix   = KMUL*sqrt(1/`a0'+1/`a1'+1/`k0'+1/`k1')*`S'

    quietly lincom `v'
    post PF ("bg_score") ("domain") ("main") ("`v'") ("") ///
        (r(estimate)) (r(se)) (r(p)) (r(lb)) (r(ub)) ///
        (`mde_main') (KMUL*r(se))

    quietly lincom gX_`v'
    post PF ("bg_score") ("domain") ("inter") ("gX_`v'") ("") ///
        (r(estimate)) (r(se)) (r(p)) (r(lb)) (r(ub)) ///
        (`mde_ix') (KMUL*r(se))
}

*-------------------------------------------------------------------------------
* MODEL: bg_score, frequency specification
*-------------------------------------------------------------------------------
use Figure_K1_data, clear
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm

capture drop nb_*
quietly tab nb, ge(nb_)
local BEH nb_2 nb_3 nb_4 nb_5 nb_6 nb_7

capture drop gX_*
foreach v of local BEH {
    quietly gen byte gX_`v' = girl * `v'
}
unab IX : gX_*

quietly regress z_bg_score girl `BEH' `IX' i.essay, cluster(token)

* cells at the reference: no misbehavior at all
quietly count if girl==0 & nb==0 & e(sample)
local r0 = r(N)
quietly count if girl==1 & nb==0 & e(sample)
local r1 = r(N)
local mde_ref = KMUL*sqrt(1/`r0' + 1/`r1')

* the gender coefficient at the reference
quietly lincom girl
post PF ("bg_score") ("frequency") ("girl") ("girl") ("Girl (well-behaved)") ///
    (r(estimate)) (r(se)) (r(p)) (r(lb)) (r(ub)) ///
    (`mde_ref') (KMUL*r(se))

foreach v of local BEH {

    quietly count if girl==0 & `v'==1 & e(sample)
    local k0 = r(N)
    quietly count if girl==1 & `v'==1 & e(sample)
    local k1 = r(N)

    * contrast-defining cells: the baseline is nb == 0
    local mde_main = KMUL*sqrt(1/`r0'+1/`k0')
    local mde_ix   = KMUL*sqrt(1/`r0'+1/`r1'+1/`k0'+1/`k1')

    quietly lincom `v'
    post PF ("bg_score") ("frequency") ("main") ("`v'") ("") ///
        (r(estimate)) (r(se)) (r(p)) (r(lb)) (r(ub)) ///
        (`mde_main') (KMUL*r(se))

    quietly lincom gX_`v'
    post PF ("bg_score") ("frequency") ("inter") ("gX_`v'") ("") ///
        (r(estimate)) (r(se)) (r(p)) (r(lb)) (r(ub)) ///
        (`mde_ix') (KMUL*r(se))
}

postclose PF

use Figure_K1_h2b, clear
gen byte sig = p < 0.05

gen str40 rowlab = ""
replace rowlab = glab            if fam=="girl"
replace rowlab = "Talking out of turn" if term=="talking"       | term=="gX_talking"
replace rowlab = "Shouting out" if term=="shouting"      | term=="gX_shouting"
replace rowlab = "Walking around" if term=="walking"       | term=="gX_walking"
replace rowlab = "Untidiness"    if term=="untidiness"    | term=="gX_untidiness"
replace rowlab = "Arriving late" if term=="tardines"      | term=="gX_tardines"
replace rowlab = "Verbal aggression" if term=="teasing"       | term=="gX_teasing"
replace rowlab = "1 misbehavior" if term=="nb_2" | term=="gX_nb_2"
replace rowlab = "2 misbehaviors" if term=="nb_3" | term=="gX_nb_3"
replace rowlab = "3 misbehaviors" if term=="nb_4" | term=="gX_nb_4"
replace rowlab = "4 misbehaviors" if term=="nb_5" | term=="gX_nb_5"
replace rowlab = "5 misbehaviors" if term=="nb_6" | term=="gX_nb_6"
replace rowlab = "6 misbehaviors" if term=="nb_7" | term=="gX_nb_7"
replace rowlab = rowlab + " × Girl" if fam=="inter"

compress
save Figure_K1_h2b, replace


*===============================================================================
* SECTION 2. Holm, Benjamini-Hochberg and Benjamini-Yekutieli within a family.
*            One pass over the three families (girl, main, inter).
*
*            Holm  = running MAXIMUM taken forward  -> step-down, never jumps
*            BH    = running MINIMUM taken backward -> step-up, does jump
*===============================================================================

use Figure_K1_h2b, clear
gen double p_holm = .
gen double p_bh   = .
gen double p_by   = .

* k rank of p within the family, m the family size,
* cm = 1 + 1/2 + ... + 1/m, used by Benjamini-Yekutieli
sort fam p
by fam: gen long   k  = _n
by fam: gen long   m  = _N
by fam: gen double cm = sum(1/_n)
by fam: replace    cm = cm[_N]

replace p_holm = min(1, p*(m - k + 1))
replace p_bh   = min(1, p*m/k)
replace p_by   = min(1, p*m*cm/k)

* Holm: running maximum taken forward, which is the step-down stop rule
by fam: replace p_holm = max(p_holm[_n-1], p_holm) if _n > 1

* BH and BY: running minimum taken backward, which is the step-up rule
gen double negp = -p
sort fam negp
by fam: replace p_bh = min(p_bh[_n-1], p_bh) if _n > 1
by fam: replace p_by = min(p_by[_n-1], p_by) if _n > 1
sort fam p

di as text _n "Applying the corrections family by family:"
table fam, statistic(max m) statistic(max cm) nformat(%6.4f)
drop k m cm negp

gen byte survives_holm = p_holm < 0.05

di as text _n "Counts within each family:"
table fam, statistic(count p) statistic(sum sig) statistic(sum survives_holm) ///
    nformat(%6.0f)

di as text _n "Holm and Benjamini-Hochberg side by side, all p below .06:"
gsort fam p
list outcome spec rowlab fam b_sd p p_holm p_bh p_by if p < .06, ///
    sep(0) noobs abbrev(12)

di as text _n "Sanity check on the step direction. Within each family, is there"
di as text "a p-value that clears its Holm threshold after an earlier one"
di as text "failed? If none, Holm and BH differ only through their thresholds."
gen double holm_thr = .
sort fam p
bysort fam (p): gen int rk = _n
bysort fam (p): gen int mfam = _N
replace holm_thr = 0.05/(mfam - rk + 1)
gen byte clears = p <= holm_thr
bysort fam (p): gen byte anyfail = sum(1 - clears) > 0
count if clears == 1 & anyfail == 1 & rk > 1
di as text "  rows where a later p clears after an earlier failure: " as result r(N)
drop holm_thr clears anyfail

compress
save Figure_K1_h2b, replace
export delimited using "Figure_K1_coefs.csv", replace


*===============================================================================

*===============================================================================
* SECTION 3. FIGURE K1.
*   Four panels, each in its own block; the four are combined with the domain
*   specification in the top row and the outcome running down a column.
*   Rows from top to bottom: the six behavior rows, a gray line, the gender gap
*   among well-behaved students, a gray line, the six interaction rows.
*   Gray areas: beyond the design MDE of the row.
*   Navy diamonds: behavior effects among boys. Cranberry circles: gender gap
*   and gender-by-behavior interactions.
*===============================================================================

*-------------------------------------------------------------------------------
* PANEL: Behavior grade, domain specification
*-------------------------------------------------------------------------------
use Figure_K1_h2b, clear
keep if outcome == "bg" & spec == "domain"

* row positions from top to bottom (the y axis is reversed): the gender gap at 1,
* gray line at 2, six behavior rows at 3 to 8, gray line at 9,
* six interaction rows at 10 to 15
gen double ypos = .
replace ypos = 3    if inlist(term, "talking",    "nb_2")
replace ypos = 4    if inlist(term, "shouting",   "nb_3")
replace ypos = 5    if inlist(term, "walking",    "nb_4")
replace ypos = 6    if inlist(term, "untidiness", "nb_5")
replace ypos = 7    if inlist(term, "tardines",   "nb_6")
replace ypos = 8    if inlist(term, "teasing",    "nb_7")
replace ypos = 1    if fam == "girl"
replace ypos = 10   if inlist(term, "gX_talking",    "gX_nb_2")
replace ypos = 11   if inlist(term, "gX_shouting",   "gX_nb_3")
replace ypos = 12   if inlist(term, "gX_walking",    "gX_nb_4")
replace ypos = 13   if inlist(term, "gX_untidiness", "gX_nb_5")
replace ypos = 14   if inlist(term, "gX_tardines",   "gX_nb_6")
replace ypos = 15   if inlist(term, "gX_teasing",    "gX_nb_7")

* navy diamond: behavior penalty among boys (B, girl = 0)
* cranberry circle: behavior penalty among girls relative to boys (girl x B)
* black square: well-behaved girl gap (girl, all misbehaviors = 0)
gen byte grp = 0 if fam == "main"
replace grp = 1 if fam == "inter"
replace grp = 2 if fam == "girl"

* x axis, the same in all four panels: -3.0 to 1.0 in steps of 0.5 (the essay figure uses -0.8 to 0.8; behavior penalties reach -2.6 SD)
local xa = -3.0
local xb =  1.0
local st =  0.5
quietly su lo
assert r(min) >= `xa'
quietly su hi
assert r(max) <= `xb'

* gray areas: beyond the design MDE of the row, from the MDE to the axis end
gen double lo_lo = `xa'
gen double lo_hi = max(-mde, `xa')
gen double hi_lo = min(mde, `xb')
gen double hi_hi = `xb'

* label of the estimate with stars at p < 0.01, 0.05, 0.1 (**, *, +), and H for Holm
gen star = cond(p < 0.01, "**", cond(p < 0.05, "*", cond(p < 0.1, "+", "")))
gen c_string = string(b_sd, "%4.2f") + star
replace c_string = "0.00" + star if substr(c_string, 1, 5) == "-0.00"
gen double hx = cond(b_sd < 0, lo - 0.025, hi + 0.025)
replace hx = max(min(hx, `xb'), `xa')
gen str8 hmark = cond(survives_holm == 1, "{bf:H}", "")

local YL 1 "Girl (well-behaved)" ///
    3 "Talking out of turn" 4 "Shouting out" 5 "Walking around" 6 "Untidiness" ///
    7 "Arriving late" 8 "Verbal aggression" ///
    10 "Talking out of turn × Girl" 11 "Shouting out × Girl" 12 "Walking around × Girl" ///
    13 "Untidiness × Girl" 14 "Arriving late × Girl" 15 "Verbal aggression × Girl"

twoway ///
    (rbar lo_lo lo_hi ypos, horizontal barwidth(0.9) color("gs12%50") lcolor(none)) ///
    (rbar hi_lo hi_hi ypos, horizontal barwidth(0.9) color("gs12%50") lcolor(none)) ///
    (rcap hi lo ypos if grp==0, horizontal lcolor("navy") lwidth(medthin)) ///
    (scatter ypos b_sd if grp==0, msymbol(diamond) mcolor("navy") mlabel(c_string) mlabpos(12) mlabcolor(black) mlabsize(small)) ///
    (rcap hi lo ypos if grp==1, horizontal lcolor("cranberry") lwidth(medthin)) ///
    (scatter ypos b_sd if grp==1, msymbol(circle) mcolor("cranberry") mlabel(c_string) mlabpos(12) mlabcolor(black) mlabsize(small)) ///
    (rcap hi lo ypos if grp==2, horizontal lcolor("black") lwidth(medthin)) ///
    (scatter ypos b_sd if grp==2, msymbol(square) mcolor("black") msize(medlarge) mlabel(c_string) mlabpos(12) mlabcolor(black) mlabsize(small)) ///
    (scatter ypos hx if b_sd <  0, msymbol(none) mlabel(hmark) mlabposition(9) mlabgap(0) mlabsize(small) mlabcolor(black)) ///
    (scatter ypos hx if b_sd >= 0, msymbol(none) mlabel(hmark) mlabposition(3) mlabgap(0) mlabsize(small) mlabcolor(black)) ///
    , title("{bf:Behavior grade, domain specification}", size(medium) span) ///
    ylabel(`YL', angle(0) labsize(medsmall) noticks nogrid) ///
    yscale(reverse range(0.4 15.6) noline) ytitle("") ///
    yline(2 9, lcolor("$C_GRID") lwidth(thin)) ///
    xscale(range(`xa' `xb')) ///
    xlabel(-3 -2.5 -2 -1.5 -1 -0.5 0 "0" 0.5 1, format(%4.1f) labsize(small) grid glwidth(vthin) glcolor(gs14)) ///
    xline(0, lpattern(dash) lcolor(red)) ///
    xtitle("Standardized coefficient (SD)", size(small)) ///
    legend(off) plotregion(lstyle(none)) graphregion(color(white)) ///
    ysize(6.4) xsize(5.8)

graph save Figure_K1_q1, replace

*-------------------------------------------------------------------------------
* PANEL: Behavior score, domain specification
*-------------------------------------------------------------------------------
use Figure_K1_h2b, clear
keep if outcome == "bg_score" & spec == "domain"

* row positions from top to bottom (the y axis is reversed): the gender gap at 1,
* gray line at 2, six behavior rows at 3 to 8, gray line at 9,
* six interaction rows at 10 to 15
gen double ypos = .
replace ypos = 3    if inlist(term, "talking",    "nb_2")
replace ypos = 4    if inlist(term, "shouting",   "nb_3")
replace ypos = 5    if inlist(term, "walking",    "nb_4")
replace ypos = 6    if inlist(term, "untidiness", "nb_5")
replace ypos = 7    if inlist(term, "tardines",   "nb_6")
replace ypos = 8    if inlist(term, "teasing",    "nb_7")
replace ypos = 1    if fam == "girl"
replace ypos = 10   if inlist(term, "gX_talking",    "gX_nb_2")
replace ypos = 11   if inlist(term, "gX_shouting",   "gX_nb_3")
replace ypos = 12   if inlist(term, "gX_walking",    "gX_nb_4")
replace ypos = 13   if inlist(term, "gX_untidiness", "gX_nb_5")
replace ypos = 14   if inlist(term, "gX_tardines",   "gX_nb_6")
replace ypos = 15   if inlist(term, "gX_teasing",    "gX_nb_7")

* navy diamond: behavior penalty among boys (B, girl = 0)
* cranberry circle: behavior penalty among girls relative to boys (girl x B)
* black square: well-behaved girl gap (girl, all misbehaviors = 0)
gen byte grp = 0 if fam == "main"
replace grp = 1 if fam == "inter"
replace grp = 2 if fam == "girl"

* x axis, the same in all four panels: -3.0 to 1.0 in steps of 0.5 (the essay figure uses -0.8 to 0.8; behavior penalties reach -2.6 SD)
local xa = -3.0
local xb =  1.0
local st =  0.5
quietly su lo
assert r(min) >= `xa'
quietly su hi
assert r(max) <= `xb'

* gray areas: beyond the design MDE of the row, from the MDE to the axis end
gen double lo_lo = `xa'
gen double lo_hi = max(-mde, `xa')
gen double hi_lo = min(mde, `xb')
gen double hi_hi = `xb'

* label of the estimate with stars at p < 0.01, 0.05, 0.1 (**, *, +), and H for Holm
gen star = cond(p < 0.01, "**", cond(p < 0.05, "*", cond(p < 0.1, "+", "")))
gen c_string = string(b_sd, "%4.2f") + star
replace c_string = "0.00" + star if substr(c_string, 1, 5) == "-0.00"
gen double hx = cond(b_sd < 0, lo - 0.025, hi + 0.025)
replace hx = max(min(hx, `xb'), `xa')
gen str8 hmark = cond(survives_holm == 1, "{bf:H}", "")

local YL 1 "Girl (well-behaved)" ///
    3 "Talking out of turn" 4 "Shouting out" 5 "Walking around" 6 "Untidiness" ///
    7 "Arriving late" 8 "Verbal aggression" ///
    10 "Talking out of turn × Girl" 11 "Shouting out × Girl" 12 "Walking around × Girl" ///
    13 "Untidiness × Girl" 14 "Arriving late × Girl" 15 "Verbal aggression × Girl"

twoway ///
    (rbar lo_lo lo_hi ypos, horizontal barwidth(0.9) color("gs12%50") lcolor(none)) ///
    (rbar hi_lo hi_hi ypos, horizontal barwidth(0.9) color("gs12%50") lcolor(none)) ///
    (rcap hi lo ypos if grp==0, horizontal lcolor("navy") lwidth(medthin)) ///
    (scatter ypos b_sd if grp==0, msymbol(diamond) mcolor("navy") mlabel(c_string) mlabpos(12) mlabcolor(black) mlabsize(small)) ///
    (rcap hi lo ypos if grp==1, horizontal lcolor("cranberry") lwidth(medthin)) ///
    (scatter ypos b_sd if grp==1, msymbol(circle) mcolor("cranberry") mlabel(c_string) mlabpos(12) mlabcolor(black) mlabsize(small)) ///
    (rcap hi lo ypos if grp==2, horizontal lcolor("black") lwidth(medthin)) ///
    (scatter ypos b_sd if grp==2, msymbol(square) mcolor("black") msize(medlarge) mlabel(c_string) mlabpos(12) mlabcolor(black) mlabsize(small)) ///
    (scatter ypos hx if b_sd <  0, msymbol(none) mlabel(hmark) mlabposition(9) mlabgap(0) mlabsize(small) mlabcolor(black)) ///
    (scatter ypos hx if b_sd >= 0, msymbol(none) mlabel(hmark) mlabposition(3) mlabgap(0) mlabsize(small) mlabcolor(black)) ///
    , title("{bf:Behavior score, domain specification}", size(medium) span) ///
    ylabel(`YL', angle(0) labsize(medsmall) noticks nogrid) ///
    yscale(reverse range(0.4 15.6) noline) ytitle("") ///
    yline(2 9, lcolor("$C_GRID") lwidth(thin)) ///
    xscale(range(`xa' `xb')) ///
    xlabel(-3 -2.5 -2 -1.5 -1 -0.5 0 "0" 0.5 1, format(%4.1f) labsize(small) grid glwidth(vthin) glcolor(gs14)) ///
    xline(0, lpattern(dash) lcolor(red)) ///
    xtitle("Standardized coefficient (SD)", size(small)) ///
    legend(off) plotregion(lstyle(none)) graphregion(color(white)) ///
    ysize(6.4) xsize(5.8)

graph save Figure_K1_q2, replace

*-------------------------------------------------------------------------------
* PANEL: Behavior grade, frequency specification
*-------------------------------------------------------------------------------
use Figure_K1_h2b, clear
keep if outcome == "bg" & spec == "frequency"

* row positions from top to bottom (the y axis is reversed): the gender gap at 1,
* gray line at 2, six behavior rows at 3 to 8, gray line at 9,
* six interaction rows at 10 to 15
gen double ypos = .
replace ypos = 3    if inlist(term, "talking",    "nb_2")
replace ypos = 4    if inlist(term, "shouting",   "nb_3")
replace ypos = 5    if inlist(term, "walking",    "nb_4")
replace ypos = 6    if inlist(term, "untidiness", "nb_5")
replace ypos = 7    if inlist(term, "tardines",   "nb_6")
replace ypos = 8    if inlist(term, "teasing",    "nb_7")
replace ypos = 1    if fam == "girl"
replace ypos = 10   if inlist(term, "gX_talking",    "gX_nb_2")
replace ypos = 11   if inlist(term, "gX_shouting",   "gX_nb_3")
replace ypos = 12   if inlist(term, "gX_walking",    "gX_nb_4")
replace ypos = 13   if inlist(term, "gX_untidiness", "gX_nb_5")
replace ypos = 14   if inlist(term, "gX_tardines",   "gX_nb_6")
replace ypos = 15   if inlist(term, "gX_teasing",    "gX_nb_7")

* navy diamond: behavior penalty among boys (B, girl = 0)
* cranberry circle: behavior penalty among girls relative to boys (girl x B)
* black square: well-behaved girl gap (girl, all misbehaviors = 0)
gen byte grp = 0 if fam == "main"
replace grp = 1 if fam == "inter"
replace grp = 2 if fam == "girl"

* x axis, the same in all four panels: -3.0 to 1.0 in steps of 0.5 (the essay figure uses -0.8 to 0.8; behavior penalties reach -2.6 SD)
local xa = -3.0
local xb =  1.0
local st =  0.5
quietly su lo
assert r(min) >= `xa'
quietly su hi
assert r(max) <= `xb'

* gray areas: beyond the design MDE of the row, from the MDE to the axis end
gen double lo_lo = `xa'
gen double lo_hi = max(-mde, `xa')
gen double hi_lo = min(mde, `xb')
gen double hi_hi = `xb'

* label of the estimate with stars at p < 0.01, 0.05, 0.1 (**, *, +), and H for Holm
gen star = cond(p < 0.01, "**", cond(p < 0.05, "*", cond(p < 0.1, "+", "")))
gen c_string = string(b_sd, "%4.2f") + star
replace c_string = "0.00" + star if substr(c_string, 1, 5) == "-0.00"
gen double hx = cond(b_sd < 0, lo - 0.025, hi + 0.025)
replace hx = max(min(hx, `xb'), `xa')
gen str8 hmark = cond(survives_holm == 1, "{bf:H}", "")

local YL 1 "Girl (well-behaved)" ///
    3 "1 misbehavior" 4 "2 misbehaviors" 5 "3 misbehaviors" 6 "4 misbehaviors" ///
    7 "5 misbehaviors" 8 "6 misbehaviors" ///
    10 "1 misbehavior × Girl" 11 "2 misbehaviors × Girl" 12 "3 misbehaviors × Girl" ///
    13 "4 misbehaviors × Girl" 14 "5 misbehaviors × Girl" 15 "       6 misbehaviors × Girl"

twoway ///
    (rbar lo_lo lo_hi ypos, horizontal barwidth(0.9) color("gs12%50") lcolor(none)) ///
    (rbar hi_lo hi_hi ypos, horizontal barwidth(0.9) color("gs12%50") lcolor(none)) ///
    (rcap hi lo ypos if grp==0, horizontal lcolor("navy") lwidth(medthin)) ///
    (scatter ypos b_sd if grp==0, msymbol(diamond) mcolor("navy") mlabel(c_string) mlabpos(12) mlabcolor(black) mlabsize(small)) ///
    (rcap hi lo ypos if grp==1, horizontal lcolor("cranberry") lwidth(medthin)) ///
    (scatter ypos b_sd if grp==1, msymbol(circle) mcolor("cranberry") mlabel(c_string) mlabpos(12) mlabcolor(black) mlabsize(small)) ///
    (rcap hi lo ypos if grp==2, horizontal lcolor("black") lwidth(medthin)) ///
    (scatter ypos b_sd if grp==2, msymbol(square) mcolor("black") msize(medlarge) mlabel(c_string) mlabpos(12) mlabcolor(black) mlabsize(small)) ///
    (scatter ypos hx if b_sd <  0, msymbol(none) mlabel(hmark) mlabposition(9) mlabgap(0) mlabsize(small) mlabcolor(black)) ///
    (scatter ypos hx if b_sd >= 0, msymbol(none) mlabel(hmark) mlabposition(3) mlabgap(0) mlabsize(small) mlabcolor(black)) ///
    , title("{bf:Behavior grade, frequency specification}", size(medium) span) ///
    ylabel(`YL', angle(0) labsize(medsmall) noticks nogrid) ///
    yscale(reverse range(0.4 15.6) noline) ytitle("") ///
    yline(2 9, lcolor("$C_GRID") lwidth(thin)) ///
    xscale(range(`xa' `xb')) ///
    xlabel(-3 -2.5 -2 -1.5 -1 -0.5 0 "0" 0.5 1, format(%4.1f) labsize(small) grid glwidth(vthin) glcolor(gs14)) ///
    xline(0, lpattern(dash) lcolor(red)) ///
    xtitle("Standardized coefficient (SD)", size(small)) ///
    legend(off) plotregion(lstyle(none)) graphregion(color(white)) ///
    ysize(6.4) xsize(5.8)

graph save Figure_K1_q3, replace

*-------------------------------------------------------------------------------
* PANEL: Behavior score, frequency specification
*-------------------------------------------------------------------------------
use Figure_K1_h2b, clear
keep if outcome == "bg_score" & spec == "frequency"

* row positions from top to bottom (the y axis is reversed): the gender gap at 1,
* gray line at 2, six behavior rows at 3 to 8, gray line at 9,
* six interaction rows at 10 to 15
gen double ypos = .
replace ypos = 3    if inlist(term, "talking",    "nb_2")
replace ypos = 4    if inlist(term, "shouting",   "nb_3")
replace ypos = 5    if inlist(term, "walking",    "nb_4")
replace ypos = 6    if inlist(term, "untidiness", "nb_5")
replace ypos = 7    if inlist(term, "tardines",   "nb_6")
replace ypos = 8    if inlist(term, "teasing",    "nb_7")
replace ypos = 1    if fam == "girl"
replace ypos = 10   if inlist(term, "gX_talking",    "gX_nb_2")
replace ypos = 11   if inlist(term, "gX_shouting",   "gX_nb_3")
replace ypos = 12   if inlist(term, "gX_walking",    "gX_nb_4")
replace ypos = 13   if inlist(term, "gX_untidiness", "gX_nb_5")
replace ypos = 14   if inlist(term, "gX_tardines",   "gX_nb_6")
replace ypos = 15   if inlist(term, "gX_teasing",    "gX_nb_7")

* navy diamond: behavior penalty among boys (B, girl = 0)
* cranberry circle: behavior penalty among girls relative to boys (girl x B)
* black square: well-behaved girl gap (girl, all misbehaviors = 0)
gen byte grp = 0 if fam == "main"
replace grp = 1 if fam == "inter"
replace grp = 2 if fam == "girl"

* x axis, the same in all four panels: -3.0 to 1.0 in steps of 0.5 (the essay figure uses -0.8 to 0.8; behavior penalties reach -2.6 SD)
local xa = -3.0
local xb =  1.0
local st =  0.5
quietly su lo
assert r(min) >= `xa'
quietly su hi
assert r(max) <= `xb'

* gray areas: beyond the design MDE of the row, from the MDE to the axis end
gen double lo_lo = `xa'
gen double lo_hi = max(-mde, `xa')
gen double hi_lo = min(mde, `xb')
gen double hi_hi = `xb'

* label of the estimate with stars at p < 0.01, 0.05, 0.1 (**, *, +), and H for Holm
gen star = cond(p < 0.01, "**", cond(p < 0.05, "*", cond(p < 0.1, "+", "")))
gen c_string = string(b_sd, "%4.2f") + star
replace c_string = "0.00" + star if substr(c_string, 1, 5) == "-0.00"
gen double hx = cond(b_sd < 0, lo - 0.025, hi + 0.025)
replace hx = max(min(hx, `xb'), `xa')
gen str8 hmark = cond(survives_holm == 1, "{bf:H}", "")

local YL 1 "Girl (well-behaved)" ///
    3 "1 misbehavior" 4 "2 misbehaviors" 5 "3 misbehaviors" 6 "4 misbehaviors" ///
    7 "5 misbehaviors" 8 "6 misbehaviors" ///
    10 "1 misbehavior × Girl" 11 "2 misbehaviors × Girl" 12 "3 misbehaviors × Girl" ///
    13 "4 misbehaviors × Girl" 14 "5 misbehaviors × Girl" 15 "       6 misbehaviors × Girl"

twoway ///
    (rbar lo_lo lo_hi ypos, horizontal barwidth(0.9) color("gs12%50") lcolor(none)) ///
    (rbar hi_lo hi_hi ypos, horizontal barwidth(0.9) color("gs12%50") lcolor(none)) ///
    (rcap hi lo ypos if grp==0, horizontal lcolor("navy") lwidth(medthin)) ///
    (scatter ypos b_sd if grp==0, msymbol(diamond) mcolor("navy") mlabel(c_string) mlabpos(12) mlabcolor(black) mlabsize(small)) ///
    (rcap hi lo ypos if grp==1, horizontal lcolor("cranberry") lwidth(medthin)) ///
    (scatter ypos b_sd if grp==1, msymbol(circle) mcolor("cranberry") mlabel(c_string) mlabpos(12) mlabcolor(black) mlabsize(small)) ///
    (rcap hi lo ypos if grp==2, horizontal lcolor("black") lwidth(medthin)) ///
    (scatter ypos b_sd if grp==2, msymbol(square) mcolor("black") msize(medlarge) mlabel(c_string) mlabpos(12) mlabcolor(black) mlabsize(small)) ///
    (scatter ypos hx if b_sd <  0, msymbol(none) mlabel(hmark) mlabposition(9) mlabgap(0) mlabsize(small) mlabcolor(black)) ///
    (scatter ypos hx if b_sd >= 0, msymbol(none) mlabel(hmark) mlabposition(3) mlabgap(0) mlabsize(small) mlabcolor(black)) ///
    , title("{bf:Behavior score, frequency specification}", size(medium) span) ///
    ylabel(`YL', angle(0) labsize(medsmall) noticks nogrid) ///
    yscale(reverse range(0.4 15.6) noline) ytitle("") ///
    yline(2 9, lcolor("$C_GRID") lwidth(thin)) ///
    xscale(range(`xa' `xb')) ///
    xlabel(-3 -2.5 -2 -1.5 -1 -0.5 0 "0" 0.5 1, format(%4.1f) labsize(small) grid glwidth(vthin) glcolor(gs14)) ///
    xline(0, lpattern(dash) lcolor(red)) ///
    xtitle("Standardized coefficient (SD)", size(small)) ///
    legend(off) plotregion(lstyle(none)) graphregion(color(white)) ///
    ysize(6.4) xsize(5.8)

graph save Figure_K1_q4, replace

* ---- legend, drawn once (the plots with if 1==0 only create the keys)
twoway ///
    (rbar lo_lo lo_hi ypos if 1==0, horizontal barwidth(0.9) color("gs12%50") lcolor(none)) ///
    (rcap hi lo ypos if 1==0, horizontal lcolor("navy") lwidth(medthin)) ///
    (scatter ypos b_sd if 1==0, msymbol(diamond) mcolor("navy")) ///
    (rcap hi lo ypos if 1==0, horizontal lcolor("cranberry") lwidth(medthin)) ///
    (scatter ypos b_sd if 1==0, msymbol(circle) mcolor("cranberry")) ///
    (rcap hi lo ypos if 1==0, horizontal lcolor("black") lwidth(medthin)) ///
    (scatter ypos b_sd if 1==0, msymbol(square) mcolor("black") msize(medlarge)) ///
    (scatter ypos b_sd if 1==0, msymbol(none)) ///
    , legend(order(3 "Behavior penalty among boys [{&beta}{sub:2}]" ///
                   5 "Behavior penalty among girls relative to boys [{&beta}{sub:3}]" ///
                   7 "Well-behaved girls relative to boys [{&beta}{sub:1}]" ///
                   6 "95% confidence interval" ///
                   1 "Beyond the design MDE at 80% power" ///
                   8 "{bf:H} Survives the Holm correction within its family") ///
           rows(3) size(vsmall) colgap(*2) symxsize(*0.5) pos(12) region(lcolor(none))) ///
    xscale(off) yscale(off) xlabel(none) ylabel(none) xtitle("") ytitle("") ///
    plotregion(style(none) margin(zero)) graphregion(color(white) margin(zero)) ///
    ysize(2.2) xsize(12.8) fysize(13) name(LEG, replace)

graph combine Figure_K1_q1.gph Figure_K1_q2.gph Figure_K1_q3.gph Figure_K1_q4.gph, ///
    cols(2) imargin(small) iscale(0.7) graphregion(color(white)) ///
    ysize(13.6) xsize(12.8) name(FOUR, replace)

graph combine FOUR LEG, cols(1) imargin(zero) graphregion(color(white)) ///
    note("All models include essay fixed effects (Equation 2 plus i.essay). ** p < 0.01, * p < 0.05, + p < 0.1, uncorrected.", size(vsmall)) ysize(15.2) xsize(12.8)

graph export "$FIG/Figure_K1.png", width(2800) replace
graph export "$FIG/Figure_K1.svg", replace

di as text _n "Done. Written to $FIG: Figure_K1.png"
log close f2
shellout using "$FIG/Figure_K1.png"
