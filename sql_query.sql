
/* clean data. avoiding duplicates
	1357 records

SELECT 		*
FROM 		(
	SELECT 		*
	FROM 		auto_table
	WHERE 		NOT 	(NAIC = 34460 AND Filing_Year = 2014 AND Ranking = 26)
) A
WHERE NAIC = 34460
	AND Filing_Year IN (2014, 2016)
    
*/

/*
Query 1 – Industry-Wide Yearly Trends (2009–2016):

SELECT 		Filing_Year
			,COUNT(DISTINCT NAIC)								AS TotalActiveInsurers
            ,SUM(Premiums_Written)								AS TotalPremiumWritten
            ,SUM(Total_Complaints)								AS TotalComplaints
            ,SUM(Upheld_Complaints)								AS TotalUpheldComplaints
            ,SUM(Upheld_Complaints) / SUM(Premiums_Written)	AS IndustryWide_Complaint_Ratio
FROM 		auto_table
WHERE 		NOT 	(NAIC = 34460 AND Filing_Year = 2014 AND Ranking = 26)
GROUP BY 	Filing_Year
ORDER BY 	Filing_Year;

*/

/*
Query 2 – Top 10 Insurers by Cumulative Premiums Written:

SELECT 		NAIC
			,MAX(Company_Name)						AS Company_Name
			,COUNT(Filing_Year)						AS Years_Reported
            ,ROUND(SUM(Premiums_Written))			AS Total_Premiums_M
            ,SUM(Total_Complaints)					AS Total_Complaints
            ,SUM(Upheld_Complaints)					AS Total_Upheld
            ,ROUND(SUM(Upheld_Complaints)/SUM(Premiums_Written), 4)	AS Weighted_Ratio            
FROM 		auto_table
WHERE 		NOT 	(NAIC = 34460 AND Filing_Year = 2014 AND Ranking = 26)
GROUP BY 	NAIC
ORDER BY 	Total_Premiums_M DESC
LIMIT 10
*/






/*
Query 3 – Target Company Deep-Dive (Complaint Diagnostic & Premium Progress):
SELECT 		Filing_Year
			,Company_Name
            ,Upheld_Complaints
            ,Question_of_Fact_Complaints
            ,Not_Upheld_Complaints
            ,Total_Complaints
            ,ROUND((Upheld_Complaints / Total_Complaints) * 100, 1)		AS Upheld_Pct
            ,Premiums_Written
            ,Ratio
            ,Ranking
FROM 		auto_table
WHERE 		NOT 	(NAIC = 34460 AND Filing_Year = 2014 AND Ranking = 26)
	AND 	NAIC	= '35882'
ORDER BY 	Filing_Year ASC;
*/

/*
Query 4 – Most Improved Insurer (2009 vs. 2015 Comparison):

SELECT 		NAIC
			,MAX(Company_Name)			AS Company_Name
            ,MAX(
				CASE 
					WHEN Filing_Year =  2009 THEN Ratio
				END
			)							AS Ratio_2009
            ,MAX(
				CASE 
					WHEN Filing_Year =  2016 THEN Ratio
				END
			)							AS Ratio_2016
            ,ROUND(
				MAX(
					CASE 
						WHEN Filing_Year =  2009 THEN Ratio
					END
				) 
				- MAX(
						CASE 
							WHEN Filing_Year =  2016 THEN Ratio
						END
				), 4
			)							AS Ratio_Improvement
            
           ,MAX(
				CASE 
					WHEN Filing_Year =  2009 THEN Ranking
				END
			) 							AS Ranking_2009
            ,MAX(
				CASE 
					WHEN Filing_Year =  2016 THEN Ranking
				END
			) 							AS Ranking_2016
            
            ,(
				MAX(
					CASE 
						WHEN Filing_Year =  2009 THEN Ranking
					END
				) 						
				- MAX(
					CASE 
						WHEN Filing_Year =  2016 THEN Ranking
					END
				)
			)							AS Rank_Jump
FROM 		auto_table
WHERE 		NOT 	(NAIC = 34460 AND Filing_Year = 2014 AND Ranking = 26)
	AND 	Filing_Year IN (2009, 2016)
GROUP BY 	NAIC
HAVING		(
				MAX(
					CASE 
						WHEN Filing_Year = 2016 THEN Premiums_Written
					END
				) >= 50
             AND Ratio_2009 IS NOT NULL
             AND Ratio_2016 IS NOT NULL
			)
            
ORDER BY 	Ratio_Improvement DESC;
*/
            
/*
Query 5: Company Benchmark Comparison


SELECT 		NAIC
			,MAX(Company_Name)					AS Company_Name
            ,ROUND(SUM(Premiums_Written), 2)	AS Total_Premiums_M
            ,SUM(Upheld_Complaints)				AS Total_Upheld
            ,SUM(Question_of_Fact_Complaints)	AS Total_Question_of_Fact
            ,SUM(Not_Upheld_Complaints)			AS Total_Not_Upheld
            ,SUM(Total_Complaints)				AS Total_Complaints
            ,ROUND(SUM(Upheld_Complaints) / SUM(Premiums_Written), 4) AS Weighted_Ratio
            ,ROUND(AVG(Ranking), 1)				AS Avg_Ranking
FROM 		auto_table
WHERE 		NOT 	(NAIC = 34460 AND Filing_Year = 2014 AND Ranking = 26)
	AND 	NAIC	IN (35882, 25178, 19232, 22055, 23035)
GROUP BY 	NAIC
ORDER BY 	Total_Premiums_M DESC

*/
