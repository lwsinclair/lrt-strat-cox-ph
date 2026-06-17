/*****************************************************************************/
/* Stratified Cox PH with TWO stratifying variables - reduced model.        */
/*                                                                           */
/* Derived from SpectrumHealthResearch/lrt-strat-cox-ph. The macro's SASGF  */
/* 2020 update added support for multiple stratifying variables: with       */
/*   strata_vars = clinic site                                              */
/* the macro stratifies PROC PHREG by both factors. This bundle exercises   */
/* that two-stratum reduced-model path on a small mock cohort (treatment    */
/* dose as the quant covariate, prison record as the class covariate).      */
/*****************************************************************************/

data cohort;
  input survt status clinic site prison dose;
  datalines;
428 1 1 1 0 50
275 1 1 1 1 55
262 1 1 2 0 55
183 1 1 2 0 30
259 1 1 1 1 65
714 1 1 2 0 55
438 1 1 1 0 65
796 0 1 2 1 60
892 1 1 1 0 50
393 1 1 2 1 65
161 1 1 1 0 80
836 1 1 2 1 60
523 1 1 1 0 55
612 1 1 2 0 70
624 1 2 1 1 80
209 1 2 2 1 100
341 1 2 1 0 60
299 1 2 2 0 40
826 0 2 1 0 80
262 1 2 2 1 60
566 1 2 1 1 80
368 1 2 2 1 60
677 0 2 1 0 100
744 0 2 2 0 60
510 1 2 1 0 80
245 1 2 2 1 70
751 1 2 1 0 50
837 1 2 2 0 50
811 0 2 1 0 80
612 1 2 2 0 70
;
run;

proc phreg data=cohort;
  class prison clinic site / param=glm;
  model survt*status(0) = dose prison / type1;
  strata clinic site;
run;
