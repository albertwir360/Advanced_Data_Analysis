proc print data=sashelp.iris; 
run;
* use complete linkage and show last 15 merges;
proc cluster data=sashelp.iris method=complete outtree=iriscomplete print=15;
   var petal: sepal:;
   copy species;
   ods select ClusterHistory Dendrogram;
run;
* try 3 clusters because we know there are 3 species;
proc tree data=iriscomplete noprint ncl=3 out=out;
   copy petal: sepal: species;
run;
proc print data=out;
run;
* cross-tabulation to see how well clusters match up with species;
proc freq data=out;
  tables cluster*species/ nopercent norow nocol;
run;
* use single linkage and show last 15 merges;
proc cluster data=sashelp.iris method=single outtree=irissingle print=15;
   var petal: sepal:;
   copy species;
   ods select ClusterHistory Dendrogram;
run;
proc tree data=irissingle noprint ncl=3 out=outs;
   copy petal: sepal: species;
run;
proc print data=outs;
run;
proc freq data=outs;
  tables cluster*species/ nopercent norow nocol;
run;
* use average linkage and show last 15 merges;
proc cluster data=sashelp.iris method=average outtree=irisaverage print=15;
   var petal: sepal:;
   copy species;
   ods select ClusterHistory Dendrogram;
run;
proc tree data=irisaverage noprint ncl=3 out=outa;
   copy petal: sepal: species;
run;
proc print data=outa;
run;
proc freq data=outa;
  tables cluster*species/ nopercent norow nocol;
run;
* get ccc and pseudo t^2 and F stats and diagnostic plots for average linkage case;
proc cluster data=sashelp.iris method=average ccc pseudo print=15 plots=all;
	var petal: sepal:;
   	copy species;
	ods select ClusterHistory Dendrogram CccPsfAndPsTSqPlot;
run;
* U.S. air quality data set;
data usair;
  infile datalines expandtabs;
  input city $16. so2 temperature factories population windspeed rain rainydays;
datalines;
Phoenix          10      70.3    213     582     6.0     7.05    36
Little Rock      13      61.0    91      132     8.2     48.52   100
San Francisco    12      56.7    453     716     8.7     20.66   67
Denver           17      51.9    454     515     9.0     12.95   86
Hartford         56      49.1    412     158     9.0     43.37   127
Wilmington       36      54.0    80      80      9.0     40.25   114
Washington       29      57.3    434     757     9.3     38.89   111
Jacksonville     14      68.4    136     529     8.8     54.47   116
Miami            10      75.5    207     335     9.0     59.80   128
Atlanta          24      61.5    368     497     9.1     48.34   115
Chicago         110      50.6   3344    3369    10.4     34.44   122
Indianapolis     28      52.3    361     746     9.7     38.74   121
Des Moines       17      49.0    104     201     11.2    30.85   103
Wichita           8      56.6    125     277     12.7    30.58   82
Louisville       30      55.6    291     593     8.3     43.11   123
New Orleans       9      68.3    204     361     8.4     56.77   113
Baltimore        47      55.0    625     905     9.6     41.31   111
Detroit          35      49.9    1064    1513    10.1    30.96   129
Minneapolis      29      43.5    699     744     10.6    25.94   137
Kansas City      14      54.5    381     507     10.0    37.00   99
St. Louis        56      55.9    775     622     9.5     35.89   105
Omaha            14      51.5    181     347     10.9    30.18   98
Albuquerque      11      56.8    46      244     8.9     7.77    58
Albany           46      47.6    44      116     8.8     33.36   135
Buffalo          11      47.1    391     463     12.4    36.11   166
Cincinnati       23      54.0    462     453     7.1     39.04   132
Cleveland        65      49.7    1007    751     10.9    34.99   155
Columbus         26      51.5    266     540     8.6     37.01   134
Philadelphia     69      54.6    1692    1950    9.6     39.93   115
Pittsburgh       61      50.4    347     520     9.4     36.22   147
Providence       94      50.0    343     179     10.6    42.75   125
Memphis          10      61.6    337     624     9.2     49.10   105
Nashville        18      59.4    275     448     7.9     46.00   119
Dallas            9      66.2    641     844     10.9    35.94   78
Houston          10      68.9    721     1233    10.8    48.19   103
Salt Lake City   28      51.0    137     176     8.7     15.17   89
Norfolk          31      59.3    96      308     10.6    44.68   116
Richmond         26      57.8    197     299     7.6     42.59   115
Seattle          29      51.1    379     531     9.4     38.79   164
Charleston       31      55.2    35      71      6.5     40.75   148
Milwaukee        16      45.7    569     717     11.8    29.07   123
;
run;
proc print data=usair;
run;
* use univariate analysis to identify extreme observations;
proc univariate data=usair;
  var temperature--rainydays;
  id city;
  ods select ExtremeObs;
run;
*remove Chicago and Phoenix which are deemed extreme on several variables;
data usair2;
  set usair;
  if city not in('Chicago','Phoenix');
run;
* variables are on very different scales, so standardize measurements;
* use complete linkage and obtain ccc values for number of clusters;
proc cluster data=usair2 method=complete ccc std outtree=complete;
  var temperature--rainydays;
  id city;
  copy so2;
  ods select ClusterHistory Dendrogram CubicClusCritPlot;
run;
* number of clusters is not obvious from ccc diagnostics, 
  but we choose 4 to continue on with analysis as an illustrative example;
* obtain the 4 clusters for analysis and retain original variables for later analyses;
proc tree data=complete out=clusters n=4 noprint;
  copy city so2 temperature--rainydays;
run;
* sort by cluster so we can do analysis by cluster;
proc sort data=clusters;
 by cluster;
run;
proc print data=clusters;
run;
* do means analysis on variables by cluster;
proc means data=clusters;
 var temperature--rainydays;
 by cluster;
run;
* perform principal components analysis on cluster data to extract 2 most prominent features;
proc princomp data=clusters n=2 out=pcout;
  var temperature--rainydays;
run;
* visualize the data points in the first two principal 
  coordinates and see where the clustered values are in this space;
proc sgplot data=pcout;
  scatter y=prin1 x=prin2 / markerchar=cluster;
run;
* visualize the distribution of SO2 values by cluster;
proc sgplot data=clusters;
  vbox so2 / category=cluster;
run;
* perform an analysis of variance on the SO2 levels as a function of cluster;
proc anova data=clusters;
  class cluster;
  model so2=cluster;
  means cluster/ hovtest cldiff tukey;
  ods select OverallANOVA CLDiffs HOVFTest;
run;
* nonparametric tests to avoid normality assumption;
* use the Dwass, Steel, Critchlow-Fligner multiple comparison procedure for multiple comparisons in nonparametric 1-way ANOVA;
proc npar1way data=clusters wilcoxon DSCF;
	class cluster;
  	var so2;
run;

