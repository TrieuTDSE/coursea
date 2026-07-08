\# Code Book



\## Data Source



Human Activity Recognition Using Smartphones Dataset



The original data were collected from experiments carried out with 30 volunteers performing six different activities while wearing a Samsung Galaxy S smartphone.



\## Variables



\### subject



Integer identifier for each volunteer (1–30).



\### activity



Activity performed by the subject.



Possible values:



\* WALKING

\* WALKING\_UPSTAIRS

\* WALKING\_DOWNSTAIRS

\* SITTING

\* STANDING

\* LAYING



\### Measurement Variables



Only variables containing `mean()` or `std()` from the original dataset were retained.



Examples include:



\* TimeBodyAccelerometer-mean()-X

\* TimeBodyAccelerometer-std()-X

\* TimeGravityAccelerometer-mean()-Y

\* FrequencyBodyGyroscope-std()-Z



\## Data Transformations



The following steps were performed:



1\. Read the training and testing datasets.

2\. Merged the datasets.

3\. Assigned descriptive variable names.

4\. Extracted only mean() and std() measurements.

5\. Replaced activity IDs with descriptive activity names.

6\. Expanded abbreviations:



\* t → Time

\* f → Frequency

\* Acc → Accelerometer

\* Gyro → Gyroscope

\* Mag → Magnitude

\* BodyBody → Body



7\. Grouped the data by subject and activity.

8\. Calculated the average of every measurement variable.

9\. Exported the tidy data as `tidy\_data.txt`.



