*===============================================================================
* Table_A1.do
* Table A1. Differences between non-sample and sample schools, KIFIR data (2024)
*===============================================================================

* GLOBAL MACROS
if "$ROOT" == "" global ROOT "C:/path/to/SocSci_behavior-penalty"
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
log using "$LOGS/Table_A1.log", text replace

* De-identified school-level data (one row per school); see README.md. Conventional standard errors, not clustered.
use "$ROOT/data/Table_A1.dta", clear

* Column order follows Table A1 (columns 1-16)
local cols study_places classrooms sports_hall library science_lab region_budapest region_del_alfold region_del_dunantul region_kozep_dunantul region_nyugat_dunantul region_pest region_eszak_alfold region_eszak_magyarorszag fin_state fin_church fin_private

local first = 1
foreach y of local cols {
    regress `y' sample
    matrix b = e(b)
    local est = b[1,1]
    quietly summarize `y' if e(sample)
    local sd : display %4.2f r(sd)
    local eff : display %4.2f `est' / `sd'                // effect size = coefficient / SD of the variable
    if `first' {
        outreg2 using "$TMP/Table_A1.xls", label dec(2) alpha(0.01, 0.05, 0.1) symbol(**, *, +) addtext(EffSize, `eff') replace
        local first = 0
    }
    else {
        outreg2 using "$TMP/Table_A1.xls", label dec(2) alpha(0.01, 0.05, 0.1) symbol(**, *, +) addtext(EffSize, `eff') append
    }
}

* Non-sample and sample means shown in the table
foreach y of local cols {
    quietly summarize `y' if sample == 0
    local m0 : display %6.2f r(mean)
    quietly summarize `y' if sample == 1
    local m1 : display %6.2f r(mean)
    display as text "`y': non-sample mean = `m0', sample mean = `m1'"
}

* outreg2 writes to the temporary folder; copy the finished table to the output folder
copy "$TMP/Table_A1.xls" "$TAB/Table_A1.xls", replace
copy "$TMP/Table_A1.txt" "$TAB/Table_A1.txt", replace

log close
