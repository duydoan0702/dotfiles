---
tags:
  - AI
  - ML
---
## **What is Dataset?**
- ==Dataset== is simple a collection of systematically organized information. Think of it as a ledger or a giant Excel file containning every detail about a cartain object.
## **What can Dataset help us do?**
- ==Provide evidence: ==Show the computer " What the world looks like".
- ==Buld experience:== Help the model draw rules form past data to make decision for the future.
- ==Measuring accuracy:== Used to check whether the learning model "knows the lesson" or not.
### Application of Dataset in [[Isolation Forest]]

- No need for labels (Unlabeled Data): You do not need a dataset like "This transaction is fraudulent", "That transaction is safe". You just need to load a dataset of all transactions. iForest will consider that dataset as a "space" for it to make cuts.  
- Create "Distribution Map": Dataset helps iForest understand which areas are "crowded" (normally concentrated data). Points located in "sparse" areas of the dataset will be isolated early.  
- Determine the threshold (Contamination): Based on the total number of samples in the dataset, you will set the contamination parameter (for example, if the dataset has 10,000 lines and you suspect there are 100 errors, you rely on the dataset to calculate the rate of 0.01).  
- Evaluate multidimensional structure: Dataset provides columns (features) for iForest to randomly select spatial dimensions to split the data.