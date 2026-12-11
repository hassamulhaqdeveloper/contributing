#!/usr/bin/env bash

# Simple Interest Calculator
# Formula: Simple Interest = (Principal * Rate * Time) / 100

read -r -p "Enter the principal amount: " principal
read -r -p "Enter the rate of interest per year (%): " rate
read -r -p "Enter the time period (in years): " time

if ! [[ "$principal" =~ ^[0-9]+([.][0-9]+)?$ ]] || ! [[ "$rate" =~ ^[0-9]+([.][0-9]+)?$ ]] || ! [[ "$time" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
  echo "Error: Please enter valid positive numbers for principal, rate of interest, and time period."
  exit 1
fi

simple_interest=$(awk "BEGIN { printf \"%.2f\", ($principal * $rate * $time) / 100 }")
total_amount=$(awk "BEGIN { printf \"%.2f\", $principal + $simple_interest }")

echo "----------------------------------------"
echo "Principal Amount : $principal"
echo "Rate of Interest : $rate%"
echo "Time Period      : $time year(s)"
echo "Simple Interest  : $simple_interest"
echo "Total Amount     : $total_amount"
echo "----------------------------------------"
