\# Getting and Cleaning Data Course Project



\## Overview



This project is part of the Coursera \*\*Getting and Cleaning Data\*\* course. The goal is to prepare a tidy data set from the Human Activity Recognition Using Smartphones (UCI HAR) Dataset.



\## Files



\### run\_analysis.R



This R script performs the following tasks:



1\. Reads the training and test datasets.

2\. Merges the datasets into one combined data set.

3\. Extracts only the measurements on the mean and standard deviation.

4\. Replaces activity IDs with descriptive activity names.

5\. Labels the variables with descriptive names.

6\. Creates a second independent tidy data set containing the average of each variable for each activity and each subject.

7\. Writes the final tidy data set to `tidy\_data.txt`.



\### tidy\_data.txt



The final tidy data set containing the average of each selected variable for each subject and activity.



\### CodeBook.md



Describes the variables, data transformations, and cleaning process used to create the tidy data set.



\## Requirements



The project uses base R and the `dplyr` package.



\## Running the Script



1\. Download and extract the UCI HAR Dataset.

2\. Place the extracted folder `UCI HAR Dataset` in the project directory.

3\. Open R or RStudio.

4\. Run:



```r

source("run\_analysis.R")

```



The script will generate `tidy\_data.txt`.



