#!/usr/bin/env bash
# This script displays the contents of the school.pub key before sending to the administrator.# It also reminds the user to never share their private key.
# If school.pub is missing, the script exits with a non-zero status and prints the following message: "Error: school.pub not found."

pub_key="keys/school.pub" #set a variable pointing to where the pub key is stored.

if [[ ! -f "$pub_key" ]]; then # ! means not and -f means file. Look for a file named pub_key.
	echo "Error: school.pub not found. " >&2 # If pub_key not found, print givven error message and redirect other errors to stderr.
	exit 1 # Exit with status 1 if pub_key not found.
fi

printf '\n' # Print a new blank line
printf "=============================================================================================================================================================="
printf '\n'

cat "$pub_key" # Show the contents of pub_key if found.

printf '\n'
printf "=============================================================================================================================================================="
printf '\n'

echo "REMINDER: Send ONLY this public key. Never share your private key." # Print custom error message.
printf '\n'

printf "=============================================================================================================================================================="
printf '\n'

# Used man bash to find how I can evaluate conditions in bash. Founf the if command with the [[expression]] . 
# Also discovered echo is not as effective as printf bash command when printing to standard output especially the line character to neatly separate lines of thext.
# The >&2 command tells the shell to redirect all errors to stderr(standard error). 
# To test if the error handling works, temporarily renamed the school.pub key

