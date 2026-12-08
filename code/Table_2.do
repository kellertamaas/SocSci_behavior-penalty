*===============================================================================
* Table_2.do
* Table 2. Gender differences in behavior and essay outcomes, regression coefficients
*===============================================================================

* GLOBAL MACROS
if "$ROOT" == "" global ROOT "C:/path/to/SocSci_behavior-penalty"
global DATA "$ROOT/data"
global TAB  "$ROOT/output/tables"
global LOGS "$ROOT/logs"

version 19
clear all
set more off
set linesize 120

foreach d in logs output output/figures output/tables output/estimates {
    capture mkdir "$ROOT/`d'"
}


capture log close t2
log using "$LOGS/Table_2.log", text replace name(t2)

use "$DATA/experiment_clean_labeled_3v.dta", clear
* check: girl = 1 for a girl name
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm

* z-standardized over all non-missing assessments
egen z_bg       = std(bg)
egen z_bg_score = std(bg_score)
egen z_wg       = std(wg)
egen z_wg_score = std(wg_score)

putexcel set "$TAB/Table_2.xlsx", replace sheet("Table 2")
putexcel A1 = "Table 2. Gender differences in behavior and essay outcomes, regression coefficients (standard errors in parentheses)"
putexcel A3 = "" B3 = "(1)" C3 = "(2)" D3 = "(3)" E3 = "(4)"
putexcel A4 = "" B4 = "Behavior grade" C4 = "Behavior score" D4 = "Essay grade" E4 = "Essay score"
putexcel A5 = "Girl"
putexcel A7 = "Constant (mean among boys)"
putexcel A9 = "Observations"
putexcel A10 = "R-squared"
putexcel A11 = "Robust standard errors, clustered at the teacher level, in parentheses"

regress z_bg girl, cluster(token)
putexcel B5 = (_b[girl]), nformat(0.00)
putexcel B6 = ("(" + strofreal(_se[girl], "%4.2f") + ")")
putexcel B7 = (_b[_cons]), nformat(0.00)
putexcel B8 = ("(" + strofreal(_se[_cons], "%4.2f") + ")")
putexcel B9 = (e(N)), nformat(#,##0)
putexcel B10 = (e(r2)), nformat(0.00)

regress z_bg_score girl, cluster(token)
putexcel C5 = (_b[girl]), nformat(0.00)
putexcel C6 = ("(" + strofreal(_se[girl], "%4.2f") + ")")
putexcel C7 = (_b[_cons]), nformat(0.00)
putexcel C8 = ("(" + strofreal(_se[_cons], "%4.2f") + ")")
putexcel C9 = (e(N)), nformat(#,##0)
putexcel C10 = (e(r2)), nformat(0.00)

regress z_wg girl, cluster(token)
putexcel D5 = (_b[girl]), nformat(0.00)
putexcel D6 = ("(" + strofreal(_se[girl], "%4.2f") + ")")
putexcel D7 = (_b[_cons]), nformat(0.00)
putexcel D8 = ("(" + strofreal(_se[_cons], "%4.2f") + ")")
putexcel D9 = (e(N)), nformat(#,##0)
putexcel D10 = (e(r2)), nformat(0.00)

regress z_wg_score girl, cluster(token)
putexcel E5 = (_b[girl]), nformat(0.00)
putexcel E6 = ("(" + strofreal(_se[girl], "%4.2f") + ")")
putexcel E7 = (_b[_cons]), nformat(0.00)
putexcel E8 = ("(" + strofreal(_se[_cons], "%4.2f") + ")")
putexcel E9 = (e(N)), nformat(#,##0)
putexcel E10 = (e(r2)), nformat(0.00)
putexcel clear

log close t2
shellout using "$TAB/Table_2.xlsx"
