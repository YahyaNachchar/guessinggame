#!/usr/bin/env bash
# Guess the number of files in the current directory

# Count regular (non-hidden) files, not folders
function count_files {
    ls -p | grep -v / | wc -l | tr -d ' '
}

answer=$(count_files)

echo "How many files are in the current directory?"

while true
do
    read -r -p "Your guess: " guess || exit 1

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Please enter a number."
    elif [[ $guess -lt $answer ]]
    then
        echo "Too low, try again."
    elif [[ $guess -gt $answer ]]
    then
        echo "Too high, try again."
    else
        echo "Congratulations! You found it!"
        break
    fi
done
