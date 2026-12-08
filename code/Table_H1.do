*==============================================================================*
* Table_H1.do
* Table H1. F-tests of gender and its interactions with behavior (Equation 2, domain and frequency specifications),
*           Holm correction over the eight tests
* Data:   experiment_clean_labeled_3v.dta
* Output: output/tables/Table_H1.docx (copy-ready), output/tables/Table_H1.csv, logs/Table_H1.log
* Only the two tests reported in the text: (B) girl dummy + six interactions, (C) six interactions only.
* Only the Holm correction is computed.
*==============================================================================*

* ---- globals ----------------------------------------------------------------
if "$ROOT" == "" global ROOT "C:/path/to/SocSci_behavior-penalty"
global OUTF "$ROOT/output/tables"
global DATA "$ROOT/data/experiment_clean_labeled_3v.dta"
global LOG  "$ROOT/logs/Table_H1.log"
global TMP1 "$ROOT/output/estimates/Table_H1_cells.dta"

version 19
clear all
set more off
set linesize 120
capture log close _all
log using "$LOG", text replace

*------------------------------------------------------------------------------
* 1. Data and gender coding check
*------------------------------------------------------------------------------
use "$DATA", clear
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia") // girl = 1 for a girl name
drop _nm

*------------------------------------------------------------------------------
* 2. Preregistered right-hand side (no controls, no teacher fixed effects, raw outcomes)
*    Equation (2), domain specification: girl, six behavior indicators, six girl x behavior interactions
*    Equation (2), frequency specification: girl, dummies for 1 to 6 misbehaviors, six interactions
*------------------------------------------------------------------------------
gen byte gX_talking    = girl * talking
gen byte gX_shouting   = girl * shouting
gen byte gX_walking    = girl * walking
gen byte gX_untidiness = girl * untidiness
gen byte gX_tardines   = girl * tardines
gen byte gX_teasing    = girl * teasing

tabulate nb, generate(nb_)           // nb_1 = no misbehavior (reference), nb_2 to nb_7 = 1 to 6
gen byte gn_2 = girl * nb_2
gen byte gn_3 = girl * nb_3
gen byte gn_4 = girl * nb_4
gen byte gn_5 = girl * nb_5
gen byte gn_6 = girl * nb_6
gen byte gn_7 = girl * nb_7

*------------------------------------------------------------------------------
* 3. The eight F-tests (four outcomes x two specifications), two tests each
*    B (7 restrictions): girl + six interactions; C (6 restrictions): six interactions only
*    Confirmatory test of the plan: Equation (2), essay grade (wg), 5 percent level
*------------------------------------------------------------------------------
postfile PF str10 spec str9 yvar int ord double(N dfB FB pB dfC FC pC) using "$TMP1", replace

quietly regress wg girl talking shouting walking untidiness tardines teasing gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing, cluster(token)
local n = e(N)
quietly test girl gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing
local dfb = r(df)
local fb  = r(F)
local pb  = r(p)
quietly test gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing
post PF ("domain") ("wg") (1) (`n') (`dfb') (`fb') (`pb') (r(df)) (r(F)) (r(p))

quietly regress wg_score girl talking shouting walking untidiness tardines teasing gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing, cluster(token)
local n = e(N)
quietly test girl gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing
local dfb = r(df)
local fb  = r(F)
local pb  = r(p)
quietly test gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing
post PF ("domain") ("wg_score") (2) (`n') (`dfb') (`fb') (`pb') (r(df)) (r(F)) (r(p))

quietly regress bg girl talking shouting walking untidiness tardines teasing gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing, cluster(token)
local n = e(N)
quietly test girl gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing
local dfb = r(df)
local fb  = r(F)
local pb  = r(p)
quietly test gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing
post PF ("domain") ("bg") (3) (`n') (`dfb') (`fb') (`pb') (r(df)) (r(F)) (r(p))

quietly regress bg_score girl talking shouting walking untidiness tardines teasing gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing, cluster(token)
local n = e(N)
quietly test girl gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing
local dfb = r(df)
local fb  = r(F)
local pb  = r(p)
quietly test gX_talking gX_shouting gX_walking gX_untidiness gX_tardines gX_teasing
post PF ("domain") ("bg_score") (4) (`n') (`dfb') (`fb') (`pb') (r(df)) (r(F)) (r(p))

quietly regress wg girl nb_2 nb_3 nb_4 nb_5 nb_6 nb_7 gn_2 gn_3 gn_4 gn_5 gn_6 gn_7, cluster(token)
local n = e(N)
quietly test girl gn_2 gn_3 gn_4 gn_5 gn_6 gn_7
local dfb = r(df)
local fb  = r(F)
local pb  = r(p)
quietly test gn_2 gn_3 gn_4 gn_5 gn_6 gn_7
post PF ("frequency") ("wg") (5) (`n') (`dfb') (`fb') (`pb') (r(df)) (r(F)) (r(p))

quietly regress wg_score girl nb_2 nb_3 nb_4 nb_5 nb_6 nb_7 gn_2 gn_3 gn_4 gn_5 gn_6 gn_7, cluster(token)
local n = e(N)
quietly test girl gn_2 gn_3 gn_4 gn_5 gn_6 gn_7
local dfb = r(df)
local fb  = r(F)
local pb  = r(p)
quietly test gn_2 gn_3 gn_4 gn_5 gn_6 gn_7
post PF ("frequency") ("wg_score") (6) (`n') (`dfb') (`fb') (`pb') (r(df)) (r(F)) (r(p))

quietly regress bg girl nb_2 nb_3 nb_4 nb_5 nb_6 nb_7 gn_2 gn_3 gn_4 gn_5 gn_6 gn_7, cluster(token)
local n = e(N)
quietly test girl gn_2 gn_3 gn_4 gn_5 gn_6 gn_7
local dfb = r(df)
local fb  = r(F)
local pb  = r(p)
quietly test gn_2 gn_3 gn_4 gn_5 gn_6 gn_7
post PF ("frequency") ("bg") (7) (`n') (`dfb') (`fb') (`pb') (r(df)) (r(F)) (r(p))

quietly regress bg_score girl nb_2 nb_3 nb_4 nb_5 nb_6 nb_7 gn_2 gn_3 gn_4 gn_5 gn_6 gn_7, cluster(token)
local n = e(N)
quietly test girl gn_2 gn_3 gn_4 gn_5 gn_6 gn_7
local dfb = r(df)
local fb  = r(F)
local pb  = r(p)
quietly test gn_2 gn_3 gn_4 gn_5 gn_6 gn_7
post PF ("frequency") ("bg_score") (8) (`n') (`dfb') (`fb') (`pb') (r(df)) (r(F)) (r(p))
postclose PF

*------------------------------------------------------------------------------
* 4. Holm correction over the eight tests, separately for the two tests
*------------------------------------------------------------------------------
use "$TMP1", clear
assert _N == 8
sort pB
gen int rkB = _n
gen double holmB = min(1, pB * (_N - rkB + 1))
replace holmB = max(holmB, holmB[_n-1]) if _n > 1
sort pC
gen int rkC = _n
gen double holmC = min(1, pC * (_N - rkC + 1))
replace holmC = max(holmC, holmC[_n-1]) if _n > 1
sort ord
gen byte confirmatory = (ord == 1)
format pB pC holmB holmC %6.4f
list spec yvar confirmatory N dfB pB holmB dfC pC holmC, noobs abbreviate(14)
display as text _n "Smallest Holm-adjusted p, girl dummy + interactions (B):"
list spec yvar pB holmB if rkB == 1, noobs abbreviate(14)
display as text "Smallest Holm-adjusted p, interactions only (C):"
list spec yvar pC holmC if rkC == 1, noobs abbreviate(14)
display as text "Number of tests with Holm p < 0.05: B = " _continue
count if holmB < 0.05
display as text "Number of tests with Holm p < 0.05: C = " _continue
count if holmC < 0.05
save "$TMP1", replace
export delimited using "$OUTF/Table_H1.csv", replace

*------------------------------------------------------------------------------
* 5. Copy-ready table in Word (p-values with two decimals, <0.01 if they round to 0.00)
*------------------------------------------------------------------------------
gen str22 Specification = cond(spec == "domain", "Domain", "Frequency")
gen str16 Outcome = cond(yvar == "wg", "Essay grade", cond(yvar == "wg_score", "Essay score", cond(yvar == "bg", "Behavior grade", "Behavior score")))
gen str12 Status = cond(confirmatory == 1, "Confirmatory", "Exploratory")
gen str6 N_obs = string(N, "%9.0fc")
gen str6 F_B  = string(FB, "%5.2f")
gen str6 p_B  = cond(pB < 0.005, "<0.01", string(pB, "%4.2f"))
gen str6 h_B  = cond(holmB < 0.005, "<0.01", string(holmB, "%4.2f"))
gen str6 F_C  = string(FC, "%5.2f")
gen str6 p_C  = cond(pC < 0.005, "<0.01", string(pC, "%4.2f"))
gen str6 h_C  = cond(holmC < 0.005, "<0.01", string(holmC, "%4.2f"))
putdocx begin, font("Times New Roman", 9) landscape
putdocx paragraph
putdocx text ("Table H1. F-tests of gender and its interactions with behavior, with Holm correction over eight tests"), bold
putdocx table t1 = data(Specification Outcome Status N_obs F_B p_B h_B F_C p_C h_C), varnames layout(fixed) width(9in)
putdocx table t1(1, 4) = ("N")
putdocx table t1(1, 5) = ("F (girl + interactions)")
putdocx table t1(1, 6) = ("p")
putdocx table t1(1, 7) = ("Holm p")
putdocx table t1(1, 8) = ("F (interactions only)")
putdocx table t1(1, 9) = ("p")
putdocx table t1(1, 10) = ("Holm p")
putdocx paragraph
putdocx text ("Note: Each row is an F-test of Equation (2) in the domain or the frequency specification, estimated as preregistered, without controls and teacher fixed effects, with standard errors clustered by teacher (368 teachers). Girl + interactions tests the girl dummy and the six gender-behavior interactions jointly (7 restrictions). Interactions only tests the six interactions (6 restrictions). The preregistration named one confirmatory test, Equation (2) for the essay grade at the 5 percent level; the other seven tests are exploratory. Holm p is the Holm-adjusted p-value over the eight tests, computed separately for the two tests; it is stricter than the plan, which treats the confirmatory test as a single test."), font("Times New Roman", 8)
putdocx save "$OUTF/Table_H1.docx", replace

log close
