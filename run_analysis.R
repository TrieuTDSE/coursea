```r
############################################################
# Getting and Cleaning Data Course Project
#
# File: run_analysis.R
#
# This script performs the following tasks:
# 1. Merges the training and the test sets.
# 2. Extracts only the mean() and std() measurements.
# 3. Uses descriptive activity names.
# 4. Labels the data set with descriptive variable names.
# 5. Creates a tidy data set with the average of each
#    variable for each activity and each subject.
############################################################

# Load required package
library(dplyr)

############################################################
# Read supporting files
############################################################

features <- read.table(
  "UCI HAR Dataset/features.txt",
  stringsAsFactors = FALSE
)

activity_labels <- read.table(
  "UCI HAR Dataset/activity_labels.txt",
  stringsAsFactors = FALSE
)

############################################################
# Read training data
############################################################

x_train <- read.table(
  "UCI HAR Dataset/train/X_train.txt"
)

y_train <- read.table(
  "UCI HAR Dataset/train/y_train.txt"
)

subject_train <- read.table(
  "UCI HAR Dataset/train/subject_train.txt"
)

############################################################
# Read test data
############################################################

x_test <- read.table(
  "UCI HAR Dataset/test/X_test.txt"
)

y_test <- read.table(
  "UCI HAR Dataset/test/y_test.txt"
)

subject_test <- read.table(
  "UCI HAR Dataset/test/subject_test.txt"
)

############################################################
# Assign feature names
############################################################

colnames(x_train) <- features$V2
colnames(x_test) <- features$V2

############################################################
# Merge training and test data
############################################################

x_data <- rbind(x_train, x_test)
y_data <- rbind(y_train, y_test)
subject_data <- rbind(subject_train, subject_test)

############################################################
# Combine into one data set
############################################################

merged_data <- cbind(subject_data, y_data, x_data)

colnames(merged_data)[1:2] <- c("subject", "activity")

############################################################
# Extract mean() and std() variables
############################################################

selected_columns <- grepl(
  "mean\\(\\)|std\\(\\)",
  names(merged_data)
)

tidy_data <- merged_data[
  ,
  c(TRUE, TRUE, selected_columns)
]

############################################################
# Replace activity IDs with descriptive names
############################################################

tidy_data$activity <- factor(
  tidy_data$activity,
  levels = activity_labels$V1,
  labels = activity_labels$V2
)

############################################################
# Rename variables with descriptive names
############################################################

names(tidy_data) <- names(tidy_data)

names(tidy_data) <- gsub("^t",
                         "Time",
                         names(tidy_data))

names(tidy_data) <- gsub("^f",
                         "Frequency",
                         names(tidy_data))

names(tidy_data) <- gsub("Acc",
                         "Accelerometer",
                         names(tidy_data))

names(tidy_data) <- gsub("Gyro",
                         "Gyroscope",
                         names(tidy_data))

names(tidy_data) <- gsub("Mag",
                         "Magnitude",
                         names(tidy_data))

names(tidy_data) <- gsub("BodyBody",
                         "Body",
                         names(tidy_data))

############################################################
# Create independent tidy data set
############################################################

final_data <- tidy_data %>%
  group_by(subject, activity) %>%
  summarise(
    across(
      everything(),
      mean
    ),
    .groups = "drop"
  )

############################################################
# Write tidy data to file
############################################################

write.table(
  final_data,
  file = "tidy_data.txt",
  row.names = FALSE
)

############################################################
# End of script
############################################################
```
