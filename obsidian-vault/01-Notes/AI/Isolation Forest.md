---
tags:
  - AI
  - ML
---
## **What is Isolation Forest?**
- ==Isolation Forest (iForest)== is a machine learing algorithm that belogs to the ==Unsupervised Learning== group.
- Unlike most other algorithm that try to define what is " normal ". iForest  does the oppsite: It focuses on isolating anomalies. It is based on two characteristics or error data: Few (in quantity) and Distinct ( in value).
## **How does it work?**
- Its core mechanism is to build Isolation Trees based on random data splitting:  
  
	- Step 1 - Random splitting: Choose any column (feature) and any cutting value within the range of that column.  
	- Step 2 - Repeat: Continue dividing the data until every data point is isolated.  
	- Step 3 - Measure length:  
		- Unusual point: Because it is located far from the "crowd", it only takes a few cuts to separate it. The path from the tree to this point is very short.  
		- Normal point: They are clustered together in one place, so it takes a lot of cuts to separate them. The road is very long.  
	 - Step 4 - Calculate score: The algorithm averages the path length through hundreds of trees. The shorter the path, the higher the anomaly score.