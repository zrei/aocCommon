#!/bin/bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

cd SCRIPT_DIR
cd ..

dayNum=$1
inFile=$2

configFile='aoc.cfg'
source $configFile

dayNum=$1
inFile=$2

cd $source_directory
go build
echo Done compiling

$source_directory/$go_mod_name $dayNum $source_directory/Day$dayNum/$inFile
echo Done