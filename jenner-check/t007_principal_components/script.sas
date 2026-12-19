*data from princomp Procedure>> Getting Started;
data Crime;
   input State $1-15 Murder Rape Robbery Assault
         Burglary Larceny Auto_Theft;
   datalines;
Alabama        14.2 25.2  96.8 278.3 1135.5 1881.9 280.7
Alaska         10.8 51.6  96.8 284.0 1331.7 3369.8 753.3
Arizona         9.5 34.2 138.2 312.3 2346.1 4467.4 439.5
Arkansas        8.8 27.6  83.2 203.4  972.6 1862.1 183.4
California     11.5 49.4 287.0 358.0 2139.4 3499.8 663.5
Colorado        6.3 42.0 170.7 292.9 1935.2 3903.2 477.1
Connecticut     4.2 16.8 129.5 131.8 1346.0 2620.7 593.2
Delaware        6.0 24.9 157.0 194.2 1682.6 3678.4 467.0
Florida        10.2 39.6 187.9 449.1 1859.9 3840.5 351.4
Georgia        11.7 31.1 140.5 256.5 1351.1 2170.2 297.9
Hawaii          7.2 25.5 128.0  64.1 1911.5 3920.4 489.4
Idaho           5.5 19.4  39.6 172.5 1050.8 2599.6 237.6
Illinois        9.9 21.8 211.3 209.0 1085.0 2828.5 528.6
Indiana         7.4 26.5 123.2 153.5 1086.2 2498.7 377.4
Iowa            2.3 10.6  41.2  89.8  812.5 2685.1 219.9
Kansas          6.6 22.0 100.7 180.5 1270.4 2739.3 244.3
Kentucky       10.1 19.1  81.1 123.3  872.2 1662.1 245.4
Louisiana      15.5 30.9 142.9 335.5 1165.5 2469.9 337.7
Maine           2.4 13.5  38.7 170.0 1253.1 2350.7 246.9
Maryland        8.0 34.8 292.1 358.9 1400.0 3177.7 428.5
Massachusetts   3.1 20.8 169.1 231.6 1532.2 2311.3 1140.1
Michigan        9.3 38.9 261.9 274.6 1522.7 3159.0 545.5
Minnesota       2.7 19.5  85.9  85.8 1134.7 2559.3 343.1
Mississippi    14.3 19.6  65.7 189.1  915.6 1239.9 144.4
Missouri        9.6 28.3 189.0 233.5 1318.3 2424.2 378.4
Montana         5.4 16.7  39.2 156.8  804.9 2773.2 309.2
Nebraska        3.9 18.1  64.7 112.7  760.0 2316.1 249.1
Nevada         15.8 49.1 323.1 355.0 2453.1 4212.6 559.2
New Hampshire   3.2 10.7  23.2  76.0 1041.7 2343.9 293.4
New Jersey      5.6 21.0 180.4 185.1 1435.8 2774.5 511.5
New Mexico      8.8 39.1 109.6 343.4 1418.7 3008.6 259.5
New York       10.7 29.4 472.6 319.1 1728.0 2782.0 745.8
North Carolina 10.6 17.0  61.3 318.3 1154.1 2037.8 192.1
North Dakota    0.9  9.0  13.3  43.8  446.1 1843.0 144.7
Ohio            7.8 27.3 190.5 181.1 1216.0 2696.8 400.4
Oklahoma        8.6 29.2  73.8 205.0 1288.2 2228.1 326.8
Oregon          4.9 39.9 124.1 286.9 1636.4 3506.1 388.9
Pennsylvania    5.6 19.0 130.3 128.0  877.5 1624.1 333.2
Rhode Island    3.6 10.5  86.5 201.0 1489.5 2844.1 791.4
South Carolina 11.9 33.0 105.9 485.3 1613.6 2342.4 245.1
South Dakota    2.0 13.5  17.9 155.7  570.5 1704.4 147.5
Tennessee      10.1 29.7 145.8 203.9 1259.7 1776.5 314.0
Texas          13.3 33.8 152.4 208.2 1603.1 2988.7 397.6
Utah            3.5 20.3  68.8 147.3 1171.6 3004.6 334.5
Vermont         1.4 15.9  30.8 101.2 1348.2 2201.0 265.2
Virginia        9.0 23.3  92.1 165.7  986.2 2521.2 226.7
Washington      4.3 39.6 106.2 224.8 1605.6 3386.9 360.3
West Virginia   6.0 13.2  42.2  90.9  597.4 1341.7 163.3
Wisconsin       2.8 12.9  52.2  63.7  846.9 2614.2 220.7
Wyoming         5.4 21.9  39.7 173.9  811.6 2772.2 282.0
;
* check pairwise scatter plot of crime type rates;
proc sgscatter data=Crime;
	matrix Murder--Auto_Theft;
run;
* compute correlations;
proc corr data=Crime;
run;
* obtain principal components analysis;
proc princomp data=Crime;
   id State;
run;
* get visualizations of components;
proc princomp data=Crime plots= score(ellipse ncomp=3);
   id State;
   ods select ScorePlot;
run;
* start decathlon example;
data decathlon;
  infile datalines;
  input name $ 1-13 run100 Ljump shot Hjump 
		run400 hurdle discus polevlt javelin run1500 dscore;
datalines;
Schenk       11.25   7.43    15.48   2.27    48.90   15.13   49.28   4.7     61.32   268.95  8488
Voss         10.87   7.45    14.97   1.97    47.71   14.46   44.36   5.1     61.76   273.02  8399
Steen        11.18   7.44    14.20   1.97    48.29   14.81   43.66   5.2     64.16   263.20  8328
Thompson     10.62   7.38    15.02   2.03    49.06   14.72   44.80   4.9     64.04   285.11  8306
Blondel      11.02   7.43    12.92   1.97    47.44   14.40   41.20   5.2     57.46   256.64  8286
Plaziat      10.83   7.72    13.58   2.12    48.34   14.18   43.06   4.9     52.18   274.07  8272
Bright       11.18   7.05    14.12   2.06    49.34   14.39   41.68   5.7     61.60   291.20  8216
De wit       11.05   6.95    15.34   2.00    48.21   14.36   41.32   4.8     63.00   265.86  8189
Johnson      11.15   7.12    14.52   2.03    49.15   14.66   42.36   4.9     66.46   269.62  8180
Tarnovetsky  11.23   7.28    15.25   1.97    48.60   14.76   48.02   5.2     59.48   292.24  8167
Keskitalo    10.94   7.45    15.34   1.97    49.94   14.25   41.86   4.8     66.64   295.89  8143
Gaehwiler    11.18   7.34    14.48   1.94    49.02   15.11   42.76   4.7     65.84   256.74  8114
Szabo        11.02   7.29    12.92   2.06    48.23   14.94   39.54   5.0     56.80   257.85  8093
Smith        10.99   7.37    13.61   1.97    47.83   14.70   43.88   4.3     66.54   268.97  8083
Shirley      11.03   7.45    14.20   1.97    48.94   15.44   41.66   4.7     64.00   267.48  8036
Poelman      11.09   7.08    14.51   2.03    49.89   14.78   43.20   4.9     57.18   268.54  8021
Olander      11.46   6.75    16.07   2.00    51.28   16.06   50.66   4.8     72.60   302.42  7869
Freimuth     11.57   7.00    16.60   1.94    49.84   15.00   46.66   4.9     60.20   286.04  7860
Warming      11.07   7.04    13.41   1.94    47.97   14.96   40.38   4.5     51.50   262.41  7859
Hraban       10.89   7.07    15.84   1.79    49.68   15.38   45.32   4.9     60.48   277.84  7781
Werthner     11.52   7.36    13.93   1.94    49.99   15.64   38.82   4.6     67.04   266.42  7753
Gugler       11.49   7.02    13.80   2.03    50.60   15.22   39.08   4.7     60.92   262.93  7745
Penalver     11.38   7.08    14.31   2.00    50.24   14.97   46.34   4.4     55.68   272.68  7743
Kruger       11.30   6.97    13.23   2.15    49.98   15.38   38.72   4.6     54.34   277.84  7623
Lee Fu-An    11.00   7.23    13.15   2.03    49.73   14.96   38.06   4.5     52.82   285.57  7579
Mellado      11.33   6.83    11.63   2.06    48.37   15.39   37.52   4.6     55.42   270.07  7517
Moser        11.10   6.98    12.69   1.82    48.63   15.13   38.04   4.7     49.52   261.90  7505
Valenta      11.51   7.01    14.17   1.94    51.16   15.18   45.84   4.6     56.28   303.17  7422
O'Connell    11.26   6.90    12.41   1.88    48.24   15.61   38.02   4.4     52.68   272.06  7310
Richards     11.50   7.09    12.94   1.82    49.27   15.56   42.32   4.5     53.50   293.85  7237
Gong         11.43   6.22    13.98   1.91    51.25   15.88   46.18   4.6     57.84   294.99  7231
Miller       11.47   6.43    12.33   1.94    50.30   15.00   38.72   4.0     57.26   293.72  7016
Kwang-Ik     11.57   7.19    10.27   1.91    50.71   16.20   34.36   4.1     54.94   269.98  6907
Kunwar       12.12   5.83    9.71    1.70    52.32   17.05   27.10   2.6     39.10   281.24  5339
;
run;
proc print data=decathlon;
run;
proc univariate data=decathlon;
 var dscore;
 id name;
 ods select Quantiles ExtremeObs;
run;
proc sgplot data=decathlon;
  vbox dscore / datalabel=name;
run;
* remove extreme point and multiple variables where smaller is better by -1 so increasing is better for all variables;
data decathlon;
  set decathlon;
  if dscore > 6000;
  run100=run100*-1;
  run400=run400*-1;
  hurdle=hurdle*-1;
  run1500=run1500*-1;
run;
proc print data=decathlon;
run;
* perform principal components analysis on the individual event measurements;
proc princomp data=decathlon out=pcout;
 var run100--run1500;
 id name;
run;
proc print data=pcout;
run;
* rank based on descending score and add a posn variable to the data set that contains the ranking;
proc rank data=pcout out=pcout descending;
 var dscore;
 ranks posn;
run;
proc print data=pcout;
run;
* use a scatter plot to visualize the ranks with respect to the first two principal components;
proc sgplot data=pcout;
  scatter y=prin1 x=prin2 / markerchar=posn;
run;
* compare the relationship of decathlon score to each of these principal components;
proc sgscatter data=pcout;
  compare y=dscore x=(prin1 prin2);
run;
* compare correlation of the dscore variable with the first 2 principal components;
proc corr data=pcout;
  var dscore prin1 prin2;
run;
* look at the correlation of dscore with all principal components;
proc corr data=pcout;
  var dscore prin1--prin10;
run;
* start pain data set;
data pain (type = corr);
	* modify file path to match your files;
	infile datalines expandtabs missover;
	input _type_ $  _name_ $   p1 - p9;
datalines;
CORR   p1 1.0
CORR   p2 -.0385    1.0
CORR   p3 .6066     -.0693    1.0
CORR   p4 .4507     -.1167    .5916     1.0
CORR   p5 .0320     .4881     .0317     -.0802    1.0
CORR   p6 -.2877    .4271     -.1336    -.2073    .4731     1.0
CORR   p7 -.2974    .3045     -.2404    -.1850    .4138     .6346     1.0
CORR   p8 .4526     -.3090    .5886     .6286     -.1397    -.1329    -.2599    1.0
CORR   p9 .2952     -.1704    .3165     .3680     -.2367    -.1541    -.2893    .4047     1.0
N      N  123  123  123  123  123  123  123   123  123
;
run;
proc print data=pain;
run;
* get pca and interpret results-- note type option to princomp, though not needed;
* note some results cannot be obtained when using corr or other special data types;
proc princomp data=pain;
	var p1--p9;
run;
* brute force principal component regression example;
* linear regression for dscore on first 2 principal components;
proc reg data=pcout;
	model dscore = prin1--prin2;
run;
* forward selection with all 10 pc's;
proc reg data=pcout;
	model dscore = prin1--prin10/selection =forward sle=.05;
run;
* considering forward selected model;
proc reg data=pcout;
	model dscore = prin1--prin6;
run;
