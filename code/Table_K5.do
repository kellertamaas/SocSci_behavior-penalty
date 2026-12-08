*===============================================================================
* Table_K5.do
* Table K5. Gender gap with essay fixed effects and the essay of the preceding student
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
log using "$LOGS/Table_K5.log", text replace

use "$DATA/experiment_clean_labeled_3v.dta", clear
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm
assert _N == 2025

* outcomes z-standardized over all assessments, as in Table 2
egen z_bg       = std(bg)
egen z_bg_score = std(bg_score)
egen z_wg       = std(wg)
egen z_wg_score = std(wg_score)

* essay of the student assessed immediately before by the same teacher (position in the sequence = student)
egen tid = group(token)
isid tid student
xtset tid student
gen l_essay = l.essay
tab student if missing(l_essay)
assert missing(l_essay) if student == 1

* (1) Table 2 specification, (2) + essay fixed effects, (3) + essay fixed effects and the preceding essay
* the preceding essay is missing for the first student of each teacher, so column (3) has fewer observations
regress z_bg girl, cluster(token)
	outreg2 using "$TMP/Table_K5.xls", dec(2) alpha(0.01,0.05,0.1) symbol(**, *, +) keep(girl) ctitle("Behavior grade (1)") addtext(Essay fixed effects, No, Preceding essay, No) addstat(Teachers, e(N_clust)) replace
regress z_bg girl i.essay, cluster(token)
	outreg2 using "$TMP/Table_K5.xls", dec(2) alpha(0.01,0.05,0.1) symbol(**, *, +) keep(girl) ctitle("Behavior grade (2)") addtext(Essay fixed effects, Yes, Preceding essay, No) addstat(Teachers, e(N_clust)) append
regress z_bg girl i.essay i.l_essay, cluster(token)
	testparm i.l_essay
	outreg2 using "$TMP/Table_K5.xls", dec(2) alpha(0.01,0.05,0.1) symbol(**, *, +) keep(girl) ctitle("Behavior grade (3)") addtext(Essay fixed effects, Yes, Preceding essay, Yes) addstat(Teachers, e(N_clust), p joint test preceding essay, r(p)) append

regress z_bg_score girl, cluster(token)
	outreg2 using "$TMP/Table_K5.xls", dec(2) alpha(0.01,0.05,0.1) symbol(**, *, +) keep(girl) ctitle("Behavior score (1)") addtext(Essay fixed effects, No, Preceding essay, No) addstat(Teachers, e(N_clust)) append
regress z_bg_score girl i.essay, cluster(token)
	outreg2 using "$TMP/Table_K5.xls", dec(2) alpha(0.01,0.05,0.1) symbol(**, *, +) keep(girl) ctitle("Behavior score (2)") addtext(Essay fixed effects, Yes, Preceding essay, No) addstat(Teachers, e(N_clust)) append
regress z_bg_score girl i.essay i.l_essay, cluster(token)
	testparm i.l_essay
	outreg2 using "$TMP/Table_K5.xls", dec(2) alpha(0.01,0.05,0.1) symbol(**, *, +) keep(girl) ctitle("Behavior score (3)") addtext(Essay fixed effects, Yes, Preceding essay, Yes) addstat(Teachers, e(N_clust), p joint test preceding essay, r(p)) append

regress z_wg girl, cluster(token)
	outreg2 using "$TMP/Table_K5.xls", dec(2) alpha(0.01,0.05,0.1) symbol(**, *, +) keep(girl) ctitle("Essay grade (1)") addtext(Essay fixed effects, No, Preceding essay, No) addstat(Teachers, e(N_clust)) append
regress z_wg girl i.essay, cluster(token)
	outreg2 using "$TMP/Table_K5.xls", dec(2) alpha(0.01,0.05,0.1) symbol(**, *, +) keep(girl) ctitle("Essay grade (2)") addtext(Essay fixed effects, Yes, Preceding essay, No) addstat(Teachers, e(N_clust)) append
regress z_wg girl i.essay i.l_essay, cluster(token)
	testparm i.l_essay
	outreg2 using "$TMP/Table_K5.xls", dec(2) alpha(0.01,0.05,0.1) symbol(**, *, +) keep(girl) ctitle("Essay grade (3)") addtext(Essay fixed effects, Yes, Preceding essay, Yes) addstat(Teachers, e(N_clust), p joint test preceding essay, r(p)) append

regress z_wg_score girl, cluster(token)
	outreg2 using "$TMP/Table_K5.xls", dec(2) alpha(0.01,0.05,0.1) symbol(**, *, +) keep(girl) ctitle("Essay score (1)") addtext(Essay fixed effects, No, Preceding essay, No) addstat(Teachers, e(N_clust)) append
regress z_wg_score girl i.essay, cluster(token)
	outreg2 using "$TMP/Table_K5.xls", dec(2) alpha(0.01,0.05,0.1) symbol(**, *, +) keep(girl) ctitle("Essay score (2)") addtext(Essay fixed effects, Yes, Preceding essay, No) addstat(Teachers, e(N_clust)) append
regress z_wg_score girl i.essay i.l_essay, cluster(token)
	testparm i.l_essay
	outreg2 using "$TMP/Table_K5.xls", dec(2) alpha(0.01,0.05,0.1) symbol(**, *, +) keep(girl) ctitle("Essay score (3)") addtext(Essay fixed effects, Yes, Preceding essay, Yes) addstat(Teachers, e(N_clust), p joint test preceding essay, r(p)) append

* gender gap of columns (2) on the sample of column (3), to separate the sample change from the added control
regress z_wg girl i.essay if !missing(l_essay), cluster(token)
regress z_bg girl i.essay if !missing(l_essay), cluster(token)

* direction of the preceding-essay effect: quality of the preceding essay (0 weak, 1 medium, 2 good) with essay fixed effects
gen l_quality = l.essay_quality
regress z_wg girl i.essay l_quality, cluster(token)
regress z_wg_score girl i.essay l_quality, cluster(token)
regress z_bg girl i.essay l_quality, cluster(token)
regress z_bg_score girl i.essay l_quality, cluster(token)

* outreg2 writes to the temporary folder; copy the finished table to the output folder
copy "$TMP/Table_K5.xls" "$TAB/Table_K5.xls", replace
copy "$TMP/Table_K5.txt" "$TAB/Table_K5.txt", replace

log close
shellout using "$TAB/Table_K5.xls"
