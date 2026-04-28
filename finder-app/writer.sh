#!/bin/sh



if [ $# -ne 2 ]
then
    echo "Usage: $0 <writefile> <writestr>"
    exit 1
fi

writefile=$1
writestr=$2

#Make sure that the directory for the writefile exists
writefiledir=$(dirname "$writefile")
mkdir -p "$writefiledir"

# Exit with value q and error print statement if the file could not be created
if ! touch "$writefile" 2>/dev/null
then
    echo "Error: Could not create file $writefile"
    exit 1
fi

echo "$writestr" > "$writefile"
