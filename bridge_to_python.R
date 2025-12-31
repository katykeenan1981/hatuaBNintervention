library(dplyr)
library(purrr)
library(stringr)

##--------------------- no_site_no_hospital_level phenotypical--------------------------
##--------------------- male --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/no_site_no_hospital_level/male/iss16/male_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/pheno_analysis/no_site_no_hospital_level/male/iss16/male_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/no_site_no_hospital_level/male/iss16/male_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}

##--------------------- female --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/no_site_no_hospital_level/female/iss17/female_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/pheno_analysis/no_site_no_hospital_level/female/iss17/female_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/no_site_no_hospital_level/female/iss17/female_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}

##--------------------- overall --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/no_site_no_hospital_level/overall/iss17/overall_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/pheno_analysis/no_site_no_hospital_level/overall/iss17/overall_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/no_site_no_hospital_level/overall/iss17/overall_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}





##---------------------without_site phenotypical--------------------------
##--------------------- male --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/without_site/male/iss16/male_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/pheno_analysis/without_site/male/iss16/male_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/without_site/male/iss16/male_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}

##--------------------- female --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/without_site/female/iss17/female_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/pheno_analysis/without_site/female/iss17/female_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/without_site/female/iss17/female_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}

##--------------------- overall --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/without_site/overall/iss16/overall_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/pheno_analysis/without_site/overall/iss16/overall_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/without_site/overall/iss16/overall_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}





##---------------------with_site phenotypical--------------------------
##--------------------- male --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/with_site/male/iss22/male_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/pheno_analysis/with_site/male/iss22/male_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/with_site/male/iss22/male_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}

## Missing files with suffixes:
## [1] 271 814 -- fixed

##--------------------- female --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/with_site/female/iss24/female_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/pheno_analysis/with_site/female/iss24/female_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/with_site/female/iss24/female_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}

##Missing files with suffixes:
##  [1] 135 552 809 929 -- fixed

##--------------------- overall --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/with_site/overall/iss24/overall_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/pheno_analysis/with_site/overall/iss24/overall_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/with_site/overall/iss24/overall_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}

##Missing files with suffixes:
##  [1] 420




##--------------------- no_site_no_hospital_level genomic --------------------------
##--------------------- male --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/no_site_no_hospital_level/male/iss16/male_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/genomic_analysis/no_site_no_hospital_level/male/iss16/male_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/no_site_no_hospital_level/male/iss16/male_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}

##--------------------- female --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/no_site_no_hospital_level/female/iss17/female_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/genomic_analysis/no_site_no_hospital_level/female/iss17/female_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/no_site_no_hospital_level/female/iss17/female_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}

##--------------------- overall --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/no_site_no_hospital_level/overall/iss17/overall_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/genomic_analysis/no_site_no_hospital_level/overall/iss17/overall_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/no_site_no_hospital_level/overall/iss17/overall_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}



##--------------------- no_site genomic --------------------------
##--------------------- male --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/without_site/male/iss16/male_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/genomic_analysis/without_site/male/iss16/male_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/without_site/male/iss16/male_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}

##--------------------- female --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/without_site/female/iss17/female_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/genomic_analysis/without_site/female/iss17/female_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/without_site/female/iss17/female_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}

##--------------------- overall --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/without_site/overall/iss17/overall_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/genomic_analysis/without_site/overall/iss17/overall_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/without_site/overall/iss17/overall_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}



##--------------------- with_site genomic --------------------------
##--------------------- male --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/with_site/male/iss21/male_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/genomic_analysis/with_site/male/iss21/male_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/with_site/male/iss21/male_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}

##--------------------- female --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/with_site/female/iss23/female_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/genomic_analysis/with_site/female/iss23/female_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/with_site/female/iss23/female_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}

##--------------------- overall --------------------------
rm(list=ls())

files_dir <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/with_site/overall/iss23/overall_structures"
file_paths <- list.files(path = files_dir, pattern = "structure_\\d+\\.RData$", full.names = TRUE)

for (file_path in file_paths) {
  # Extract the index from the filename
  index <- gsub(".*structure_([0-9]+)\\.RData$", "\\1", basename(file_path))
  
  # Load the RData file
  load(file_path)
  
  # Convert it to a data frame
  structure_df <- learned_structure %>% pluck("arcs") %>% as.data.frame()
  
  # Generate the output CSV filename with the corresponding index
  csv_filename <- paste0("~/myphd/HATUA_Chapter/review_202507/genomic_analysis/with_site/overall/iss23/overall_arcs_csv/arcs_", index, ".csv")
  
  # Write the data frame to CSV
  write.csv(structure_df, file = csv_filename, row.names = FALSE)
}

### check
dir_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/with_site/overall/iss23/overall_arcs_csv"

# List all files in the directory
file_list <- list.files(dir_path)

# Extract the numerical suffixes from the filenames
# Assuming filenames are in the format "file_suffix.extension"
suffixes <- str_extract(file_list, "\\d+")

# Convert suffixes to numeric values
suffixes <- as.numeric(suffixes)

# Create a sequence from 1 to 1000
expected_suffixes <- 1:1000

# Identify missing suffixes
missing_suffixes <- setdiff(expected_suffixes, suffixes)

# Print missing suffixes
if (length(missing_suffixes) == 0) {
  cat("No files are missing.\n")
} else {
  cat("Missing files with suffixes:\n")
  print(missing_suffixes)
}

