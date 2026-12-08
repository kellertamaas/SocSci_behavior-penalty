*===============================================================================
* Table_1.do
* Table 1. Descriptive statistics of the outcome variables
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


capture log close t1
log using "$LOGS/Table_1.log", text replace name(t1)

use "$DATA/experiment_clean_labeled_3v.dta", clear
* check: girl = 1 for a girl name
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm

tabstat bg bg_score wg wg_score, statistics(mean sd min max n) columns(statistics) save
matrix T = r(StatTotal)'

putexcel set "$TAB/Table_1.xlsx", replace sheet("Table 1")
putexcel A1 = "Table 1. Descriptive statistics of the outcome variables"
putexcel A3 = "Outcome" B3 = "Mean" C3 = "SD" D3 = "Min" E3 = "Max" F3 = "N"
putexcel A4 = "Behavior grade (2 to 5)"
putexcel A5 = "Behavior score (0 to 100)"
putexcel A6 = "Essay grade (1 to 5)"
putexcel A7 = "Essay score (0 to 100)"
putexcel B4 = matrix(T), nformat(0.00)
putexcel D4:E7, nformat(0)
putexcel F4:F7, nformat(#,##0)
putexcel clear

log close t1
shellout using "$TAB/Table_1.xlsx"
