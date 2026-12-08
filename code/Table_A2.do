*===============================================================================
* Table_A2.do
* Table A2. Characteristics of sample schools relative to all Hungarian primary schools, NABC data (2022)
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
log using "$LOGS/Table_A2.log", text replace

* De-identified school-level data (one row per school site); see README.md. Standard errors clustered by school_id.
use "$ROOT/data/Table_A2.dta", clear

* Column order follows Table A2 (columns 1-8)
local cols very_rich very_poor roma test_score settle_village settle_town settle_county_seat settle_budapest

local first = 1
foreach y of local cols {
    regress `y' sample, cluster(school_id)
    matrix b = e(b)
    local est = b[1,1]
    quietly summarize `y' if e(sample)
    local sd : display %4.2f r(sd)
    local eff : display %4.2f `est' / `sd'                // effect size = coefficient / SD of the variable
    if `first' {
        outreg2 using "$TMP/Table_A2.xls", label dec(2) alpha(0.01, 0.05, 0.1) symbol(**, *, +) addtext(EffSize, `eff') replace
        local first = 0
    }
    else {
        outreg2 using "$TMP/Table_A2.xls", label dec(2) alpha(0.01, 0.05, 0.1) symbol(**, *, +) addtext(EffSize, `eff') append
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
copy "$TMP/Table_A2.xls" "$TAB/Table_A2.xls", replace
copy "$TMP/Table_A2.txt" "$TAB/Table_A2.txt", replace

log close
