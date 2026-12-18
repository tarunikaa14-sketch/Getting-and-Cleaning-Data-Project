# Coursera Assignment
# Getting and Cleaning Data
# run_analysis.R

# 1. Load required library
if (!require("dplyr")) {
  install.packages("dplyr")
}
library(dplyr)

# 2. Download the dataset
fileURL <- "https://archive.ics.uci.edu/static/public/240/human+activity+recognition+using+smartphones.zip"

filename <- "Dataset.zip"

if (!file.exists(filename)) {
  download.file(
    fileURL,
    destfile = filename,
    mode = "wb"
  )
}

# 3. Unzip the dataset
if (!dir.exists("UCI HAR Dataset")) {
  unzip(filename)
}

# 4. Read the data files
features <- read.table(
  "UCI HAR Dataset/features.txt",
  stringsAsFactors = FALSE
)

activityLabels <- read.table(
  "UCI HAR Dataset/activity_labels.txt",
  stringsAsFactors = FALSE
)

# Training data
X_train <- read.table(
  "UCI HAR Dataset/train/X_train.txt"
)

Y_train <- read.table(
  "UCI HAR Dataset/train/y_train.txt"
)

subject_train <- read.table(
  "UCI HAR Dataset/train/subject_train.txt"
)

# Testing data
X_test <- read.table(
  "UCI HAR Dataset/test/X_test.txt"
)

Y_test <- read.table(
  "UCI HAR Dataset/test/y_test.txt"
)

subject_test <- read.table(
  "UCI HAR Dataset/test/subject_test.txt"
)

# 5. Merge training and testing datasets
X_data <- rbind(X_train, X_test)
Y_data <- rbind(Y_train, Y_test)
subject_data <- rbind(subject_train, subject_test)

# 6. Assign column names
colnames(X_data) <- features$V2
colnames(Y_data) <- "activity"
colnames(subject_data) <- "subject"

# 7. Extract mean and standard deviation measurements
selected_features <- grep(
  "mean\\(\\)|std\\(\\)",
  features$V2
)

X_data <- X_data[, selected_features]

# 8. Combine subject, activity and measurements
TidyData <- cbind(
  subject_data,
  Y_data,
  X_data
)

# 9. Replace activity numbers with activity names
TidyData$activity <- activityLabels$V2[
  match(TidyData$activity, activityLabels$V1)
]

# 10. Give descriptive variable names
names(TidyData) <- gsub(
  "^tBody",
  "TimeBody",
  names(TidyData)
)

names(TidyData) <- gsub(
  "^fBody",
  "FrequencyBody",
  names(TidyData)
)

names(TidyData) <- gsub(
  "meanFreq",
  "MeanFrequency",
  names(TidyData),
  ignore.case = TRUE
)

names(TidyData) <- gsub(
  "mean",
  "Mean",
  names(TidyData),
  ignore.case = TRUE
)

names(TidyData) <- gsub(
  "std",
  "STD",
  names(TidyData),
  ignore.case = TRUE
)

names(TidyData) <- gsub(
  "angle",
  "Angle",
  names(TidyData),
  ignore.case = TRUE
)

names(TidyData) <- gsub(
  "gravity",
  "Gravity",
  names(TidyData),
  ignore.case = TRUE
)

names(TidyData) <- gsub(
  "\\.",
  "_",
  names(TidyData)
)

# 11. Create independent tidy dataset
# Calculate average of each variable
# for each subject and activity

FinalData <- TidyData %>%
  group_by(subject, activity) %>%
  summarise(
    across(where(is.numeric), mean),
    .groups = "drop"
  )

# 12. Save the final tidy dataset
write.table(
  FinalData,
  file = "tidy_data.txt",
  row.names = FALSE
)

# 13. Display the final result
print(FinalData)

# 14. Check output dimensions
dim(FinalData)

# Assignment completed