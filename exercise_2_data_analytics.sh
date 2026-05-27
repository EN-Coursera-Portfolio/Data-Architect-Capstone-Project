#!/bin/bash
# FutureMart Data Analytics Script
# Author: Coursera Learner (EN)

echo "Running Data Analytics..."

# Step 1: Remove the header and extract the columns
tail -n +2 futuremart_unified_catalog.csv | cut -d',' -f1,2,3 > catalog_no_header.csv

# Step 2: Filter apparel products (case-insensitive search for 'apparel')
grep -i "apparel" catalog_no_header.csv > apparel_products.csv

# Step 3: Sort the filtered product data by product name (second field)
sort -t',' -k2 apparel_products.csv > sorted_apparel.csv

# Step 4: Count the number of apparel product codes
count=$(wc -l < sorted_apparel.csv)
echo "Total Apparel Product Codes: $count"
