data uscrime;
	infile datalines expandtabs;
    input R Age S Ed Ex0 Ex1 LF M N NW U1 U2 W X;
datalines;
79.1	151	1	91	58	56	510	950	33	301	108	41	394	261
163.5	143	0	113	103	95	583	1012	13	102	96	36	557	194
57.8	142	1	89	45	44	533	969	18	219	94	33	318	250
196.9	136	0	121	149	141	577	994	157	80	102	39	673	167
123.4	141	0	121	109	101	591	985	18	30	91	20	578	174
68.2	121	0	110	118	115	547	964	25	44	84	29	689	126
96.3	127	1	111	82	79	519	982	4	139	97	38	620	168
155.5	131	1	109	115	109	542	969	50	179	79	35	472	206
85.6	157	1	90	65	62	553	955	39	286	81	28	421	239
70.5	140	0	118	71	68	632	1029	7	15	100	24	526	174
167.4	124	0	105	121	116	580	966	101	106	77	35	657	170
84.9	134	0	108	75	71	595	972	47	59	83	31	580	172
51.1	128	0	113	67	60	624	972	28	10	77	25	507	206
66.4	135	0	117	62	61	595	986	22	46	77	27	529	190
79.8	152	1	87	57	53	530	986	30	72	92	43	405	264
94.6	142	1	88	81	77	497	956	33	321	116	47	427	247
53.9	143	0	110	66	63	537	977	10	6	114	35	487	166
92.9	135	1	104	123	115	537	978	31	170	89	34	631	165
75.0	130	0	116	128	128	536	934	51	24	78	34	627	135
122.5	125	0	108	113	105	567	985	78	94	130	58	626	166
74.2	126	0	108	74	67	602	984	34	12	102	33	557	195
43.9	157	1	89	47	44	512	962	22	423	97	34	288	276
121.6	132	0	96	87	83	564	953	43	92	83	32	513	227
96.8	131	0	116	78	73	574	1038	7	36	142	42	540	176
52.3	130	0	116	63	57	641	984	14	26	70	21	486	196
199.3	131	0	121	160	143	631	1071	3	77	102	41	674	152
34.2	135	0	109	69	71	540	965	6	4	80	22	564	139
121.6	152	0	112	82	76	571	1018	10	79	103	28	537	215
104.3	119	0	107	166	157	521	938	168	89	92	36	637	154
69.6	166	1	89	58	54	521	973	46	254	72	26	396	237
37.3	140	0	93	55	54	535	1045	6	20	135	40	453	200
75.4	125	0	109	90	81	586	964	97	82	105	43	617	163
107.2	147	1	104	63	64	560	972	23	95	76	24	462	233
92.3	126	0	118	97	97	542	990	18	21	102	35	589	166
65.3	123	0	102	97	87	526	948	113	76	124	50	572	158
127.2	150	0	100	109	98	531	964	9	24	87	38	559	153
83.1	177	1	87	58	56	638	974	24	349	76	28	382	254
56.6	133	0	104	51	47	599	1024	7	40	99	27	425	225
82.6	149	1	88	61	54	515	953	36	165	86	35	395	251
115.1	145	1	104	82	74	560	981	96	126	88	31	488	228
88.0	148	0	122	72	66	601	998	9	19	84	20	590	144
54.2	141	0	109	56	54	523	968	4	2	107	37	489	170
82.3	162	1	99	75	70	522	996	40	208	73	27	496	224
103.0	136	0	121	95	96	574	1012	29	36	111	37	622	162
45.5	139	1	88	46	41	480	968	19	49	135	53	457	249
50.8	126	0	104	106	97	599	989	40	24	78	25	593	171
84.9	130	0	121	90	91	623	1049	3	22	113	40	588	160
;
run;
proc reg data=uscrime;
	model R = ex0 x ed age u2/ ss1 ss2;
	ods select ParameterEstimates ANOVA;
run;
* ss2 in proc reg is the same as ss3 in proc glm;
proc glm data=uscrime;
	model R = ex0 x ed age u2/ ss1 ss3;
	ods select ParameterEstimates ModelANOVA;
run;
proc genmod data=uscrime;
	* normal and identity are defaults for dist and link when response is 
	  not given as events/trials, so there is no need to set those options 
	  here but we could set like in the textbook;
	model R = ex0 x ed age u2/ type1 type3;
	ods select ModelInfo ParameterEstimates ModelFit Type1 Type3;
run;
data ghq;
  infile datalines expandtabs;
  input ghq sex $ cases noncases;
  total=cases+noncases;
datalines;
0       F       4       80
1       F       4       29
2       F       8       15
3       F       6       3
4       F       4       2
5       F       6       1
6       F       3       1
7       F       2       0
8       F       3       0
9       F       2       0
10      F       1       0
0       M       1       36
1       M       2       25
2       M       2       8
3       M       1       4
4       M       3       1
5       M       3       1
6       M       2       1
7       M       4       2
8       M       3       1
9       M       2       0
10      M       2       0
;
run;
proc logistic data=ghq;
   	class sex / param=ref;
   	model cases/total=ghq sex;
   	ods select ModelInfo ClassLevelInfo ParameterEstimates Type3;
run;
proc genmod data=ghq;
   	class sex ;
   	model cases/total=ghq sex/ type3;
   	ods select ModelInfo ParameterEstimates ModelFit Type3;
run;
data ozkids;
	infile datalines dlm=' ,' expandtabs missover;
    input cell origin $ sex $ grade $ type $ days @;
        do until (days=.);
          output;
          input days @;
        end;
datalines;
1	A	M	F0	SL	2,11,14
2	A	M	F0	AL	5,5,13,20,22
3	A	M	F1	SL	6,6,15
4	A	M	F1	AL	7,14
5	A	M	F2	SL	6,32,53,57
6	A 	M	F2	AL	14,16,16,17,40,43,46
7	A	M	F3	SL	12,15
8	A	M	F3	AL	8,23,23,28,34,36,38
9	A	F	F0	SL	3
10	A 	F	F0	AL	5,11,24,45
11	A	F	F1	SL	5,6,6,9,13,23,25,32,53,54
12	A	F	F1	AL	5,5,11,17,19
13	A	F	F2	SL	8,13,14,20,47,48,60,81
14	A	F	F2	AL	2
15	A	F	F3	SL	5,9,7
16	A	F	F3	AL	0,2,3,5,10,14,21,36,40
17	N	M	F0	SL	6,17,67
18	N	M	F0	AL	0,0,2,7,11,12
19	N	M	F1	SL	0,0,5,5,5,11,17
20	N	M	F1	AL	3,3
21	N	M	F2	SL	22,30,36
22	N	M	F2	AL	8,0,1,5,7,16,27
23	N	M	F3	SL	12,15
24	N	M	F3	AL	0,30,10,14,27,41,69
25	N	F	F0	SL	25
26	N	F	F0	AL	10,11,20,33
27	N	F	F1	SL	5,7,0,1,5,5,5,5,7,11,15
28	N	F	F1	AL	5,14,6,6,7,28
29	N	F	F2	SL	0,5,14,2,2,3,8,10,12
30	N	F	F2	AL	1
31	N	F	F3	SL	8
32	N	F	F3	AL	1,9,22,3,3,5,15,18,22,37
;
run;
proc print data=ozkids;
run;
* Poisson log-linear model;
proc genmod data=ozkids;
  class origin sex grade type;
  model days=origin sex grade type / dist=poisson 
		link=log type1 type3;
  ods select ModelInfo ModelFit ParameterEstimates Type1 Type3;
run;
* overdispersed Poisson log-linear model;
proc genmod data=ozkids;
  class origin sex grade type;
  model days=origin sex grade type / dist=poisson 
		link=log type1 type3 scale=deviance;
  ods select ModelInfo ModelFit ParameterEstimates Type1 Type3;
run;
* attempt textbook strategy of fitting a more complex model with interactions (up to order 2)
to get a better scale parameter estimation, and refit model with scale fixed;
proc genmod data=ozkids;
  class origin sex grade type;
  model days=origin|sex|grade|type@2/ dist=poisson 
		link=log type1 type3 scale=deviance;
run;
* Estimated deviance is phi=10.1712 with square root of 3.182. 
This value will be used in the scale option fitting main effects only;
proc genmod data=ozkids;
  class origin sex grade type;
  model days=origin sex grade type/ dist=poisson 
		link=log type1 type3 scale=3.182;
run;
* previous ANOVA model for comparison;
proc glm data=ozkids;
	class origin sex grade type;
	model days = origin sex grade type/ ss3 ss1;
	ods select OverallANOVA FitStatistics ModelANOVA;
run;
* FAP data set;
data fap;
  infile datalines;
  input male treat base_n age resp_n;
datalines;
0       1       7       17      6
0       0       77      20      67
1       1       7       16      4
0       0       5       18      5
1       1       23      22      16
0       0       35      13      31
0       1       11      23      6
1       0       12      34      20
1       0       7       50      7
1       0       318     19      347
1       1       160     17      142
0       1       8       23      1
1       0       20      22      16
1       0       11      30      20
1       0       24      27      26
1       1       34      23      27
0       0       54      22      45
1       1       16      13      10
1       0       30      34      30
0       1       10      23      6
0       1       20      22      5
1       1       12      42      8
;
run;
proc print data=fap;
run;
* gamma model;
proc genmod data=fap;
	model resp_n=male treat base_n age / dist=gamma 
		link=log type1 type3;	
	output out=gammares pred=presp_n stdreschi=presids
		stdresdev= dresids;
	ods select ModelInfo ClassLevels ModelFit ParameterEstimates Type1 Type3;	
run;
* overdispersed Poisson model;
proc genmod data=fap;
	model resp_n=male treat base_n age / dist=p 
		link=log type1 type3 scale=d;
	output out = poisres pred = presp_n stdreschi = presids
			stdresdev=dresids;	
	ods select ModelInfo ModelFit ParameterEstimates Type1 Type3;	
run;
* plot standardized Pearson and deviance residuals vs. predicted values for both models;
proc sgscatter data=gammares;
	compare y= (presids dresids) x=presp_n;
	where presp_n<100;
run;
proc sgscatter data=poisres;
	compare y= (presids dresids) x=presp_n;
	where presp_n<100;
run;
* getting plots of standardized Pearson and deviance residuals for both model
  and just displaying the model info and plots;
proc genmod data=fap plots=(stdreschi stdresdev);
	model resp_n=male treat base_n age / dist=gamma 
		link=log type1 type3;
	ods select ModelInfo DiagnosticPlot;	
run;
proc genmod data=fap plots=(stdreschi stdresdev);
	model resp_n=male treat base_n age / dist=poisson 
		link=log scale=d type1 type3;
	ods select ModelInfo DiagnosticPlot;
run;
/*
Previous was done in multiple parts to introduce different results/features in class,
we can combine code and get the plots, output data sets and additional results with 
one call to genmod for each model, as in the following: 

proc genmod data=fap plots=(stdreschi stdresdev);
	model resp_n=male treat base_n age / dist=gamma 
		link=log type1 type3;
	output out=gammares pred=presp_n stdreschi=presids	
		stdresdev=dresids;
	ods select ModelInfo ModelFit ParameterEstimates 
			Type1 Type3 DiagnosticPlot;	
run;
proc genmod data=fap plots=(stdreschi stdresdev);
	model resp_n=male treat base_n age / dist=poisson 
		link=log scale=d type1 type3;
	output out = poisres pred = presp_n stdreschi = presids
		stdresdev=dresids;
	ods select ModelInfo ModelFit ParameterEstimates 
		Type1 Type3 DiagnosticPlot;
run;

*/
