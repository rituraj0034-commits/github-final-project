#!/bin/bash

# Simple Interest Calculator
# This script calculates simple interest based on user input.
# Formula: SI = (P * R * T) / 100
# Where:
#   P = Principal amount
#   R = Rate of interest per annum (in %)
#   T = Time period (in years)

echo "============================================"
echo "       Simple Interest Calculator          "
echo "============================================"

# Prompt user for Principal amount
echo -n "Enter the Principal amount (P): "
read principal

# Prompt user for Rate of interest
echo -n "Enter the Rate of Interest per annum (R in %): "
read rate

# Prompt user for Time period
echo -n "Enter the Time Period in years (T): "
read time

# Validate inputs - check they are not empty
if [ -z "$principal" ] || [ -z "$rate" ] || [ -z "$time" ]; then
    echo "Error: All fields (Principal, Rate, Time) are required."
    exit 1
fi

# Validate inputs - check they are positive numbers
if (( $(echo "$principal <= 0" | bc -l) )) || (( $(echo "$rate <= 0" | bc -l) )) || (( $(echo "$time <= 0" | bc -l) )); then
    echo "Error: All values must be positive numbers."
    exit 1
fi

# Calculate Simple Interest: SI = (P * R * T) / 100
simple_interest=$(echo "scale=2; ($principal * $rate * $time) / 100" | bc)

# Calculate Total Amount: A = P + SI
total_amount=$(echo "scale=2; $principal + $simple_interest" | bc)

# Display the results
echo ""
echo "============================================"
echo "             Calculation Results           "
echo "============================================"
echo "Principal Amount     : $principal"
echo "Rate of Interest     : $rate %"
echo "Time Period          : $time years"
echo "--------------------------------------------"
echo "Simple Interest (SI) : $simple_interest"
echo "Total Amount (A=P+SI): $total_amount"
echo "============================================"
