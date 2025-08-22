#!/bin/bash

# Function to get the number of files in current directory
function get_file_count {
  echo $(ls -1 | wc -l)
}

echo "Welcome to the guessing game!"
echo "How many files are in the current directory?"
file_count=$(get_file_count)

while true; do
  read -p "Enter your guess: " guess

  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a valid number."
  elif [[ $guess -lt $file_count ]]; then
    echo "Too low!"
  elif [[ $guess -gt $file_count ]]; then
    echo "Too high!"
  else
    echo "Congratulations! You guessed correctly."
    break
  fi
done
