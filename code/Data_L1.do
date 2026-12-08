*===============================================================================
* Data_L1.do
* Analysis file of the Hungarian grading experiment with in-service teachers (Appendix L)
*===============================================================================

* GLOBAL MACROS
global ESRD "C:/path/to/raw data of the earlier experiment"
if "$ROOT" == "" global ROOT "C:/path/to/SocSci_behavior-penalty"
global LOGS "$ROOT/logs"
global OSF  "$ESRD/discrimdata_OSF.dta"
global RAW  "$ESRD/discrimdata_5March2022.dta"
global CLEAN "$ROOT/data/Appendix_L_experiment_clean_1v.dta"
global LOG  "`c(tmpdir)'/Data_L1.log"
global SEED 20261126

version 19
clear all
set more off
set linesize 120
capture log close _all
log using "$LOG", text replace

*------------------------------------------------------------------------------
* 1. Fictive names from the raw file: student k of the teacher is test_id (literacy) or test_id - 6 (math)
*------------------------------------------------------------------------------
use "$RAW", clear
gen byte pos = test_id
replace pos = test_id - 6 if test_id >= 7
gen str100 fullname = ""
replace fullname = attribute_20 if pos == 1
replace fullname = attribute_30 if pos == 2
replace fullname = attribute_40 if pos == 3
replace fullname = attribute_50 if pos == 4
replace fullname = attribute_60 if pos == 5
replace fullname = attribute_70 if pos == 6
assert fullname != ""
gen str30 first = word(fullname, 2)
keep id test_id first
tempfile names
save `names'

*------------------------------------------------------------------------------
* 2. Analysis file, merged with the names
*------------------------------------------------------------------------------
use "$OSF", clear
merge 1:1 id test_id using `names'
assert _merge == 3
drop _merge

* coding check: boy = 1 for the eleven boy names, girl = 1 for the twelve girl names
assert (male == 1) == (inlist(first, "Armandó", "Bence", "Dániel", "Dávid", "Kevin", "Krisztofer") | inlist(first, "Máté", "Rafael", "Renátó", "Rikárdó", "Ádám"))
gen byte girl = 1 - male
assert (girl == 1) == (inlist(first, "Boglárka", "Dzsenifer", "Dzsesszika", "Eszter", "Lili", "Melissza") | inlist(first, "Ramóna", "Réka", "Tifani", "Vanessza", "Viktória", "Zsófia"))
assert (Roma == 1) == (inlist(first, "Armandó", "Dzsenifer", "Dzsesszika", "Kevin", "Krisztofer", "Melissza") | inlist(first, "Rafael", "Ramóna", "Renátó", "Rikárdó", "Tifani", "Vanessza"))

*------------------------------------------------------------------------------
* 3. Anonymized school identifier (random order, fixed seed)
*------------------------------------------------------------------------------
preserve
keep school
duplicates drop
set seed $SEED
gen double u = runiform()
sort u
gen int school_id = _n
keep school school_id
tempfile schools
save `schools'
restore
merge m:1 school using `schools'
assert _merge == 3
drop _merge

*------------------------------------------------------------------------------
* 4. Variables for the repository
*------------------------------------------------------------------------------
rename id teacher_id
rename totalpoint test_score
drop roma                          // school-level Roma share, not part of the repository file
rename Roma roma
gen byte subject = math
keep teacher_id school_id test_id test_score subject girl roma grade
order teacher_id school_id test_id test_score subject girl roma grade

label variable teacher_id  "Teacher ID"
label variable school_id   "School ID (anonymized, random order)"
label variable test_id     "Original student test (1 to 6 literacy, 7 to 12 mathematics)"
label variable test_score  "Original test score (points of the real student test)"
label variable subject     "Subject of the test"
label variable girl        "Gender of the fictive name (1 = girl)"
label variable roma        "Ethnicity of the fictive name (1 = Roma-sounding name)"
label variable grade       "Grade assigned by the teacher (1 to 5)"
label define subject 0 "Hungarian literacy" 1 "Mathematics"
label values subject subject
label define girl 0 "Boy name" 1 "Girl name"
label values girl girl
label define roma 0 "Non-Roma name" 1 "Roma name"
label values roma roma
label data "Hungarian grading experiment with fictive names"
notes drop _dta
notes: Each teacher graded six tests of one subject. Gender and ethnicity of the fictive name were randomized.
notes: Gender coding verified against the fictive first names of the raw data (assertions in Data_L1.do).

isid teacher_id test_id
sort teacher_id test_id
compress
describe
summarize
tabulate subject girl
codebook teacher_id school_id, compact
save "$CLEAN", replace

log close
copy "$LOG" "$LOGS/Data_L1.log", replace
