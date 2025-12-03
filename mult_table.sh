#!/bin/sh

# Check if exactly 2 parameters are given
if [ $# -ne 2 ]; then
    echo "Error: Please provide exactly 2 parameters: <rows> <columns>"
    exit 1
fi

rows=$1
cols=$2

# Validate positive integers
case $rows in
    ''|*[!0-9]*)
        echo "Error: Rows must be a positive integer."
        exit 1;;
esac

case $cols in
    ''|*[!0-9]*)
        echo "Error: Columns must be a positive integer."
        exit 1;;
esac

if [ $rows -le 0 ] || [ $cols -le 0 ]; then
    echo "Error: Both numbers must be > 0."
    exit 1
fi

# Print multiplication table
for i in $(seq 1 $rows)
do
    for j in $(seq 1 $cols)
    do
        # Print product with spacing
        printf "%4d" `expr $i \* $j`
    done
    printf "\n"
done

exit 0

