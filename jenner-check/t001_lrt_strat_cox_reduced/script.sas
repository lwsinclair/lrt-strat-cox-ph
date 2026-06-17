/*****************************************************************************/
/* Stratified Cox Proportional Hazards Model - reduced model with Type I     */
/* sequential tests.                                                         */
/*                                                                           */
/* Derived from SpectrumHealthResearch/lrt-strat-cox-ph: this is exactly the */
/* reduced-model PROC PHREG step the %lrt_strat_cox_ph macro generates for   */
/*   strata_vars=clinic, quant_covariates=dose, class_covariates=prison,     */
/*   class_opts=param=glm                                                    */
/* (the README "addicts" example - 238 heroin addicts, time in days until    */
/* departure from clinic; clinic violates PH so it is used as a stratum).    */
/* The macro fits this model with the TYPE1 option so the sequential         */
/* -2 LogLikelihood can be differenced against the full model for the        */
/* likelihood ratio test.                                                    */
/*****************************************************************************/

data addicts;
  input survt status clinic prison dose;
  datalines;
428 1 1 0 50
275 1 1 1 55
262 1 1 0 55
183 1 1 0 30
259 1 1 1 65
714 1 1 0 55
438 1 1 0 65
796 0 1 1 60
892 1 1 0 50
393 1 1 1 65
161 1 1 0 80
836 1 1 1 60
523 1 1 0 55
612 1 1 0 70
212 1 1 1 40
399 1 1 0 60
771 1 1 0 65
514 1 1 0 50
512 0 1 0 80
624 1 2 1 80
209 1 2 1 100
341 1 2 0 60
299 1 2 0 40
826 0 2 0 80
262 1 2 1 60
566 1 2 1 80
368 1 2 1 60
677 0 2 0 100
744 0 2 0 60
510 1 2 0 80
245 1 2 1 70
751 1 2 0 50
837 1 2 0 50
811 0 2 0 80
612 1 2 0 70
;
run;

proc phreg data=addicts;
  class prison clinic / param=glm;
  model survt*status(0) = dose prison / type1;
  strata clinic;
run;
