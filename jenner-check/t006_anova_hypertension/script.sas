/* the hypertension data set */
data hyper;
  * modify path to point to your files;
  infile datalines;
  input n1-n12;
  if _n_<4 then biofeed='P';
           else biofeed='A';
  if _n_ in(1,4) then drug='X';
  if _n_ in(2,5) then drug='Y';
  if _n_ in(3,6) then drug='Z';
  array nall {12} n1-n12;
  do i=1 to 12;
      if i>6 then diet='Y';
                 else diet='N';
          bp=nall{i};
          cell=drug||biofeed||diet;
          output;
  end;
  drop i n1-n12;
datalines;
170 175 165 180 160 158 161 173 157 152 181 190
186 194 201 215 219 209 164 166 159 182 187 174
180 187 199 170 204 194 162 184 183 156 180 173
173 194 197 190 176 198 164 190 169 164 176 175
189 194 217 206 199 195 171 173 196 199 180 203
202 228 190 206 224 204 205 199 170 160 179 179
;
run;
proc print data=hyper;
run;
/* tabulation of blood pressure means, standard deviations and counts by drug */
proc tabulate data=hyper;
  class drug;
  var bp;
  table drug,
        bp*(mean std n);
run;
/* cross-tabulation by drug, diet, and biofeedback */
proc tabulate data=hyper;
  class  drug diet biofeed;
  var bp;
  table drug*diet*biofeed,
        bp*(mean std n);
run;
/* one-way ANOVA with only drug main effect */
proc anova data=hyper;
  class drug;
  model bp = drug;
run;
/* two-way main effects ANOVA with drug and diet effects */
proc anova data=hyper;
  class drug diet;
  model bp = drug diet;
run;
/* one-way main effects ANOVA with cell main effect */
proc anova data=hyper;
  class cell;
  model bp = cell;
run;
/* test equal variance and check for significant differences of 
  group means using Tukey's comparison */
proc anova data=hyper;
  class drug;
  model bp = drug;
  means drug /hovtest tukey cldiff;
run;
/* add Welch adjustment as an example */
proc anova data=hyper;
  class drug;
  model bp = drug;
  means drug /hovtest tukey cldiff welch;
run;
/* three-way main effects model */
proc anova data=hyper;
  class drug diet biofeed;
  model bp = drug diet biofeed;
run;