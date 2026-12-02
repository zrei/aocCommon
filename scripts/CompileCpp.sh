#!/bin/bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

cd SCRIPT_DIR
cd ..

dayNum=$1
inFile=$2

configFile='aoc.cfg'
source $configFile

g++ --std=c++20 $source_directory/$cpp_main_file_name -o $source_directory/$cpp_out_file_name
echo Done compiling

$source_directory/$cpp_out_file_name $dayNum $source_directory/Day$dayNum/$inFile
echo Done