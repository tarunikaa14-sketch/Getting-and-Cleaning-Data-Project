# Code Book

## Dataset Overview
This dataset summarizes human activity recognition data collected from the accelerometers and gyroscopes of a Samsung Galaxy S smartphone across 30 subjects performing 6 activities.

## Identifiers
* `subject`: Integer ID identifying each test participant (values 1 to 30).
* `activity`: Descriptive name of the activity performed (`WALKING`, `WALKING_UPSTAIRS`, `WALKING_DOWNSTAIRS`, `SITTING`, `STANDING`, `LAYING`).

## Measurements
All remaining columns represent the average (mean) of each extracted mean (`Mean()`) and standard deviation (`STD()`) measurement grouped by `subject` and `activity`:
* `TimeBodyAcc-Mean()-X/Y/Z` & `TimeBodyAcc-STD()-X/Y/Z`: Time-domain body acceleration signals.
* `TimeGravityAcc-Mean()-X/Y/Z` & `TimeGravityAcc-STD()-X/Y/Z`: Time-domain gravity acceleration signals.
* `TimeBodyAccJerk-Mean()-X/Y/Z` & `TimeBodyAccJerk-STD()-X/Y/Z`: Time-domain body linear acceleration jerk signals.
* `TimeBodyGyro-Mean()-X/Y/Z` & `TimeBodyGyro-STD()-X/Y/Z`: Time-domain body angular velocity signals.
* `TimeBodyGyroJerk-Mean()-X/Y/Z` & `TimeBodyGyroJerk-STD()-X/Y/Z`: Time-domain body angular velocity jerk signals.
* `TimeBodyAccMag`, `TimeGravityAccMag`, `TimeBodyAccJerkMag`, `TimeBodyGyroMag`, `TimeBodyGyroJerkMag` (`Mean()` and `STD()`): Euclidean magnitudes of the time-domain signals.
* `FrequencyBodyAcc`, `FrequencyBodyAccJerk`, `FrequencyBodyGyro`, `FrequencyBodyAccMag`, `FrequencyBodyAccJerkMag`, `FrequencyBodyGyroMag`, `FrequencyBodyGyroJerkMag` (`Mean()` and `STD()`): Fast Fourier Transform (FFT) frequency-domain signals.

## Data Transformations
The `run_analysis.R` script transforms the raw `UCI HAR Dataset` into `tidy_data.txt` through five steps:
1. Merges the training and test datasets (`X`, `y`, and `subject`) into one combined dataset.
2. Extracts only the measurements on the mean and standard deviation for each feature.
3. Replaces numeric activity codes with descriptive activity names from `activity_labels.txt`.
4. Labels columns with clear, descriptive variable names (expanding `t` to `Time`, `f` to `Frequency`, `mean()` to `Mean()`, and `std()` to `STD()`).
5. Groups the data by `subject` and `activity` and computes the average of each variable to create the final tidy dataset (`tidy_data.txt`).
6.
