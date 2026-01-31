#!/usr/bin/env bash

count_files() {
    find . -maxdepth 1 -type f | wc -l
}

file_count=$(count_files)

echo "How many files are in the current directory?"

while true; do
    read guess

    if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a number."
        continue
    fi

    if [ "$guess" -lt "$file_count" ]; then
        echo "Too low. Try again:"
    elif [ "$guess" -gt "$file_count" ]; then
        echo "Too high. Try again:"
    else
        echo "Congratulations! You guessed correctly."
        break
    fi
done
