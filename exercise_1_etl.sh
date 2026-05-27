#!/bin/bash
# FutureMart ETL Script
# Author: Coursera Learner (EN)

echo "Starting ETL Process..."

# Step 1: Extract specified columns from a CSV file and save to a new CSV file
# Extracting columns 1 (ProductID), 2 (Name), and 4 (Price) from source.csv
cut -d',' -f1,2,4 raw_data_1.csv > extracted_1.csv
cut -d',' -f1,2,4 raw_data_2.csv > extracted_2.csv

# Step 2: Remove duplicates from the first CSV file
sort -u extracted_1.csv > cleaned_1.csv

# Step 3: Remove duplicates from the second CSV file
sort -u extracted_2.csv > cleaned_2.csv

# Step 4: Combine the two CSV files into a single output file
cat cleaned_1.csv cleaned_2.csv | sort -u > futuremart_unified_catalog.csv

echo "ETL Process Completed Successfully!"
