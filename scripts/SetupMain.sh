#!/bin/bash

# sets up the main folder
SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

cd $SCRIPT_DIR
cd ..

configFile='aoc.cfg'
source $configFile

secrets_file=$secrets_file_name.cfg
if [ ! -e secrets_file ]; then
    cp $secrets_file_name.md $secrets_file
fi

cd $source_directory_relative

if [[ $curr_language -eq "go" ]]; then
    outFileName=$go_main_file_name
    if [ ! -e $outFileName ]; then
        cp aocCommon/$go_sub_folder_name/$go_main_template_name $go_main_file_name
    fi
    if [ ! -e go.mod ]; then
        go mod init $go_mod_name
    fi
elif [[ $curr_language -eq "cpp" ]]; then
    outFileName=$cpp_main_file_name
    if [ ! -e $outFileName ]; then
        cp aocCommon/$cpp_sub_folder_name/$cpp_main_template_name $cpp_main_file_name
    fi
else
    echo "$language is not currently supported for setup"
fi

echo Done