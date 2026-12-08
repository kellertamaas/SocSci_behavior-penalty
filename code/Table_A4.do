*===============================================================================
* Table_A4.do
* Table A4. Balance check for the frequency of misbehaviors
*===============================================================================

* GLOBAL MACROS
if "$ROOT" == "" global ROOT "C:/path/to/SocSci_behavior-penalty"
global DATA "$ROOT/data"
global TAB  "$ROOT/output/tables"
global TMP "`c(tmpdir)'"
global LOGS "$ROOT/logs"

version 19
clear all
set more off
set linesize 120

foreach d in logs output output/figures output/tables output/estimates {
    capture mkdir "$ROOT/`d'"
}


capture log close _all
log using "$LOGS/Table_A4.log", text replace

use "$DATA/experiment_clean_labeled_3v.dta" , clear
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm
assert _N == 2025

tab nb, ge(nb_)

regress  nb_1 girl, cluster(token)
	outreg2 using "$TMP/Table_A4.xls",  dec(2) alpha(0.01,0.05,0.1) symbol(**, *, +)  replace
foreach y in  nb_2 nb_3 nb_4 nb_5 nb_6 nb_7 {
	regress `y' girl , cluster(token)
	outreg2 using "$TMP/Table_A4.xls",  dec(2) alpha(0.01,0.05,0.1) symbol(**, *, +)  append
}

* outreg2 writes to the temporary folder; copy the finished table to the output folder
copy "$TMP/Table_A4.xls" "$TAB/Table_A4.xls", replace
copy "$TMP/Table_A4.txt" "$TAB/Table_A4.txt", replace

log close
shellout using "$TAB/Table_A4.xls"
