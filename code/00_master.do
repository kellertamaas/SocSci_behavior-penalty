*===============================================================================
* 00_master.do
* Runs all do-files in the order of the manuscript and the online appendix
*===============================================================================

* GLOBAL MACROS
* ROOT is the absolute path of the folder that contains code, data, output and logs.
* Change it to the location of this folder on your computer (use forward slashes, see README.md),
* or define ROOT before running this file; a ROOT that is already set is kept.
if "$ROOT" == "" global ROOT "C:/path/to/SocSci_behavior-penalty"

version 19
clear all
set more off

foreach d in logs output output/figures output/tables output/estimates {
    capture mkdir "$ROOT/`d'"
}

* Main text: Tables 1 and 2, Figures 1 to 5
foreach f in Table_1 Table_2 Figure_1 Figure_2 Figure_3 Figure_4 Figure_5 {
    do "$ROOT/code/`f'.do"
}

* Appendix A. Teacher sample and balance of the randomization (Figures A1 and A2, Tables A3 to A5)
* Tables A1 and A2 need school-level data that are available on request for privacy reasons (see README).
* They run only if the files are in data/.
foreach t in Table_A1 Table_A2 {
    capture confirm file "$ROOT/data/`t'.dta"
    if _rc == 0 {
        do "$ROOT/code/`t'.do"
    }
    else {
        display as text "`t' skipped: data/`t'.dta is available on request"
    }
}

foreach f in Figure_A1 Figure_A2 Table_A3 Table_A4 Table_A5 {
    do "$ROOT/code/`f'.do"
}

* Appendix F. Minimum detectable effects (Table F1)
do "$ROOT/code/Table_F1.do"

* Appendix G. Teacher characteristics (Table G1, Figures G1 and G2)
foreach f in Table_G1 Figure_G1 {
    do "$ROOT/code/`f'.do"
}

* Appendix H. Preregistration (Table H1)
do "$ROOT/code/Table_H1.do"

* Appendix I. Attrition (Tables I1 to I9)
foreach f in Table_I1 Table_I2 Table_I3 Table_I4 Table_I5 Table_I6 Table_I7 Table_I8 Table_I9 {
    do "$ROOT/code/`f'.do"
}

* Appendix J. Learning effects (Tables J1 and J2)
foreach f in Table_J1 Table_J2 {
    do "$ROOT/code/`f'.do"
}

* Appendix K. Essay fixed effects and the preceding essay (Tables K1 to K5, Figures K1 and K2)
foreach f in Table_K1 Table_K2 Table_K3 Table_K4 Table_K5 Figure_K1 Figure_K2 {
    do "$ROOT/code/`f'.do"
}

* Appendix L. Grading experiment with fictive names (Table L1)
do "$ROOT/code/Table_L1.do"

* Numbers quoted in the text
do "$ROOT/code/Check_manuscript_numbers.do"
