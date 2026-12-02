#!/bin/bash

# Pass in the day number - it will find the cpp file, compile it, run it and pass in the input file. You can also pass in an optional second input to use a different input file
echo This script compiles the file based on provided language and passes in the input file. Provide alternative input file as optional second input

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

cd $SCRIPT_DIR
cd ..

configFile='aoc.cfg'
source $configFile

if [ ! -n "$1" ]; then
    echo "Invalid day number provided"
    exit 1
fi

dayNumber="$1"
dayString="Day$dayNumber"
echo Compiling $dayString 

folderName=$dayString

cd $source_directory_relative

if [ -n "$2" ]
then
inFileName="$2"
else
inFileName=""
fi

if [[ $curr_language -eq "go" ]]; then
    go build
    if [ ! $? -eq 0 ]; then
        echo Go build failed
        exit 1
    fi
    ./$go_mod_name $dayNumber $inFileName
elif [[ $curr_language -eq "cpp" ]]; then
    g++ --std=c++20 $cpp_main_file_name -o $cpp_out_file_name
    if [ ! $? -eq 0 ]; then
        echo Cpp build failed
        exit 1
    fi
    ./$cpp_out_file_name $dayNumber $inFileName
else
    echo "Language unsupported for compilation"
fi

echo Done