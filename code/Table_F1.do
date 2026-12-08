*===============================================================================
* Table_F1.do
* Table F1. Minimum detectable effects (SD) at 80 percent power and a 5 percent two-sided test
*===============================================================================

* GLOBAL MACROS
if "$ROOT" == "" global ROOT "C:/path/to/SocSci_behavior-penalty"
global DATA "$ROOT/data"
global TAB  "$ROOT/output/tables"
global EST  "$ROOT/output/estimates"
global LOGS "$ROOT/logs"
global NCL  368
global VIFG 1.3125

version 19
clear all
set more off
set linesize 120

foreach d in logs output output/figures output/tables output/estimates {
    capture mkdir "$ROOT/`d'"
}


capture log close _all
log using "$LOGS/Table_F1.log", text replace

use "$DATA/experiment_clean_labeled_3v.dta", clear
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm
assert _N == 2025

scalar KMUL = invt($NCL-1, 0.975) + invt($NCL-1, 0.80)
scalar SV   = sqrt($VIFG)

*-------------------------------------------------------------------------------
* Gender main effect
*-------------------------------------------------------------------------------
quietly count if girl == 1
scalar NG = r(N)
scalar NB = _N - NG
scalar MDEG = KMUL * sqrt(1/NG + 1/NB)

*-------------------------------------------------------------------------------
* Talking out of turn (the example in the text)
*-------------------------------------------------------------------------------
quietly count if talking == 1
scalar T1 = r(N)
quietly count if talking == 0
scalar T0 = r(N)
scalar MDET = KMUL * sqrt(1/T1 + 1/T0) * SV

*-------------------------------------------------------------------------------
* Domain specification: cell sizes of gender x indicator, six domains
*-------------------------------------------------------------------------------
preserve
keep girl talking shouting walking untidiness tardines teasing
rename (talking shouting walking untidiness tardines teasing) (d1 d2 d3 d4 d5 d6)
gen id = _n
reshape long d, i(id) j(dom)
contract dom d girl, freq(n)
gen cell = 2*d + girl
drop d girl
reshape wide n, i(dom) j(cell)
gen side0 = n0 + n1
gen side1 = n2 + n3
gen mde_main = KMUL * sqrt(1/side0 + 1/side1) * SV
gen mde_gap  = KMUL * sqrt(1/n2 + 1/n3) * SV
gen mde_int  = KMUL * sqrt(1/n0 + 1/n1 + 1/n2 + 1/n3) * SV
quietly summarize side0
scalar SMIN = r(min)
scalar SMAX = r(max)
quietly summarize side1
scalar SMIN = min(SMIN, r(min))
scalar SMAX = max(SMAX, r(max))
quietly summarize mde_main
scalar DMAIN = r(max)
quietly summarize mde_gap
scalar DGAP = r(mean)
quietly summarize mde_int
scalar DINT = r(mean)
* mean cell size of the 24 domain x gender x indicator cells (the "about 506" of the text)
scalar CELLM = (n0[1] + n1[1] + n2[1] + n3[1]) / 4
quietly summarize n0
scalar CELLS = r(sum)
quietly summarize n1
scalar CELLS = CELLS + r(sum)
quietly summarize n2
scalar CELLS = CELLS + r(sum)
quietly summarize n3
scalar CELLS = CELLS + r(sum)
scalar CELLM = CELLS / 24
* range of the cell sizes (girls and boys with the behavior; all four cells)
quietly summarize n2
scalar GMIN = r(min)
scalar GMAX = r(max)
quietly summarize n3
scalar GMIN = min(GMIN, r(min))
scalar GMAX = max(GMAX, r(max))
egen cmin = rowmin(n0 n1 n2 n3)
egen cmax = rowmax(n0 n1 n2 n3)
quietly summarize cmin
scalar CMIN = r(min)
quietly summarize cmax
scalar CMAX = r(max)
restore

*-------------------------------------------------------------------------------
* Frequency specification: cell sizes of gender x number of misbehaviors
*-------------------------------------------------------------------------------
preserve
contract nb girl, freq(n)
reshape wide n, i(nb) j(girl)         // n0 = boys, n1 = girls
quietly summarize n0 if nb == 0
scalar R0 = r(mean)
quietly summarize n1 if nb == 0
scalar R1 = r(mean)
gen tot = n0 + n1
gen mde_gap  = KMUL * sqrt(1/n0 + 1/n1)
gen mde_main = KMUL * sqrt(1/(R0+R1) + 1/tot) if nb >= 1
gen mde_int  = KMUL * sqrt(1/R0 + 1/R1 + 1/n0 + 1/n1) if nb >= 1
quietly summarize tot if nb >= 1
scalar FTMIN = r(min)
scalar FTMAX = r(max)
quietly summarize mde_main
scalar FMMIN = r(min)
scalar FMMAX = r(max)
quietly summarize mde_gap
scalar FGMIN = r(min)
scalar FGMAX = r(max)
quietly summarize mde_int
scalar FIMIN = r(min)
scalar FIMAX = r(max)
* range of the sizes of the girl and boy groups at one misbehavior frequency
quietly summarize n0 if nb >= 1
scalar FCMIN = r(min)
scalar FCMAX = r(max)
quietly summarize n1 if nb >= 1
scalar FCMIN = min(FCMIN, r(min))
scalar FCMAX = max(FCMAX, r(max))
restore

*-------------------------------------------------------------------------------
* Checks: rounded values agree with the values quoted in the manuscript
*-------------------------------------------------------------------------------
assert string(MDEG, "%4.2f") == "0.12"
assert string(DMAIN, "%4.2f") == "0.14"
assert string(MDET, "%4.2f") == "0.14"
assert string(FMMIN, "%4.2f") == "0.23" & string(FMMAX, "%4.2f") == "0.24"
assert string(FGMIN, "%4.2f") == "0.32" & string(FGMAX, "%4.2f") == "0.34"
assert string(KMUL * sqrt(2/506) * SV, "%4.2f") == "0.20"
assert string(KMUL * sqrt(4/506) * SV, "%4.2f") == "0.29"
assert string(FIMIN, "%4.2f") == "0.46" & string(FIMAX, "%4.2f") == "0.48"
assert round(CELLM) == 506
di as text "All checks passed. MDEG " MDEG "  DMAIN " DMAIN "  FM " FMMIN " " FMMAX "  FG " FGMIN " " FGMAX "  FI " FIMIN " " FIMAX

*-------------------------------------------------------------------------------
* Table F1: one row per comparison (same scalars as the text of Appendix F)
*-------------------------------------------------------------------------------
assert R0 + R1 == 277
* text pieces for the table
local ng   = string(NG, "%9.0fc")
local nb   = string(NB, "%9.0fc")
local mg   = string(MDEG, "%4.2f")
local t1   = string(T1, "%9.0fc")
local t0   = string(T0, "%9.0fc")
local mt   = string(MDET, "%4.2f")
local ftmin = string(FTMIN, "%9.0fc")
local ftmax = string(FTMAX, "%9.0fc")
local r0   = string(R0, "%9.0fc")
local r1   = string(R1, "%9.0fc")
local rt   = string(R0 + R1, "%9.0fc")
local fmmin = string(FMMIN, "%4.2f")
local fmmax = string(FMMAX, "%4.2f")
local fgmin = string(FGMIN, "%4.2f")
local fgmax = string(FGMAX, "%4.2f")
local fimin = string(FIMIN, "%4.2f")
local fimax = string(FIMAX, "%4.2f")
local m0   = string(KMUL * sqrt(1/R0 + 1/R1), "%4.2f")
local cm   = string(CELLM, "%9.0f")
local dg   = string(KMUL * sqrt(2/CELLM) * SV, "%4.2f")
local di   = string(KMUL * sqrt(4/CELLM) * SV, "%4.2f")
local k    = string(KMUL, "%4.3f")
local fcmin = string(FCMIN, "%9.0f")
local fcmax = string(FCMAX, "%9.0f")
local famin = string(min(FCMIN, R0, R1), "%9.0f")
local famax = string(max(FCMAX, R0, R1), "%9.0f")
local gmin = string(GMIN, "%9.0f")
local gmax = string(GMAX, "%9.0f")
local cmin = string(CMIN, "%9.0f")
local cmax = string(CMAX, "%9.0f")

postfile TF byte ord str60 comp str12 spec str60 groups str90 sizes str14 mdev using "$EST/Table_F1.dta", replace
post TF (1)  ("Main effects") ("") ("") ("") ("")
post TF (2)  ("Gender, π₁ (Equation 1)") ("Both") ("Girls vs boys") ("`ng' vs `nb'") ("`mg'")
post TF (3)  ("Behavior, one domain") ("Domain") ("Committed vs not committed") ("`t1' vs `t0'") ("`mt'")
post TF (4)  ("Behavior, one frequency") ("Frequency") ("One frequency vs no misbehavior") ("range `ftmin'–`ftmax' vs `rt'") ("`fmmin'–`fmmax'")
post TF (5)  ("Gender gaps") ("") ("") ("") ("")
post TF (6)  ("No misbehavior, β₁") ("Frequency") ("Girls vs boys") ("`r1' vs `r0'") ("`m0'")
post TF (7)  ("One frequency, β₁ + β₃") ("Frequency") ("Girls vs boys") ("range `famin'–`famax' at a given frequency") ("`fgmin'–`fgmax'")
post TF (8)  ("One misbehavior, one domain") ("Domain") ("Girls vs boys") ("about `cm' vs about `cm' (range `gmin'–`gmax')") ("`dg'")
post TF (9)  ("Interactions, β₃") ("") ("") ("") ("")
post TF (10) ("Gender × one domain") ("Domain") ("Four groups: girls and boys, with and without the behavior") ("about `cm' each (range `cmin'–`cmax')") ("`di'")
post TF (11) ("Gender × one frequency") ("Frequency") ("Four of the fourteen gender-by-frequency groups") ("`r1' and `r0' at no misbehavior; range `fcmin'–`fcmax' at a given frequency above zero") ("`fimin'–`fimax'")
postclose TF

use "$EST/Table_F1.dta", clear
sort ord
export delimited using "$EST/Table_F1.csv", replace
drop ord
rename comp Comparison
rename spec Specification
rename groups Groups_compared
rename sizes Group_sizes
rename mdev MDE

putdocx begin, font("Times New Roman", 10)
putdocx paragraph
putdocx text ("Table F1. Minimum detectable effects (SD) at 80 percent power and a 5 percent two-sided test"), bold
putdocx table tbl = data(Comparison Specification Groups_compared Group_sizes MDE), varnames layout(fixed) width(6.5in)
putdocx table tbl(1, 3) = ("Groups compared")
putdocx table tbl(1, 4) = ("Group sizes")
putdocx table tbl(1, 5) = ("MDE (SD)")
putdocx table tbl(., .), border(all, nil) font("Times New Roman", 9) valign(center)
putdocx table tbl(., 1), width(1.6in)
putdocx table tbl(., 2), width(0.8in)
putdocx table tbl(., 3), width(1.9in)
putdocx table tbl(., 4), width(1.3in) halign(center)
putdocx table tbl(., 5), width(0.9in) halign(center)
putdocx table tbl(1, .), border(top, single) border(bottom, single) bold shading("e7e6e6")
putdocx table tbl(11, .), border(bottom, single)
putdocx table tbl(2, .), bold shading("f2f2f2")
putdocx table tbl(6, .), bold shading("f2f2f2")
putdocx table tbl(10, .), bold shading("f2f2f2")
putdocx paragraph
putdocx text ("Note: The outcome is standardized. MDE = `k' × √(Σ 1/n) over the groups compared, multiplied by 1.15 (√1.3125) in the domain specification. Group sizes are the realized sample sizes; the cells of the domain specification are the 24 gender by behavior-domain cells (mean size `cm'). Ranges give the smallest and largest value across the six domains or the frequencies; the range at a given frequency covers girls and boys at one to six misbehaviors. Every behavior domain gives the same MDE as talking out of turn to two decimals."), font("Times New Roman", 9)
putdocx save "$TAB/Table_F1.docx", replace
log close
shellout using "$TAB/Table_F1.docx"
