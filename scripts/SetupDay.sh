#!/bin/bash

# sets up the main folder
SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

cd $SCRIPT_DIR
cd ..

configFile='aoc.cfg'
source $configFile

secretFile=$secrets_file_name.cfg
source $secretFile

cd $source_directory_relative

if [ ! -n "$1" ]; then
    echo "Invalid day number provided"
    exit 1
fi

dayNumber=$1
dayString="Day$dayNumber"
echo Setting up $dayString

folderName=$dayString
if [ ! -e $folderName ]; then
    mkdir $folderName
fi

if [[ $curr_language -eq "go" ]]; then
    outFileName=$folderName/$dayString.go
    if [ ! -e $outFileName ]; then
        cp aocCommon/$go_sub_folder_name/$go_day_template_name $folderName/$dayString.go
        sed -i "" "s/dayN/day$dayNumber/g" $folderName/$dayString.go
        sed -i "" "s/DayN/Day$dayNumber/g" $folderName/$dayString.go
    fi
elif [[ $curr_language -eq "cpp" ]]; then
    outFileName=$folderName/$dayString.cpp
    if [ ! -e $outFileName ]; then
        cp aocCommon/$cpp_sub_folder_name/$cpp_day_template_name $folderName/$dayString.cpp
    fi
else
    echo "$language is not supported for day setup"
fi

inFileName=$folderName/$dayString.in
if [ ! -e $inFileName ]; then
    touch $inFileName
fi

sessionId=$sessionId
dayInputUrl=https://adventofcode.com/2026/day/$dayNumber/input

readmeFileName=$folderName/README.md
if [ ! -e $readmeFileName ]; then
    touch $readmeFileName
fi

(curl -X GET $dayInputUrl -H "Cookie: session=$sessionId") > $inFileName
truncate -s -1 $inFileName

echo Done