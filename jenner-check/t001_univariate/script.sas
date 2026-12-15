/* Environment substitution: a 40-row sample of stroke-data-sas.csv replaces
   the PROC IMPORT of a local path; the analysis steps below are the author's. */
data work.stroke;
	infile datalines dsd dlm='|' truncover;
	length id 8 gender $ 6 age 8 hypertension 8 heart_disease 8 ever_married $ 3
		work_type $ 13 Residence_type $ 5 avg_glucose_level 8 bmi 8 smoking_status $ 16 stroke 8;
	input id gender $ age hypertension heart_disease ever_married $ work_type $
		Residence_type $ avg_glucose_level bmi smoking_status $ stroke;
datalines;
59125|Female|53|0|0|Yes|Govt_job|Urban|64.17|41.5|never smoked|1
28484|Female|78|0|0|Yes|Self-employed|Rural|109.47|30.8|never smoked|1
28681|Female|70|1|0|Yes|Self-employed|Urban|99.6|34.3|formerly smoked|0
30850|Male|72|0|0|Yes|Private|Urban|81.05|30.3|Unknown|0
2846|Female|46|0|0|Yes|Private|Rural|85.81|20.2|formerly smoked|0
57419|Male|59|0|0|Yes|Private|Rural|96.16|44.1|Unknown|1
68034|Female|53|1|0|Yes|Govt_job|Urban|83.73|32.5|never smoked|0
60158|Female|28|0|0|No|Private|Rural|96.86|29|Unknown|0
67724|Female|65|0|0|Yes|Private|Rural|70.06|35.8|Unknown|0
15104|Female|26|0|0|Yes|Private|Rural|88.79|24.9|never smoked|0
39632|Female|53|0|0|Yes|Private|Urban|209.5|41.8|never smoked|0
20426|Female|78|1|0|No|Private|Urban|203.87|45.7|never smoked|1
36820|Male|64|1|0|Yes|Private|Rural|78.43|30.2|smokes|0
62607|Male|15|0|0|No|Private|Urban|75.77|38|never smoked|0
42996|Female|36|0|0|No|Govt_job|Rural|126.82|23.3|never smoked|0
44338|Female|16|0|0|No|children|Rural|110.63|19.5|Unknown|0
42563|Female|57|1|1|Yes|Private|Rural|231.72|45.7|formerly smoked|0
11238|Male|46|0|0|Yes|Private|Rural|92.81|30.8|Unknown|0
32103|Male|59|0|0|Yes|Self-employed|Urban|76.51|29.8|never smoked|0
56156|Other|26|0|0|No|Private|Rural|143.33|22.4|formerly smoked|0
31154|Female|39|0|0|Yes|Self-employed|Urban|97.76|29.6|smokes|1
60491|Female|78|0|0|Yes|Private|Urban|58.57|24.2|Unknown|1
45535|Male|68|0|0|Yes|Private|Rural|233.94|42.4|never smoked|1
66866|Female|48|0|0|Yes|Private|Urban|74.11|20.5|never smoked|1
49646|Male|72|0|1|Yes|Self-employed|Rural|113.63|26.5|Unknown|0
45048|Female|21|0|0|No|Private|Urban|134.45|29.1|never smoked|0
23410|Female|72|0|0|Yes|Private|Rural|97.92|26.9|smokes|1
8045|Female|74|1|0|Yes|Private|Urban|70.28|21.8|never smoked|1
59916|Female|56|0|0|Yes|Private|Rural|200.98|30.4|smokes|0
10603|Female|68|0|0|Yes|Private|Rural|81.38|23.1|Unknown|0
50098|Male|54|0|0|Yes|Private|Rural|150.27|38.2|smokes|0
67855|Female|40|0|0|Yes|Private|Rural|95.04|42.4|never smoked|0
71673|Female|79|0|0|Yes|Private|Urban|110.85|24.1|formerly smoked|1
54312|Female|76|1|0|Yes|Self-employed|Urban|209.58||never smoked|0
61300|Male|20|0|0|No|Private|Urban|55.25|20.4|never smoked|0
72836|Female|59|0|0|Yes|Private|Urban|65.98|31.1|Unknown|0
65731|Male|57|0|0|Yes|Self-employed|Urban|83.64|29.4|smokes|0
31091|Male|34|0|1|Yes|Private|Urban|106.23||formerly smoked|0
36857|Male|77|0|0|Yes|Self-employed|Rural|162.14|32.6|formerly smoked|1
49495|Female|18|0|0|No|Private|Rural|168.15|48.5|never smoked|0
;
run;

proc stdize data=stroke out=stroke reponly method=median;
run;

data stroke;
	set stroke;
	if gender='Other' then delete;
run;

/* Variables quanti */

proc means data=stroke n nmiss min q1 mean q3 max;
	var age avg_glucose_level bmi;
run;

proc sgplot data=stroke;
	histogram age/showbins;
run;

proc sgplot data=stroke;
	histogram avg_glucose_level/showbins;
run;

proc sgplot data=stroke;
	histogram bmi/showbins;
run;

/* Variables quali */

proc freq data=stroke;
	tables gender hypertension heart_disease ever_married work_type
			Residence_type smoking_status;
run;

proc freq data=stroke;
	tables gender;
run;

data stroke;
	set stroke;
	if gender='Other' then delete;
run;

proc freq data=stroke;
	tables gender;
run;

proc sgplot data=stroke;
	vbar gender/stat=percent;
run;

proc freq data=stroke;
	tables hypertension;
run;

proc sgplot data=stroke;
	vbar hypertension/stat=percent;
run;

proc freq data=stroke;
	tables heart_disease;
run;

proc sgplot data=stroke;
	vbar heart_disease/stat=percent;
run;

proc freq data=stroke;
	tables ever_married;
run;

proc sgplot data=stroke;
	vbar ever_married/stat=percent;
run;

proc freq data=stroke;
	tables work_type;
run;

proc sgplot data=stroke;
	vbar work_type/stat=percent;
run;

proc freq data=stroke;
	tables Residence_type;
run;

proc sgplot data=stroke;
	vbar Residence_type/stat=percent;
run;

proc freq data=stroke;
	tables smoking_status;
run;

proc sgplot data=stroke;
	vbar smoking_status/stat=percent;
run;

/* Variable cible */

proc freq data=stroke;
	tables stroke;
run;

proc sgplot data=stroke;
	vbar stroke/stat=percent;
run;

