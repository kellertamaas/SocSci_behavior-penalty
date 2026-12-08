*===============================================================================
* Check_manuscript_numbers.do
* Checks of the numbers quoted in the manuscript (design, sample, estimates)
*===============================================================================

* GLOBAL MACROS
if "$ROOT" == "" global ROOT "C:/path/to/SocSci_behavior-penalty"
global DATA "$ROOT/data"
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
cd "$EST"


capture log close dc
log using "$LOGS/Check_manuscript_numbers.log", text replace name(dc)

* MDE multiplier: 80 percent power, two-sided 5 percent test, 368 teacher clusters
scalar KMUL = invt($NCL-1, 0.975) + invt($NCL-1, 0.80)
di as text "MDE multiplier = " as result KMUL

postfile PF str70 item double value using Check_manuscript_numbers_results, replace


*===============================================================================
* SECTION 0. Data and coding check
*===============================================================================
use "$DATA/experiment_clean_labeled_3v.dta", clear

* coding check: girl = 1 for a girl name
decode nev, gen(_nm)
assert (girl == 1) == inlist(_nm, "Anna", "Emma", "Jázmin", "Luca", "Nóra", "Zsófia")   // girl = 1 for a girl name
drop _nm

assert _N == 2025
post PF ("0 assessments") (_N)

bysort token: gen byte tn    = _N          // number of students assessed by the teacher
bysort token: gen byte tfirst = (_n == 1)
quietly count if tfirst
assert r(N) == 368
post PF ("0 teachers") (r(N))

egen z_bg       = std(bg)
egen z_bg_score = std(bg_score)
egen z_wg       = std(wg)
egen z_wg_score = std(wg_score)


*===============================================================================
* SECTION 1. Measures, names, abilities, behavior combinations, essays
*===============================================================================
di as result _n "=== 1. Ranges ==="
foreach y in bg bg_score wg wg_score {
    quietly summarize `y'
    di as text "`y': min " r(min) "  max " r(max) "  N " r(N)
    post PF ("1 `y' min") (r(min))
    post PF ("1 `y' max") (r(max))
    post PF ("1 `y' N")   (r(N))
}

di as result _n "=== 1. Names by assigned gender, abilities, essays ==="
tab nev girl
tab ability
tab essay essay_quality
tab essay_topic essay_quality

egen combo = group(talking shouting walking untidiness tardines teasing)
quietly summarize combo
di as text "Distinct behavior combinations observed: " r(max)
post PF ("1 behavior combinations observed") (r(max))
drop combo


*===============================================================================
* SECTION 2. Manipulation checks
*===============================================================================
di as result _n "=== 2. Behavior grade by number of misbehaviors ==="
tabstat bg bg_score, by(nb) stat(mean sd n) format(%6.3f)

preserve
collapse (mean) m = bg, by(nb)
sort nb
assert m < m[_n-1] if _n > 1                    // grades fall monotonically with nb
di as text "Behavior grade falls monotonically with nb: assertion passed"
restore

quietly summarize bg
scalar SDBG = r(sd)
quietly summarize bg if nb == 0
scalar BG0 = r(mean)
quietly summarize bg if nb == 6
scalar BG6 = r(mean)
di as text "bg nb=0: " BG0 "  nb=6: " BG6 "  diff " BG0-BG6 "  SD of bg " SDBG "  diff in SD " (BG0-BG6)/SDBG
post PF ("2 bg mean nb=0")     (BG0)
post PF ("2 bg mean nb=6")     (BG6)
post PF ("2 bg diff nb0-nb6")  (BG0-BG6)
post PF ("2 bg diff in SD")    ((BG0-BG6)/SDBG)

di as result _n "=== 2. Essay grade by essay quality and essay ==="
tabstat wg wg_score, by(essay) stat(mean sd n) format(%6.3f)
quietly summarize wg
scalar SDWG = r(sd)
quietly summarize wg if essay_quality == 2
scalar WGG = r(mean)
quietly summarize wg if essay_quality == 0
scalar WGW = r(mean)
quietly summarize wg if essay_quality == 1
scalar WGM = r(mean)
di as text "wg good " WGG "  medium " WGM "  weak " WGW "  good-weak " WGG-WGW "  SD " SDWG "  in SD " (WGG-WGW)/SDWG
post PF ("2 wg mean good")      (WGG)
post PF ("2 wg mean medium")    (WGM)
post PF ("2 wg mean weak")      (WGW)
post PF ("2 wg good-weak")      (WGG-WGW)
post PF ("2 wg good-weak in SD") ((WGG-WGW)/SDWG)


*===============================================================================
* SECTION 3. Essay writer (handwriting) check
*            Essay writers: A1, B1, B2 boy; A2, A3, A4, B3, B4 girl
*            (essay codes: A1=1 A2=2 A3=3 A4=4 B1=5 B2=6 B3=7 B4=8). The mapping is not recorded
*            in the data.
*===============================================================================
di as result _n "=== 3. Essay assignment independent of assigned gender? ==="
capture drop writer_boy
gen byte writer_boy = inlist(essay, 1, 5, 6)
tab essay girl, chi2
quietly regress girl i.essay, cluster(token)
quietly testparm i.essay
di as text "girl on essay dummies, clustered joint test: p = " r(p)
post PF ("3 essay on girl joint p (clustered)") (r(p))
quietly regress girl i.essay_quality, cluster(token)
quietly testparm i.essay_quality
post PF ("3 essay quality on girl joint p")      (r(p))
quietly regress girl writer_boy, cluster(token)
post PF ("3 writer_boy on girl coef")  (_b[writer_boy])
post PF ("3 writer_boy on girl p")     (2*ttail(e(df_r), abs(_b[writer_boy]/_se[writer_boy])))

di as result _n "=== 3. Girl x boy-written essay, with essay fixed effects ==="
gen byte gXw = girl * writer_boy
foreach y in wg wg_score {
    quietly regress `y' girl i.essay gXw, cluster(token)
    quietly test gXw
    di as text "`y': interaction " _b[gXw] "  se " _se[gXw] "  p = " r(p)
    post PF ("3 `y' girl x writer coef") (_b[gXw])
    post PF ("3 `y' girl x writer p")    (r(p))
}
di as result "--- with essay quality and topic dummies instead of essay fixed effects ---"
foreach y in wg wg_score {
    quietly regress `y' girl writer_boy gXw i.essay_quality i.essay_topic, cluster(token)
    quietly test gXw
    di as text "`y': interaction " _b[gXw] "  se " _se[gXw] "  p = " r(p)
    post PF ("3 `y' girl x writer p (quality, topic)") (r(p))
}


*===============================================================================
* SECTION 4. Randomization
*===============================================================================
di as result _n "=== 4. Names without replacement within teacher ==="
bysort token nev: gen byte dupn = _N
quietly summarize dupn
di as text "Max number of times a name appears within a teacher: " r(max)
post PF ("4 max repeats of a name within teacher") (r(max))

di as result _n "=== 4. No gender quota: girls among the six students (teachers with six) ==="
bysort token: egen ngirl = total(girl)
tab ngirl if tfirst & tn == 6
quietly count if tfirst & tn == 6
scalar N6 = r(N)
post PF ("4 teachers with six students") (N6)
* hypergeometric probability of k girls when 6 of 12 names are drawn without replacement
forvalues k = 0/6 {
    quietly count if tfirst & tn == 6 & ngirl == `k'
    di as text "k = `k': observed " %6.4f r(N)/N6 "  expected " %6.4f comb(6,`k')*comb(6,6-`k')/comb(12,6)
}
quietly count if tfirst & tn == 6 & ngirl == 3
post PF ("4 share of teachers with 3 girls")          (r(N)/N6)
post PF ("4 expected share with 3 girls (hypergeom)") (comb(6,3)*comb(6,3)/comb(12,6))

di as result _n "=== 4. Abilities with replacement ==="
tab ability
bysort token: egen nA0 = total(ability == 0)
bysort token: egen nA1 = total(ability == 1)
bysort token: egen nA2 = total(ability == 2)
gen byte abbal = (nA0 == 2 & nA1 == 2 & nA2 == 2)
quietly count if tfirst & tn == 6 & abbal == 1
di as text "Share of teachers with exactly two students of each ability: " r(N)/N6 "  expected with independent draws: " 90/729
post PF ("4 share teachers two of each ability") (r(N)/N6)
post PF ("4 expected share, independent draws")   (90/729)

di as result _n "=== 4. Number of misbehaviors: shares ==="
tab nb
quietly tab nb, matcell(MN)
post PF ("4 share nb=0") (MN[1,1]/_N)
post PF ("4 share nb=6") (MN[7,1]/_N)
post PF ("4 count nb=0") (MN[1,1])
di as text "Independent draws would give each extreme: " 1/64

di as result _n "=== 4. Correlations among the six domain indicators ==="
quietly correlate talking shouting walking untidiness tardines teasing
matrix C = r(C)
scalar SC = 0
scalar MINC = 1
scalar MAXC = -1
forvalues i = 1/6 {
    forvalues j = 1/6 {
        if `i' != `j' {
            scalar SC = SC + C[`i',`j']
            scalar MINC = min(MINC, C[`i',`j'])
            scalar MAXC = max(MAXC, C[`i',`j'])
        }
    }
}
di as text "Mean pairwise correlation " SC/30 "  min " MINC "  max " MAXC
post PF ("4 mean pairwise domain correlation") (SC/30)
post PF ("4 min pairwise domain correlation")  (MINC)
post PF ("4 max pairwise domain correlation")  (MAXC)
quietly regress bg talking shouting walking untidiness tardines teasing
estat vif

di as result _n "=== 4. Essays within teacher ==="
bysort token essay: gen byte en = _N
quietly summarize en
di as text "Max number of times an essay appears within a teacher: " r(max)
post PF ("4 max repeats of an essay within teacher") (r(max))
bysort token: egen byte anygood = max(essay_quality == 2)
bysort token: egen byte anymed  = max(essay_quality == 1)
bysort token: egen byte anyweak = max(essay_quality == 0)
quietly count if tfirst & tn == 6 & anygood == 1 & anyweak == 1
di as text "Teachers with six students who saw a good and a weak essay: " r(N) " of " N6
post PF ("4 six-student teachers: good and weak essay") (r(N))
quietly count if tfirst & tn == 6 & anygood == 1 & anymed == 1 & anyweak == 1
di as text "Teachers with six students who saw good, medium and weak: " r(N) " of " N6
post PF ("4 six-student teachers: good, medium, weak") (r(N))


*===============================================================================
* SECTION 5. Balance by assigned gender (girl = 1)
*===============================================================================
di as result _n "=== 5. Gender and ability ==="
quietly summarize girl
di as text "Girl share " r(mean) "  N girls " r(sum) "  N boys " _N-r(sum)
post PF ("5 girl share")  (r(mean))
post PF ("5 N girls")     (r(sum))
tab ability girl, chi2 column
quietly regress girl i.ability, cluster(token)
quietly testparm i.ability
post PF ("5 ability on girl joint p") (r(p))

* equal probability of the twelve names
quietly tab nev, matcell(MV)
scalar CHI = 0
forvalues i = 1/12 {
    scalar CHI = CHI + (MV[`i',1] - _N/12)^2 / (_N/12)
}
di as text "Names: chi2(11) vs equal probability = " CHI "  p = " chi2tail(11, CHI)
post PF ("5 names equal probability chi2 p") (chi2tail(11, CHI))

di as result _n "=== 5. Table A3 (domains), girl coefficients ==="
foreach v in talking shouting walking untidiness tardines teasing {
    quietly regress `v' girl, cluster(token)
    di as text "`v': girl " %7.4f _b[girl] "  se " %7.4f _se[girl] "  p = " %6.4f 2*ttail(e(df_r), abs(_b[girl]/_se[girl])) "  const " %6.4f _b[_cons]
    post PF ("A3 `v' girl coef") (_b[girl])
    post PF ("A3 `v' girl se")   (_se[girl])
    post PF ("A3 `v' girl p")    (2*ttail(e(df_r), abs(_b[girl]/_se[girl])))
}

di as result _n "=== 5. Table A4 (frequency), girl coefficients ==="
quietly tab nb, ge(nbd_)
forvalues i = 1/7 {
    quietly regress nbd_`i' girl, cluster(token)
    di as text "nb = " `i'-1 ": girl " %7.4f _b[girl] "  se " %7.4f _se[girl] "  p = " %6.4f 2*ttail(e(df_r), abs(_b[girl]/_se[girl])) "  const " %6.4f _b[_cons]
    post PF ("A4 nb=" + string(`i'-1) + " girl coef") (_b[girl])
    post PF ("A4 nb=" + string(`i'-1) + " girl se") (_se[girl])
    post PF ("A4 nb=" + string(`i'-1) + " girl p") (2*ttail(e(df_r), abs(_b[girl]/_se[girl])))
}

di as result _n "=== 5. Table A5 (essays), girl coefficients ==="
quietly tab essay, ge(esd_)
forvalues i = 1/8 {
    quietly regress esd_`i' girl, cluster(token)
    di as text "essay `i': girl " %7.4f _b[girl] "  se " %7.4f _se[girl] "  p = " %6.4f 2*ttail(e(df_r), abs(_b[girl]/_se[girl])) "  const " %6.4f _b[_cons]
    post PF ("A5 essay=`i' girl coef") (_b[girl])
    post PF ("A5 essay=`i' girl se")   (_se[girl])
    post PF ("A5 essay=`i' girl p")    (2*ttail(e(df_r), abs(_b[girl]/_se[girl])))
}

di as result _n "=== 5. Omnibus balance tests: girl on the characteristics, clustered joint tests ==="
quietly regress girl talking shouting walking untidiness tardines teasing, cluster(token)
quietly test talking shouting walking untidiness tardines teasing
di as text "domains jointly: p = " r(p)
post PF ("5 omnibus domains p") (r(p))
quietly regress girl nbd_2 nbd_3 nbd_4 nbd_5 nbd_6 nbd_7, cluster(token)
quietly test nbd_2 nbd_3 nbd_4 nbd_5 nbd_6 nbd_7
di as text "frequency jointly: p = " r(p)
post PF ("5 omnibus frequency p") (r(p))
quietly regress girl esd_2 esd_3 esd_4 esd_5 esd_6 esd_7 esd_8, cluster(token)
quietly test esd_2 esd_3 esd_4 esd_5 esd_6 esd_7 esd_8
di as text "essays jointly: p = " r(p)
post PF ("5 omnibus essays p") (r(p))
quietly regress girl talking shouting walking untidiness tardines teasing esd_2 esd_3 esd_4 esd_5 esd_6 esd_7 esd_8 i.ability, cluster(token)
quietly testparm talking shouting walking untidiness tardines teasing esd_2 esd_3 esd_4 esd_5 esd_6 esd_7 esd_8 i.ability
di as text "all jointly (domains, essays, ability): p = " r(p)
post PF ("5 omnibus all p") (r(p))


*===============================================================================
* SECTION 6. Minimum detectable effects (design MDE from cell counts)
*===============================================================================
di as result _n "=== 6. MDEs ==="
scalar NOBS = _N
quietly count if nb == 0
scalar NBZ = r(N)
scalar S = sqrt($VIFG)

* VIF behind the domain-specification factor, from the equicorrelated design: stated, then checked above
di as text "NOBS " NOBS "  nb=0 cell " NBZ "  sqrt(VIF) " S

* ex-ante, balanced design
scalar M_GEN   = KMUL*sqrt(4/NOBS)
scalar M_DOM   = KMUL*sqrt(4/NOBS)*S
scalar M_FREQ  = KMUL*sqrt(4/(2*NOBS/7))
scalar M_GAPK  = KMUL*sqrt(4/(NOBS/7))
scalar M_GAPD  = KMUL*sqrt(4/(NOBS/2))*S
scalar M_IXD   = KMUL*sqrt(4/(NOBS/4))*S
scalar M_IXF   = KMUL*sqrt(4/(NOBS/14))
di as text "gender main " M_GEN "  domain main " M_DOM "  frequency main " M_FREQ
di as text "gap given nb " M_GAPK "  gap given single domain " M_GAPD
di as text "interaction domain " M_IXD "  interaction frequency " M_IXF
post PF ("6 MDE gender main (ex ante)")         (M_GEN)
post PF ("6 MDE domain main (ex ante)")         (M_DOM)
post PF ("6 MDE frequency main (ex ante)")      (M_FREQ)
post PF ("6 MDE gap given nb (ex ante)")        (M_GAPK)
post PF ("6 MDE gap given single domain")       (M_GAPD)
post PF ("6 MDE interaction domain (ex ante)")  (M_IXD)
post PF ("6 MDE interaction frequency (ex ante)") (M_IXF)

* from the realized cell counts
scalar GMIN = 9
scalar GMAX = 0
scalar FMIN = 9
scalar FMAX = 0
scalar IMIN = 9
scalar IMAX = 0
quietly count if nb == 0 & girl == 0
scalar R0 = r(N)
quietly count if nb == 0 & girl == 1
scalar R1 = r(N)
quietly count if nb == 0
scalar RT = r(N)
forvalues k = 0/6 {
    quietly count if nb == `k' & girl == 0
    scalar K0 = r(N)
    quietly count if nb == `k' & girl == 1
    scalar K1 = r(N)
    scalar G = KMUL*sqrt(1/K0 + 1/K1)
    scalar GMIN = min(GMIN, G)
    scalar GMAX = max(GMAX, G)
    if `k' > 0 {
        scalar F = KMUL*sqrt(1/RT + 1/(K0+K1))
        scalar FMIN = min(FMIN, F)
        scalar FMAX = max(FMAX, F)
        scalar I = KMUL*sqrt(1/R0 + 1/R1 + 1/K0 + 1/K1)
        scalar IMIN = min(IMIN, I)
        scalar IMAX = max(IMAX, I)
    }
}
di as text "realized: gap given nb " GMIN " to " GMAX "  frequency main " FMIN " to " FMAX "  frequency interaction " IMIN " to " IMAX
post PF ("6 MDE gap given nb, realized min")      (GMIN)
post PF ("6 MDE gap given nb, realized max")      (GMAX)
post PF ("6 MDE frequency main, realized min")    (FMIN)
post PF ("6 MDE frequency main, realized max")    (FMAX)
post PF ("6 MDE frequency interaction, realized min") (IMIN)
post PF ("6 MDE frequency interaction, realized max") (IMAX)

scalar DMIN = 9
scalar DMAX = 0
scalar XMIN = 9
scalar XMAX = 0
scalar YMIN = 9
scalar YMAX = 0
foreach v in talking shouting walking untidiness tardines teasing {
    quietly count if `v' == 0 & girl == 0
    scalar A0 = r(N)
    quietly count if `v' == 0 & girl == 1
    scalar A1 = r(N)
    quietly count if `v' == 1 & girl == 0
    scalar B0 = r(N)
    quietly count if `v' == 1 & girl == 1
    scalar B1 = r(N)
    scalar D = KMUL*sqrt(1/(A0+A1) + 1/(B0+B1))*S
    scalar X = KMUL*sqrt(1/B0 + 1/B1)*S
    scalar Y = KMUL*sqrt(1/A0 + 1/A1 + 1/B0 + 1/B1)*S
    scalar DMIN = min(DMIN, D)
    scalar DMAX = max(DMAX, D)
    scalar XMIN = min(XMIN, X)
    scalar XMAX = max(XMAX, X)
    scalar YMIN = min(YMIN, Y)
    scalar YMAX = max(YMAX, Y)
}
di as text "realized: domain main " DMIN " to " DMAX "  gap given domain " XMIN " to " XMAX "  domain interaction " YMIN " to " YMAX
post PF ("6 MDE domain main, realized min")        (DMIN)
post PF ("6 MDE domain main, realized max")        (DMAX)
post PF ("6 MDE gap given domain, realized min")   (XMIN)
post PF ("6 MDE gap given domain, realized max")   (XMAX)
post PF ("6 MDE domain interaction, realized min") (YMIN)
post PF ("6 MDE domain interaction, realized max") (YMAX)
post PF ("6 MDE gap given no misbehavior, realized") (KMUL*sqrt(1/R0 + 1/R1))


*===============================================================================
* SECTION 7. Attrition, learning, complete teachers
*===============================================================================
di as result _n "=== 7. Number of students assessed per teacher ==="
tab tn if tfirst
quietly count if tfirst & tn < 6
scalar NINC = r(N)
di as text "Teachers with fewer than six assessments: " NINC " of 368 = " NINC/368
post PF ("7 teachers with fewer than six")       (NINC)
post PF ("7 share teachers with fewer than six") (NINC/368)
quietly count if tn < 6
post PF ("7 assessments by incomplete teachers") (r(N))

di as result _n "=== 7. Assessments by position of the student ==="
tab student
tab student if tn < 6

di as result _n "=== 7. Incomplete versus complete teachers ==="
gen byte incomplete = (tn < 6)
* teacher survey answers (sex, age, experience) exist only for teachers who reached the end of the survey
quietly count if tfirst & incomplete == 1 & !missing(t_female)
di as text "Incomplete teachers with teacher-survey answers: " r(N) " of " NINC
post PF ("7 incomplete teachers with survey answers") (r(N))
quietly count if tfirst & incomplete == 0 & !missing(t_female)
di as text "Complete teachers with teacher-survey answers: " r(N) " of " N6
post PF ("7 complete teachers with survey answers") (r(N))

* what can be compared: the first vignette every teacher saw, and the grades given to it
preserve
keep if student == 1
regress incomplete girl i.ability i.nb i.essay_quality, cluster(token)
quietly testparm girl i.ability i.nb i.essay_quality
quietly testparm girl
post PF ("7 dropout on first vignette: girl p") (r(p))
quietly testparm i.ability
post PF ("7 dropout on first vignette: ability p") (r(p))
quietly testparm i.nb
post PF ("7 dropout on first vignette: nb p") (r(p))
quietly testparm i.essay_quality
post PF ("7 dropout on first vignette: essay quality p") (r(p))
quietly testparm girl i.ability i.nb i.essay_quality
di as text "First vignette characteristics predicting dropout: joint p = " r(p)
post PF ("7 dropout on first vignette characteristics, joint p") (r(p))
quietly regress incomplete z_bg z_wg i.nb i.essay_quality
quietly test z_bg z_wg
di as text "First grades predicting dropout: joint p = " r(p)
post PF ("7 dropout on first grades, joint p") (r(p))
restore

* dropout hazard: does the student just assessed predict that the teacher stops after this student?
preserve
keep if student < 6
gen byte stop = (tn == student)
quietly regress stop girl i.ability i.nb i.essay_quality z_bg z_wg i.student, cluster(token)
quietly testparm girl i.ability i.nb i.essay_quality z_bg z_wg
di as text "Student just assessed predicting stopping after this student: joint p = " r(p)
post PF ("7 stopping after this student, joint p") (r(p))
quietly regress stop girl, cluster(token)
post PF ("7 stopping after a girl vs boy, coef") (_b[girl])
post PF ("7 stopping after a girl vs boy, p")    (2*ttail(e(df_r), abs(_b[girl]/_se[girl])))
restore

di as result _n "=== 7. Learning: mean grade and gender gap by position ==="
tabstat bg wg, by(student) stat(mean) format(%6.3f)
foreach y in z_bg z_bg_score z_wg z_wg_score {
    quietly regress `y' c.girl##c.student, cluster(token)
    quietly test c.girl#c.student
    di as text "`y': girl x position slope " _b[c.girl#c.student] "  p = " r(p)
    post PF ("7 `y' girl x position coef") (_b[c.girl#c.student])
    post PF ("7 `y' girl x position p")    (r(p))
}
* assigned gender and misbehavior of earlier students seen by the same teacher
foreach y in z_bg z_wg {
    quietly regress `y' c.girl##c.student i.nb, cluster(token)
    quietly test c.girl#c.student
    post PF ("7 `y' girl x position p, nb controlled") (r(p))
}

di as result _n "=== 7. Main results with all teachers and with complete teachers only ==="
local BEH talking shouting walking untidiness tardines teasing
foreach v of local BEH {
    quietly gen byte gX_`v' = girl * `v'
}
unab IX : gX_*

foreach y in z_bg z_bg_score z_wg z_wg_score {
    * all teachers
    quietly regress `y' girl, cluster(token)
    post PF ("7 `y' H2 girl main, all")  (_b[girl])
    post PF ("7 `y' H2 girl main p, all") (2*ttail(e(df_r), abs(_b[girl]/_se[girl])))
    quietly regress `y' girl `BEH' `IX', cluster(token)
    post PF ("7 `y' beta1 well-behaved gap, all")   (_b[girl])
    post PF ("7 `y' beta1 p, all")                  (2*ttail(e(df_r), abs(_b[girl]/_se[girl])))
    quietly lincom (gX_talking+gX_shouting+gX_walking+gX_untidiness+gX_tardines+gX_teasing)/6
    post PF ("7 `y' mean domain interaction, all")   (r(estimate))
    post PF ("7 `y' mean domain interaction p, all") (r(p))
    * complete teachers only (six assessments)
    quietly regress `y' girl if tn == 6, cluster(token)
    post PF ("7 `y' H2 girl main, complete")  (_b[girl])
    post PF ("7 `y' H2 girl main p, complete") (2*ttail(e(df_r), abs(_b[girl]/_se[girl])))
    quietly regress `y' girl `BEH' `IX' if tn == 6, cluster(token)
    post PF ("7 `y' beta1 well-behaved gap, complete") (_b[girl])
    post PF ("7 `y' beta1 p, complete")                (2*ttail(e(df_r), abs(_b[girl]/_se[girl])))
    quietly lincom (gX_talking+gX_shouting+gX_walking+gX_untidiness+gX_tardines+gX_teasing)/6
    post PF ("7 `y' mean domain interaction, complete")   (r(estimate))
    post PF ("7 `y' mean domain interaction p, complete") (r(p))
    di as text "`y' done"
}

*===============================================================================
* SECTION 8. Full factorial size and the rank order (position) of the vignette
*===============================================================================
di as result _n "=== 8. Profiles of the full factorial and profiles realized ==="
di as text "Possible profiles: 2 genders x 3 abilities x 64 behavior combinations x 8 essays = " 2*3*64*8
post PF ("8 possible profiles (2x3x64x8)") (2*3*64*8)
egen prof = group(girl ability talking shouting walking untidiness tardines teasing essay)
quietly summarize prof
di as text "Distinct profiles among the 2,025 assessments: " r(max)
post PF ("8 distinct profiles realized") (r(max))
egen prof12 = group(nev ability talking shouting walking untidiness tardines teasing essay)
quietly summarize prof12
di as text "Distinct profiles with the twelve names: " r(max)
post PF ("8 distinct profiles with 12 names") (r(max))

di as result _n "=== 8. Is the position of the vignette (rank order) unrelated to its randomized characteristics? ==="
quietly regress girl i.student, cluster(token)
quietly testparm i.student
di as text "girl on position: p = " r(p)
post PF ("8 position on girl, joint p") (r(p))
quietly regress nb i.student, cluster(token)
quietly testparm i.student
di as text "nb on position: p = " r(p)
post PF ("8 position on nb, joint p") (r(p))
quietly regress ability i.student, cluster(token)
quietly testparm i.student
di as text "ability on position: p = " r(p)
post PF ("8 position on ability, joint p") (r(p))
quietly regress essay_quality i.student, cluster(token)
quietly testparm i.student
di as text "essay quality on position: p = " r(p)
post PF ("8 position on essay quality, joint p") (r(p))

*===============================================================================
* SECTION 9. Learning: do grades or the behavior penalty drift with the position of the vignette?
*===============================================================================
di as result _n "=== 9. Drift of the grade with position, within teacher (teacher fixed effects) ==="
xtset, clear
foreach y in z_bg z_wg {
    quietly areg `y' i.nb c.student, absorb(token) cluster(token)
    di as text "`y': slope per position (teacher FE, nb controlled) " _b[student] "  se " _se[student] "  p = " 2*ttail(e(df_r), abs(_b[student]/_se[student]))
    post PF ("9 `y' slope per position, teacher FE") (_b[student])
    post PF ("9 `y' slope per position p")           (2*ttail(e(df_r), abs(_b[student]/_se[student])))
}
di as result _n "=== 9. Behavior penalty (linear in nb) by position ==="
foreach y in z_bg z_wg {
    quietly regress `y' c.nb##c.student, cluster(token)
    quietly test c.nb#c.student
    di as text "`y': nb x position slope " _b[c.nb#c.student] "  p = " r(p)
    post PF ("9 `y' nb x position coef") (_b[c.nb#c.student])
    post PF ("9 `y' nb x position p")    (r(p))
}
di as result _n "=== 9. Dropout rate after the first student, by number of misbehaviors described ==="
tab nb incomplete if student == 1, row

di as result _n "=== 9. Does the gender difference in the behavior penalty (girl x nb) change with position? ==="
foreach y in z_bg z_wg {
    quietly regress `y' c.girl##c.nb##c.student, cluster(token)
    quietly test c.girl#c.nb#c.student
    di as text "`y': girl x nb x position coef " _b[c.girl#c.nb#c.student] "  p = " r(p)
    post PF ("9 `y' girl x nb x position coef") (_b[c.girl#c.nb#c.student])
    post PF ("9 `y' girl x nb x position p")    (r(p))
}
* the same, restricted to the first three vignettes versus the last three
foreach y in z_bg z_wg {
    quietly regress `y' c.girl##c.nb if student <= 3, cluster(token)
    post PF ("9 `y' girl x nb, positions 1-3") (_b[c.girl#c.nb])
    quietly regress `y' c.girl##c.nb if student >= 4, cluster(token)
    post PF ("9 `y' girl x nb, positions 4-6") (_b[c.girl#c.nb])
}

postclose PF
use Check_manuscript_numbers_results, clear
format value %12.4f
list, sep(0) noobs abbrev(70)
export delimited using Check_manuscript_numbers_results.csv, replace

log close dc
shellout using "$EST/Check_manuscript_numbers_results.csv"
