#!/bin/bash

# Pass in the day number - it will find the cpp file, compile it, run it and pass in the input file. You can also pass in an optional second input to use a different input file
echo This script gets the input file directly from the aoc website. Pass the session cookie.

dayNumber=$1
session=$2

url="https://adventofcode.com/2026/day/$dayNumber/input"

filePath="Day$1/Day$1.in"

touch $filePath
(curl -X GET $url -H "Cookie: session=$session") > $filePath

echo Done