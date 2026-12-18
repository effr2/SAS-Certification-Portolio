/* Eric Fernandez Project-Phase B */
/* 60-review sample of winemag-data_first150k.csv, one review per ~1,900 rows */
Data WineReviews;
	infile datalines dsd dlm='|';
	length country $ 20 variety $ 40;
	input country points price variety;
datalines;
US|96|235.0|Cabernet Sauvignon
US|87|50.0|Malbec
France|89|32.0|Pinot Noir
US|88|40.0|Red Blend
Italy|92|18.0|Red Blend
US|86|55.0|Pinot Noir
France|87|17.0|Malbec
US|91|25.0|Pinot Noir
US|85|20.0|Rosé
Germany|89|.|Pinot Blanc
US|85|28.0|Pinot Noir
France|95|.|Bordeaux-style Red Blend
Romania|88|30.0|Cabernet Sauvignon
Italy|90|45.0|Red Blend
Italy|93|45.0|Nebbiolo
Italy|89|40.0|Red Blend
Australia|92|25.0|Shiraz
Italy|87|45.0|Red Blend
Spain|96|100.0|Tempranillo Blend
Chile|90|60.0|Cabernet Sauvignon
US|86|40.0|Petit Verdot
Argentina|89|30.0|Malbec
Italy|94|70.0|Red Blend
France|93|140.0|Malbec
US|90|35.0|Syrah
US|93|45.0|Red Blend
Chile|90|29.0|Merlot
Chile|86|15.0|Merlot-Cabernet
US|91|56.0|Syrah
Portugal|91|125.0|Port
US|88|35.0|Cabernet Sauvignon
Spain|86|56.0|Tempranillo Blend
Australia|86|12.0|Chardonnay
US|87|18.0|Marsanne
US|91|50.0|Syrah
US|90|32.0|Zinfandel
Chile|85|9.0|Merlot-Cabernet Sauvignon
US|88|50.0|Red Blend
Israel|91|75.0|Bordeaux-style Red Blend
US|86|20.0|Pinot Gris
France|93|.|Bordeaux-style Red Blend
US|90|30.0|Merlot
Italy|92|30.0|Red Blend
US|85|25.0|Merlot
Italy|87|15.0|Negroamaro
Argentina|90|20.0|Malbec
US|91|65.0|Cabernet Sauvignon
Italy|84|12.0|Corvina, Rondinella, Molinara
US|86|35.0|Pinot Noir
Italy|87|16.0|Corvina, Rondinella, Molinara
US|92|38.0|Red Blend
US|90|22.0|Cabernet Sauvignon
US|93|140.0|Red Blend
Spain|90|35.0|Tempranillo
Italy|87|.|Barbera
Italy|95|240.0|Nebbiolo
US|83|10.0|Petite Sirah
France|91|.|Bordeaux-style White Blend
Italy|87|12.0|Pinot Grigio
Spain|81|10.0|White Blend
;
Run;

/* Section 2 */

/* 2(a) */
/* Single Categorical Variable: Country of Origin */
Proc gchart data=WineReviews;  /* general bar charting proc */                                                   
        pie country/type=percent; /* pie chart */ 
       title 'Countries Percentage' ;                  
Run;                                                                          

/* 2(b) */
/* Single Quantitative Variable: Rating Points */
Proc sgplot data=WineReviews;
	histogram points;
	title 'Ratings';   
Run;
title ;

/* 2(d) */
/* Created a new dataset with other countries that are not France, US, 
   Spain or Italy merged into one group of countries called Other */
Data WineReviewsB;
	Set WineReviews;
	/* If countries are not Spain, US, Italy or France then change to Other*/
	if Country not in ('Spain' 'US' 'Italy' 'France') then country = 'Other';
Run;

/* Relationship between Quantitative and Categorial Response:
   Quantitative: Rating Points Categorical: Country of Origin*/
Proc sgplot data=WineReviewsB;
	vbox points / /* This is the quantitative variable for the y-axis */
	category = country; /* This is the categorical variable */
	title 'Relationship between Rating and Country of Origin'; 
Run;
title ;

/* 2(e) */
/* Relationship between Quantitative Variables:
   Quantitative Variables: x=Points y= Price*/
Proc sgplot data=WineReviews;
	scatter x=Points  y=Price; /* Quantitative Variables */
	title 'Relationship between Ratings and Prices'; 
Run;
title ;
/* Section 3 */

/* 3(a) */
/* Single Categorical Variable: Variety of Wine */
/* Counting varieties using proc freq */
Proc freq data=WineReviewsB;
	tables country; /* count the number of each type of variety */
	title 'Frequency of Country'; 
Run;
title ;

/* 3(b) */
/* Single Quantitative Variable: Price of Wines */
Proc means data=WineReviews;
	var Price;
	title 'Descriptive analysis of Prices of Wine'; 
Run; 
title ; 

/* 3(d) */
/* Relationship between Price and Variety  */
Proc means data=WineReviews;
    var price;
	class Variety;
	title 'Descriptive analysis of Prices of Wine per Variety'; 
Run;
title ;

/* 3(e) */
/* Relationship between points and price */
Proc corr data=WineReviews;
	var points price;
	title 'Relationship between Rating and Price';
Run;
title ;