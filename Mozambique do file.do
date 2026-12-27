****************************************************
* RESEARCH PROJECT:
* Do Farmers Benefit Differently from Agricultural
* Input Subsidies? Evidence from Mozambique
*
* STEP 1: DESCRIBE THE DATASET
****************************************************

describe
* STEP 2: IDENTIFY THE SURVEY ROUNDS

tab round
* STEP 3: CHECK TREATMENT AND CONTROL GROUPS

tab vouch
* STEP 4: TREATMENT AND CONTROL GROUPS BY FARMER

tab vouch if round == 2
* STEP 5: CHECK TREATMENT ASSIGNMENT ACROSS ROUNDS

tab round vouch
* STEP 6: EXAMINE PREVIOUS FERTILISER EXPERIENCE

tab e11tr
* STEP 7: CHECK MISSING VALUES IN PREVIOUS FERTILISER EXPERIENCE

misstable summarize e11tr
* STEP 8: CHECK FERTILISER EXPERIENCE BY SURVEY ROUND

tab round if !missing(e11tr)
* STEP 9: CHECK MISSING FERTILISER EXPERIENCE BY TREATMENT GROUP

tab vouch if round == 2 & missing(e11tr)
* STEP 10: FERTILISER EXPERIENCE BY TREATMENT GROUP

tab e11tr vouch if round == 2, column
* STEP 11: AVERAGE PREVIOUS FERTILISER EXPERIENCE BY GROUP

mean e11tr if round == 2, over(vouch)
* STEP 12: TEST DIFFERENCE IN PREVIOUS FERTILISER EXPERIENCE

ttest e11tr if round == 2, by(vouch)
* STEP 13: CHECK GENDER DISTRIBUTION

tab hhhmale if round == 2
* STEP 14: GENDER DISTRIBUTION BY TREATMENT GROUP

tab hhhmale vouch if round == 2, column
* STEP 15: TEST GENDER BALANCE BETWEEN GROUPS

tab hhhmale vouch if round == 2, chi2
* STEP 16: EXAMINE AGE OF HOUSEHOLD HEADS

summarize hhhage if round == 2, detail
* STEP 17: AVERAGE AGE BY TREATMENT GROUP

mean hhhage if round == 2, over(vouch)
* STEP 18: TEST AGE BALANCE BETWEEN GROUPS

ttest hhhage if round == 2, by(vouch)
* STEP 19: EXAMINE YEARS OF EDUCATION

summarize hhheduc if round == 2, detail
* STEP 20: AVERAGE EDUCATION BY TREATMENT GROUP

mean hhheduc if round == 2, over(vouch)
* STEP 21: TEST EDUCATION BALANCE BETWEEN GROUPS

ttest hhheduc if round == 2, by(vouch)
* STEP 22: EXAMINE LITERACY

tab hhhlit if round == 2
* STEP 23: COMPARE LITERACY BETWEEN TREATMENT AND CONTROL

tab hhhlit vouch if round == 2, column
* STEP 24: TEST DIFFERENCE IN LITERACY BETWEEN GROUPS

tab hhhlit vouch if round == 2, chi2
* STEP 25: EXAMINE SOCIAL-NETWORK EXPOSURE

tab sn2up_sub if round == 2
* STEP 26: COMPARE SOCIAL-NETWORK EXPOSURE BY TREATMENT ASSIGNMENT

tab sn2up_sub vouch if round == 2, column
* STEP 27: TEST DIFFERENCE IN SOCIAL-NETWORK EXPOSURE

tab sn2up_sub vouch if round == 2, chi2
* STEP 28: EXAMINE PREVIOUS IRRIGATION EXPERIENCE

tab irrigprev if round == 2
* STEP 29: COMPARE PREVIOUS IRRIGATION EXPERIENCE BY TREATMENT

tab irrigprev vouch if round == 2, column
* STEP 30: TEST DIFFERENCE IN PREVIOUS IRRIGATION EXPERIENCE

tab irrigprev vouch if round == 2, chi2
* STEP 31: EXAMINE PREVIOUS PESTICIDE USE

tab pestdprev if round == 2
* STEP 32: COMPARE PREVIOUS PESTICIDE USE BY TREATMENT

tab pestdprev vouch if round == 2, column
* STEP 33: TEST DIFFERENCE IN PREVIOUS PESTICIDE USE

tab pestdprev vouch if round == 2, chi2
* STEP 34: EXAMINE TRACTOR USE

tab tractor if round == 2
* STEP 35: COMPARE TRACTOR USE BY TREATMENT ASSIGNMENT

tab tractor vouch if round == 2, column
* STEP 36: TEST DIFFERENCE IN TRACTOR USE

tab tractor vouch if round == 2, chi2
* STEP 37: CHECK MISSING OBSERVATIONS IN KEY VARIABLES

misstable summarize e11tr hhhmale hhhage hhheduc hhhlit sn2up_sub irrigprev pestdprev tractor
* STEP 38: CONFIRM NUMBER OF UNIQUE FARMERS

egen farmer_tag = tag(respid)
count if farmer_tag == 1
* STEP 39: VERIFY TREATMENT ASSIGNMENT IS CONSTANT

bysort respid: egen min_vouch = min(vouch)
bysort respid: egen max_vouch = max(vouch)

count if min_vouch != max_vouch
* STEP 40: CHECK NUMBER OF OBSERVATIONS PER FARMER

bysort respid: gen farmer_rounds = _N

tab farmer_rounds
* STEP 41: CHECK FOR DUPLICATE FARMER-ROUND RECORDS

duplicates report respid round
* STEP 42: EXAMINE SURVEY PERIOD INDICATORS

tab round
tab dur
tab aft
* STEP 43: EXAMINE TREATMENT-PERIOD INTERACTIONS

tab vouch_dur
tab vouch_aft
* STEP 44: VERIFY TREATMENT-PERIOD INTERACTIONS

tab vouch dur, missing
tab vouch aft, missing
* STEP 45: EXAMINE MAIN OUTCOME VARIABLES

summarize lyieldr lfertmaizr limprovedseedsr ldailyconsr
* STEP 46: EXAMINE MAIZE YIELD ACROSS SURVEY ROUNDS

tabstat lyieldr, by(round) statistics(n mean sd min max)
* STEP 47: COMPARE MAIZE YIELD BY TREATMENT GROUP

tabstat lyieldr, by(vouch) statistics(n mean sd)
* STEP 48: TEST DIFFERENCE IN MAIZE YIELD

ttest lyieldr, by(vouch)
* STEP 49: EXAMINE MAIZE YIELD BY TREATMENT AND SURVEY ROUND

* Overall maize yield across the three rounds
tabstat lyieldr, by(round) statistics(n mean sd)

* Maize yield by treatment and control during Round 2
tabstat lyieldr if round == 2, by(vouch) statistics(n mean sd)
* STEP 50: TEST TREATMENT EFFECT ON MAIZE YIELD DURING SUBSIDY

ttest lyieldr if round == 2, by(vouch)
* STEP 51: COMPARE MAIZE YIELD IN ROUND 3

tabstat lyieldr if round == 3, by(vouch) statistics(n mean sd)
* STEP 52: TEST MAIZE YIELD DIFFERENCE IN ROUND 3

ttest lyieldr if round == 3, by(vouch)
* STEP 53: COMPARE MAIZE YIELD IN ROUND 4

tabstat lyieldr if round == 4, by(vouch) statistics(n mean sd)
* STEP 54: TEST MAIZE YIELD DIFFERENCE IN ROUND 4

ttest lyieldr if round == 4, by(vouch)
* STEP 55: FERTILIZER USE BY TREATMENT GROUP

tabstat lfertmaizr, by(vouch) statistics(n mean sd)
* STEP 56: TEST FERTILIZER USE DIFFERENCE

ttest lfertmaizr, by(vouch)
* STEP 57: FERTILIZER USE ACROSS SURVEY ROUNDS

tabstat lfertmaizr, by(round) statistics(n mean sd)
* STEP 58: FERTILIZER USE BY TREATMENT GROUP IN ROUND 2

tabstat lfertmaizr if round == 2, by(vouch) statistics(n mean sd)
* STEP 59: TEST FERTILIZER USE DIFFERENCE IN ROUND 2

ttest lfertmaizr if round == 2, by(vouch)
* STEP 60: FERTILIZER USE BY TREATMENT GROUP IN ROUND 3

tabstat lfertmaizr if round == 3, by(vouch) statistics(n mean sd)
* STEP 61: TEST FERTILIZER USE DIFFERENCE IN ROUND 3

ttest lfertmaizr if round == 3, by(vouch)
* STEP 62: FERTILIZER USE BY TREATMENT GROUP IN ROUND 4

tabstat lfertmaizr if round == 4, by(vouch) statistics(n mean sd)
* STEP 63: TEST FERTILIZER USE DIFFERENCE IN ROUND 4

ttest lfertmaizr if round == 4, by(vouch)
* STEP 64: INSPECT PANEL REGRESSION VARIABLES (VERY IMPORTANT NOW)

describe respid round vouch dur aft vouch_dur vouch_aft lyieldr lfertmaizr
* STEP 65: CHECK VARIABLES REQUIRED FOR ORIGINAL REGRESSION

describe vlgid_round nw_talkedagmoder sn2up_sub_dur sn2up_sub_aft vouch_dur vouch_aft
* STEP 66: CHECK MAIZE YIELD REGRESSION SAMPLE

count if !missing(lyieldr, vouch_dur, vouch_aft, sn2up_sub_dur, sn2up_sub_aft, nw_talkedagmoder, vlgid_round, respid)
* STEP 67: CHECK REGRESSION SAMPLE BY SURVEY ROUND

tab round if !missing(lyieldr, vouch_dur, vouch_aft, sn2up_sub_dur, sn2up_sub_aft, nw_talkedagmoder, vlgid_round, respid)
* STEP 68: REPLICATE ORIGINAL MAIZE YIELD REGRESSION (FROM THE ORIGINAL ANALYSIS DO FILE the regression)

xi: areg lyieldr vouch_dur vouch_aft sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round, absorb(vlgid_round) cluster(respid)
* STEP 69: STORE ORIGINAL MAIZE YIELD REGRESSION

estimates store original_yield
* STEP 70: CHECK STORED REGRESSION

estimates dir
* STEP 71: EXAMINE PRIOR FERTILISER EXPERIENCE

tab e11tr if round == 2, missing
* STEP 72: CREATE PRIOR FERTILISER EXPERIENCE VARIABLE

gen prior_fert_exp = .
replace prior_fert_exp = 0 if e11tr == 0 & round == 2
replace prior_fert_exp = 1 if e11tr > 0 & e11tr < . & round == 2

label define fert_exp 0 "No prior experience" 1 "Some prior experience"
label values prior_fert_exp fert_exp
label variable prior_fert_exp "Prior fertilizer experience"
* STEP 73: VERIFY PRIOR FERTILISER EXPERIENCE
tab prior_fert_exp if round == 2, missing
* STEP 74: CARRY PRIOR FERTILISER EXPERIENCE ACROSS ALL ROUNDS
bysort respid: egen prior_fert_exp_panel = max(prior_fert_exp)

label values prior_fert_exp_panel fert_exp
label variable prior_fert_exp_panel "Prior fertilizer experience (all rounds)"
* STEP 75: CHECK PRIOR EXPERIENCE ACROSS ALL ROUNDS
tab round prior_fert_exp_panel, missing

* STEP 76: CHECK CONSISTENCY OF PRIOR EXPERIENCE WITHIN FARMERS
bysort respid: egen min_experience = min(prior_fert_exp_panel)
bysort respid: egen max_experience = max(prior_fert_exp_panel)

count if min_experience != max_experience
* STEP 77: TREATMENT DISTRIBUTION BY PRIOR FERTILISER EXPERIENCE
tab prior_fert_exp_panel vouch if round == 2, column
* STEP 78: TEST BALANCE IN PRIOR FERTILISER EXPERIENCE
tab prior_fert_exp_panel vouch if round == 2, chi2
* STEP 79: SAVE DATASET WITH PRIOR EXPERIENCE VARIABLES
save "Moz1234panel.dta", replace
* STEP 80: VERIFY VARIABLES FOR HETEROGENEITY ANALYSIS
tab vouch
tab prior_fert_exp_panel
tab vouch prior_fert_exp_panel if round == 2
* STEP 81: CREATE TREATMENT-EXPERIENCE INTERACTION
gen treatment_prior_exp = vouch * prior_fert_exp_panel

label variable treatment_prior_exp "Treatment x prior fertilizer experience"
* STEP 82: VERIFY TREATMENT-EXPERIENCE INTERACTION
tab treatment_prior_exp, missing
* STEP 83: CHECK HETEROGENEITY REGRESSION SAMPLE
count if !missing(lyieldr, vouch, prior_fert_exp_panel, respid, vlgid_round)
* STEP 84: DISTRIBUTION OF HETEROGENEITY SAMPLE BY ROUND
tab round if !missing(lyieldr, vouch, prior_fert_exp_panel, respid, vlgid_round)
* STEP 85: ORIGINAL MAIZE-YIELD MODEL ON HETEROGENEITY SAMPLE
xi: areg lyieldr vouch_dur vouch_aft sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(prior_fert_exp_panel), absorb(vlgid_round) cluster(respid)

estimates store restricted_original
* STEP 86: HETEROGENEITY IN THE DIRECT TREATMENT EFFECT
xi: areg lyieldr c.vouch_dur##i.prior_fert_exp_panel c.vouch_aft##i.prior_fert_exp_panel sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(prior_fert_exp_panel), absorb(vlgid_round) cluster(respid)

estimates store heterogeneity_yield
* STEP 87: TEST TREATMENT EFFECTS FOR FARMERS WITH PRIOR EXPERIENCE

lincom vouch_dur + 1.prior_fert_exp_panel#c.vouch_dur

lincom vouch_aft + 1.prior_fert_exp_panel#c.vouch_aft
* STEP 88: CORRECT JOINT SIGNIFICANCE TEST
test 1.prior_fert_exp_panel#c.vouch_dur 1.prior_fert_exp_panel#c.vouch_aft
* STEP 89: CONVERT TREATMENT EFFECTS INTO PERCENTAGES

display 100*(exp(0.2153938)-1)

display 100*(exp(0.2016333)-1)

display 100*(exp(0.172649)-1)

display 100*(exp(0.2107125)-1)
* STEP 90: EXACT PERCENTAGE EFFECTS WITH STANDARD ERRORS

nlcom 100*(exp(_b[vouch_dur])-1)

nlcom 100*(exp(_b[vouch_dur] + _b[1.prior_fert_exp_panel#c.vouch_dur])-1)

nlcom 100*(exp(_b[vouch_aft])-1)

nlcom 100*(exp(_b[vouch_aft] + _b[1.prior_fert_exp_panel#c.vouch_aft])-1)
STEP 90A: 
estimates restore heterogeneity_yield
* STEP 91: RESTORE AND STORE FINAL HETEROGENEITY MODEL
estimates restore heterogeneity_yield
estimates store final_heterogeneity_yield

estimates dir
STEP 91B
estimates store final_heterogeneity_yield
estimates dir
* STEP 92: CHECK HOUSEHOLD-HEAD GENDER ACROSS SURVEY ROUNDS
tab round hhhmale, missing
* STEP 93: CHECK WHETHER HOUSEHOLD-HEAD GENDER IS CONSTANT FOR EACH FARMER
bysort respid: egen min_gender = min(hhhmale)
bysort respid: egen max_gender = max(hhhmale)
count if min_gender != max_gender
* STEP 94: CHECK GENDER DISTRIBUTION BY TREATMENT GROUP
tab hhhmale vouch if round == 2, column
* STEP 95: CHI-SQUARE TEST OF GENDER BALANCE
tab hhhmale vouch if round == 2, chi2
* STEP 96: DESCRIPTIVE STATISTICS FOR HOUSEHOLD HEAD AGE
summarize hhhage if round == 2, detail
* STEP 97: COMPARE MEAN HOUSEHOLD-HEAD AGE BY TREATMENT GROUP
mean hhhage if round == 2, over(vouch)
* STEP 98: TEST WHETHER MEAN AGE DIFFERS BETWEEN TREATMENT GROUPS
ttest hhhage if round == 2, by(vouch)
* STEP 99: DESCRIPTIVE STATISTICS FOR HOUSEHOLD HEAD EDUCATION
summarize hhheduc if round == 2, detail
* STEP 100: COMPARE MEAN EDUCATION BY TREATMENT GROUP
mean hhheduc if round == 2, over(vouch)
* STEP 101: TEST WHETHER MEAN EDUCATION DIFFERS BETWEEN GROUPS
ttest hhheduc if round == 2, by(vouch)
* STEP 102: CHECK HOUSEHOLD-HEAD LITERACY DISTRIBUTION
tab hhhlit if round == 2, missing
* STEP 103: COMPARE HOUSEHOLD-HEAD LITERACY BY TREATMENT GROUP
tab hhhlit vouch if round == 2, column
* STEP 104: TEST LITERACY BALANCE BETWEEN TREATMENT GROUPS
tab hhhlit vouch if round == 2, chi2
* STEP 105: EXAMINE SOCIAL-NETWORK EXPOSURE
tab sn2up_sub if round == 2, missing
* STEP 106: COMPARE SOCIAL-NETWORK EXPOSURE BY TREATMENT GROUP
tab sn2up_sub vouch if round == 2, column
* STEP 107: TEST SOCIAL-NETWORK EXPOSURE BY TREATMENT GROUP
tab sn2up_sub vouch if round == 2, chi2
* STEP 108: CHECK SAMPLE SIZE FOR GENDER HETEROGENEITY MODEL
count if !missing(lyieldr, hhhmale, vouch_dur, vouch_aft, sn2up_sub_dur, sn2up_sub_aft, nw_talkedagmoder, vlgid_round, respid)
* STEP 109: CHECK GENDER DISTRIBUTION IN MAIZE-YIELD SAMPLE
tab hhhmale if !missing(lyieldr, hhhmale, vouch_dur, vouch_aft, sn2up_sub_dur, sn2up_sub_aft, nw_talkedagmoder, vlgid_round, respid)
* STEP 110: GENDER HETEROGENEITY IN MAIZE YIELD

xi: areg lyieldr c.vouch_dur##i.hhhmale c.vouch_aft##i.hhhmale sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(hhhmale), absorb(vlgid_round) cluster(respid)

estimates store heterogeneity_gender
* STEP 111: JOINT TEST OF GENDER HETEROGENEITY

test 1.hhhmale#c.vouch_dur 1.hhhmale#c.vouch_aft
* STEP 112: TREATMENT EFFECTS FOR MALE-HEADED HOUSEHOLDS

lincom vouch_dur + 1.hhhmale#c.vouch_dur

lincom vouch_aft + 1.hhhmale#c.vouch_aft
* STEP 113: TREATMENT EFFECTS FOR FEMALE-HEADED HOUSEHOLDS

lincom vouch_dur

lincom vouch_aft
* STEP 114: SAVE GENDER HETEROGENEITY MODEL

estimates restore heterogeneity_gender
estimates store final_heterogeneity_gender
estimates dir
* STEP 115: CHECK SAMPLE SIZE FOR AGE HETEROGENEITY

count if !missing(lyieldr, hhhage, vouch_dur, vouch_aft, sn2up_sub_dur, sn2up_sub_aft, nw_talkedagmoder, vlgid_round, respid)
* STEP 116: DESCRIPTIVE STATISTICS FOR AGE

summarize hhhage if !missing(lyieldr, hhhage, vouch_dur, vouch_aft, sn2up_sub_dur, sn2up_sub_aft, nw_talkedagmoder, vlgid_round, respid), detail
* STEP 117: CREATE HOUSEHOLD-HEAD AGE GROUP

gen age_group = .
replace age_group = 0 if hhhage < 46 & !missing(hhhage)
replace age_group = 1 if hhhage >= 46 & !missing(hhhage)

label define agegroup 0 "Younger than 46" 1 "46 and above"
label values age_group agegroup
label variable age_group "Household head age group"
* STEP 118: CHECK AGE-GROUP DISTRIBUTION

tab age_group if !missing(lyieldr, age_group, vouch_dur, vouch_aft, sn2up_sub_dur, sn2up_sub_aft, nw_talkedagmoder, vlgid_round, respid), missing
* STEP 119: AGE HETEROGENEITY IN MAIZE YIELD

xi: areg lyieldr c.vouch_dur##i.age_group c.vouch_aft##i.age_group sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(age_group), absorb(vlgid_round) cluster(respid)

estimates store heterogeneity_age
* STEP 120: JOINT TEST OF AGE HETEROGENEITY

test 1.age_group#c.vouch_dur 1.age_group#c.vouch_aft
* STEP 121: TREATMENT EFFECTS FOR OLDER HOUSEHOLD HEADS

lincom vouch_dur + 1.age_group#c.vouch_dur

lincom vouch_aft + 1.age_group#c.vouch_aft
* STEP 122: TREATMENT EFFECTS FOR YOUNGER HOUSEHOLD HEADS

lincom vouch_dur

lincom vouch_aft
* STEP 123: SAVE AGE HETEROGENEITY MODEL

estimates restore heterogeneity_age
estimates store final_heterogeneity_age
estimates dir
* STEP 124: CHECK SAMPLE SIZE FOR EDUCATION HETEROGENEITY

count if !missing(lyieldr, hhheduc, vouch_dur, vouch_aft, sn2up_sub_dur, sn2up_sub_aft, nw_talkedagmoder, vlgid_round, respid)
* STEP 125: DESCRIPTIVE STATISTICS FOR HOUSEHOLD-HEAD EDUCATION

summarize hhheduc if !missing(lyieldr, hhheduc, vouch_dur, vouch_aft, sn2up_sub_dur, sn2up_sub_aft, nw_talkedagmoder, vlgid_round, respid), detail
* STEP 126: CREATE HOUSEHOLD-HEAD EDUCATION GROUP

gen educ_group = .
replace educ_group = 0 if hhheduc <= 4 & !missing(hhheduc)
replace educ_group = 1 if hhheduc > 4 & !missing(hhheduc)

label define educgroup 0 "Lower education (0-4 years)" 1 "Higher education (above 4 years)"
label values educ_group educgroup
label variable educ_group "Household head education group"
* STEP 127: CHECK EDUCATION-GROUP DISTRIBUTION

tab educ_group if !missing(lyieldr, educ_group, vouch_dur, vouch_aft, sn2up_sub_dur, sn2up_sub_aft, nw_talkedagmoder, vlgid_round, respid), missing
* STEP 128: EDUCATION HETEROGENEITY MODEL

xi: areg lyieldr c.vouch_dur##i.educ_group c.vouch_aft##i.educ_group sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(educ_group), absorb(vlgid_round) cluster(respid)

estimates store heterogeneity_education
* STEP 129: JOINT TEST OF EDUCATION HETEROGENEITY

test 1.educ_group#c.vouch_dur 1.educ_group#c.vouch_aft
* STEP 130: TREATMENT EFFECTS FOR HIGHER-EDUCATION GROUP

lincom vouch_dur + 1.educ_group#c.vouch_dur

lincom vouch_aft + 1.educ_group#c.vouch_aft
* STEP 131: TREATMENT EFFECTS FOR LOWER-EDUCATION GROUP

lincom vouch_dur

lincom vouch_aft
* STEP 132: SAVE FINAL EDUCATION HETEROGENEITY MODEL

estimates restore heterogeneity_education

estimates store final_heterogeneity_education

estimates dir
STEP 132: SAVE FINAL EDUCATION HETEROGENEITY MODEL (PART B) 
estimates store final_educ
* STEP 133: CHECK LITERACY HETEROGENEITY SAMPLE

count if !missing(lyieldr, hhhlit, vouch_dur, vouch_aft, sn2up_sub_dur, sn2up_sub_aft, nw_talkedagmoder, vlgid_round, respid)
* STEP 134: LITERACY DISTRIBUTION IN ESTIMATION SAMPLE

tab hhhlit if !missing(lyieldr, hhhlit, vouch_dur, vouch_aft, sn2up_sub_dur, sn2up_sub_aft, nw_talkedagmoder, vlgid_round, respid), missing
* STEP 135: LITERACY HETEROGENEITY MODEL

xi: areg lyieldr c.vouch_dur##i.hhhlit c.vouch_aft##i.hhhlit sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(hhhlit), absorb(vlgid_round) cluster(respid)

estimates store heterogeneity_literacy
* STEP 136: JOINT TEST OF LITERACY HETEROGENEITY

test 1.hhhlit#c.vouch_dur 1.hhhlit#c.vouch_aft
* STEP 137: TREATMENT EFFECTS FOR LITERATE HOUSEHOLDS

lincom vouch_dur + 1.hhhlit#c.vouch_dur

lincom vouch_aft + 1.hhhlit#c.vouch_aft

* STEP 138: TREATMENT EFFECTS FOR NON-LITERATE HOUSEHOLDS

lincom vouch_dur

lincom vouch_aft
* STEP 139: SAVE FINAL LITERACY MODEL

estimates restore heterogeneity_literacy

estimates store final_lit
* STEP 140: CHECK SOCIAL-NETWORK HETEROGENEITY SAMPLE

count if !missing(lyieldr, sn2up_sub, vouch_dur, vouch_aft, sn2up_sub_dur, sn2up_sub_aft, nw_talkedagmoder, vlgid_round, respid)
* STEP 141: SOCIAL-NETWORK EXPOSURE DISTRIBUTION

tab sn2up_sub if !missing(lyieldr, sn2up_sub, vouch_dur, vouch_aft, sn2up_sub_dur, sn2up_sub_aft, nw_talkedagmoder, vlgid_round, respid), missing
* STEP 142: SOCIAL-NETWORK HETEROGENEITY MODEL

xi: areg lyieldr c.vouch_dur##i.sn2up_sub c.vouch_aft##i.sn2up_sub sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round, absorb(vlgid_round) cluster(respid)

estimates store heterogeneity_network
* STEP 143: CHECK SOCIAL-NETWORK VARIABLE RELATIONSHIPS

tab sn2up_sub sn2up_sub_dur if round == 2, missing

tab sn2up_sub sn2up_sub_aft if round == 3, missing
* STEP 144: INSPECT SOCIAL-NETWORK VARIABLES

describe sn2up_sub sn2up_sub_dur sn2up_sub_aft nw_talkedagmoder
* STEP 147: CHECK SAVED HETEROGENEITY MODELS (STE 145, 146 OT NECESSSARY)

estimates dir
* STEP 148: RESTORE PRIOR FERTILISER EXPERIENCE MODEL

estimates restore final_heterogeneity_yield
* STEP 149: ROBUSTNESS CHECK - PRIOR FERTILISER EXPERIENCE

tab e11tr if round == 2, missing
* STEP 150: ALTERNATIVE MEASURE OF PRIOR FERTILISER EXPERIENCE

gen prior_fert_exp2 = .
replace prior_fert_exp2 = 0 if e11tr < 2 & !missing(e11tr) & round == 2
replace prior_fert_exp2 = 1 if e11tr >= 2 & !missing(e11tr) & round == 2

label define fert_exp2 0 "Less than 2 years" 1 "2 or more years"
label values prior_fert_exp2 fert_exp2
label variable prior_fert_exp2 "Alternative prior fertilizer experience"
* STEP 150A: CREATE ALTERNATIVE EXPERIENCE VARIABLE

gen prior_fert_exp2 = .
* STEP 150B: CLASSIFY FARMERS WITH LESS THAN 2 YEARS OF PRIOR FERTILISER EXPERIENCE

replace prior_fert_exp2 = 0 if e11tr < 2 & !missing(e11tr) & round == 2
* STEP 150C: CLASSIFY FARMERS WITH 2 OR MORE YEARS OF PRIOR FERTILISER EXPERIENCE

replace prior_fert_exp2 = 1 if e11tr >= 2 & !missing(e11tr) & round == 2
* STEP 150D: LABEL ALTERNATIVE PRIOR FERTILISER EXPERIENCE (IT DISPLAY ERROR)

label define fert_exp2 0 "Less than 2 years" 1 "2 or more years"
label values prior_fert_exp2 fert_exp2
label variable prior_fert_exp2 "Alternative prior fertilizer experience"
* STEP 150E: VERIFY ALTERNATIVE PRIOR FERTILISER EXPERIENCE

tab prior_fert_exp2 if round == 2, missing
* STEP 151: EXTEND ALTERNATIVE FERTILISER EXPERIENCE ACROSS ALL ROUNDS

bysort respid: egen prior_fert_exp2_panel = max(prior_fert_exp2)

label values prior_fert_exp2_panel fert_exp2
label variable prior_fert_exp2_panel "Alternative prior fertilizer experience (all rounds)"
* STEP 152: VERIFY ALTERNATIVE FERTILISER EXPERIENCE ACROSS ALL ROUNDS

tab round prior_fert_exp2_panel, missing
* STEP 153: ROBUSTNESS CHECK - ALTERNATIVE PRIOR FERTILISER EXPERIENCE

xi: areg lyieldr c.vouch_dur##i.prior_fert_exp2_panel c.vouch_aft##i.prior_fert_exp2_panel sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(prior_fert_exp2_panel), absorb(vlgid_round) cluster(respid)

estimates store robustness_fert_exp2
* STEP 154: JOINT SIGNIFICANCE TEST - ALTERNATIVE PRIOR EXPERIENCE

test 1.prior_fert_exp2_panel#c.vouch_dur 1.prior_fert_exp2_panel#c.vouch_aft
* STEP 155: SAVE FINAL ALTERNATIVE EXPERIENCE ROBUSTNESS MODEL

estimates restore robustness_fert_exp2
estimates store final_robustness_fert_exp2

estimates dir
* STEP 156: ROBUSTNESS CHECK - CONTINUOUS AGE

xi: areg lyieldr c.vouch_dur##c.hhhage c.vouch_aft##c.hhhage sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(hhhage), absorb(vlgid_round) cluster(respid)

estimates store robustness_age_continuous
* STEP 157: JOINT SIGNIFICANCE TEST - CONTINUOUS AGE

test c.hhhage#c.vouch_dur c.hhhage#c.vouch_aft
* STEP 158: SAVE CONTINUOUS-AGE ROBUSTNESS MODEL

estimates restore robustness_age_continuous
estimates store final_robustness_age
* STEP 159: ROBUSTNESS CHECK - CONTINUOUS EDUCATION

xi: areg lyieldr c.vouch_dur##c.hhheduc c.vouch_aft##c.hhheduc sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(hhheduc), absorb(vlgid_round) cluster(respid)


* STEP 159A: STORE CONTINUOUS EDUCATION ROBUSTNESS MODEL

estimates store robust_educ_cont
* STEP 160: JOINT SIGNIFICANCE TEST - CONTINUOUS EDUCATION

test c.hhheduc#c.vouch_dur c.hhheduc#c.vouch_aft
* STEP 161: SAVE CONTINUOUS EDUCATION ROBUSTNESS MODEL

estimates restore robust_educ_cont
estimates store final_robustness_education
* STEP 162: CHECK SAVED ROBUSTNESS MODELS

estimates dir
* STEP 163: DESCRIPTIVE STATISTICS FOR FERTILISER USE

summarize lfertmaizr
* STEP 164: FERTILISER USE ACROSS SURVEY ROUNDS

tabstat lfertmaizr, by(round) statistics(n mean sd min max)
* STEP 165: ORIGINAL TREATMENT MODEL - FERTILISER USE

xi: areg lfertmaizr vouch_dur vouch_aft sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round, absorb(vlgid_round) cluster(respid)
* STEP 166: SAVE FERTILISER-USE REGRESSION

estimates store final_fertiliser_model
* STEP 167: HETEROGENEITY BY PRIOR FERTILISER EXPERIENCE
* ALTERNATIVE OUTCOME: FERTILISER USE

xi: areg lfertmaizr c.vouch_dur##i.prior_fert_exp_panel c.vouch_aft##i.prior_fert_exp_panel sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(prior_fert_exp_panel), absorb(vlgid_round) cluster(respid)

* STEP 168: JOINT TEST - PRIOR FERTILISER EXPERIENCE
* ALTERNATIVE OUTCOME: FERTILISER USE

test 1.prior_fert_exp_panel#c.vouch_dur 1.prior_fert_exp_panel#c.vouch_aft
* STEP 169: SAVE FERTILISER HETEROGENEITY MODEL

estimates store het_fert
* STEP 170: GENDER HETEROGENEITY
* ALTERNATIVE OUTCOME: FERTILISER USE

xi: areg lfertmaizr c.vouch_dur##i.hhhmale c.vouch_aft##i.hhhmale sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(hhhmale), absorb(vlgid_round) cluster(respid)
* STEP 171: JOINT TEST OF GENDER HETEROGENEITY
* OUTCOME: FERTILISER USE

test 1.hhhmale#c.vouch_dur 1.hhhmale#c.vouch_aft
* STEP 172: SAVE GENDER HETEROGENEITY MODEL
* OUTCOME: FERTILISER USE

estimates store het_gender_fert
* STEP 173: AGE HETEROGENEITY
* ALTERNATIVE OUTCOME: FERTILISER USE

xi: areg lfertmaizr c.vouch_dur##i.age_group c.vouch_aft##i.age_group sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(age_group), absorb(vlgid_round) cluster(respid)
* STEP 174: JOINT TEST OF AGE HETEROGENEITY
* OUTCOME: FERTILISER USE

test 1.age_group#c.vouch_dur 1.age_group#c.vouch_aft
* STEP 175: SAVE AGE HETEROGENEITY MODEL
* OUTCOME: FERTILISER USE

estimates store het_age_fert
* STEP 176: EDUCATION HETEROGENEITY
* OUTCOME: FERTILISER USE

xi: areg lfertmaizr c.vouch_dur##i.educ_group c.vouch_aft##i.educ_group sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(educ_group), absorb(vlgid_round) cluster(respid)
* STEP 177: JOINT TEST OF EDUCATION HETEROGENEITY
* OUTCOME: FERTILISER USE

test 1.educ_group#c.vouch_dur 1.educ_group#c.vouch_aft
* STEP 178: SAVE EDUCATION HETEROGENEITY MODEL
* OUTCOME: FERTILISER USE

estimates store het_educ_fert
* STEP 179: LITERACY HETEROGENEITY
* OUTCOME: FERTILISER USE

xi: areg lfertmaizr c.vouch_dur##i.hhhlit c.vouch_aft##i.hhhlit sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(hhhlit), absorb(vlgid_round) cluster(respid)
* STEP 180: JOINT TEST OF LITERACY HETEROGENEITY
* OUTCOME: FERTILISER USE

test 1.hhhlit#c.vouch_dur 1.hhhlit#c.vouch_aft
* STEP 181: SAVE LITERACY HETEROGENEITY MODEL
* OUTCOME: FERTILISER USE

estimates store het_lit_fert
* STEP 182: ALTERNATIVE PRIOR EXPERIENCE HETEROGENEITY
* OUTCOME: FERTILISER USE

xi: areg lfertmaizr c.vouch_dur##i.prior_fert_exp2_panel c.vouch_aft##i.prior_fert_exp2_panel sn2up_sub_dur sn2up_sub_aft i.nw_talkedagmoder*i.round if !missing(prior_fert_exp2_panel), absorb(vlgid_round) cluster(respid)
* STEP 183: JOINT TEST OF ALTERNATIVE PRIOR FERTILISER EXPERIENCE

test 1.prior_fert_exp2_panel#c.vouch_dur 1.prior_fert_exp2_panel#c.vouch_aft
* STEP 184: SAVE ALTERNATIVE EXPERIENCE FERTILISER MODEL

estimates store het_fert_exp2
