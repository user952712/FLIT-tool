#!/bin/bash

# Define the root directory
# For Mac
if [ $(command uname) == "Darwin" ]; then
	if ! [ -x "$(command -v greadlink)"  ]; then
		brew install coreutils
	fi
	BIN_PATH=$(greadlink -f "$0")
	ROOT_DIR=$(dirname $(dirname $(dirname $BIN_PATH)))
# For Linux
else
	BIN_PATH=$(readlink -f "$0")
	ROOT_DIR=$(dirname $(dirname $(dirname $BIN_PATH)))
fi

export ROOT_DIR=${ROOT_DIR}

# Output CSV file
OUTPUT_FILE="output.csv"
if [ -f "$OUTPUT_FILE" ]; then
    rm "$OUTPUT_FILE"
    echo "Existing $OUTPUT_FILE deleted."
fi

./clean.sh
./build.sh

# Create the header of the CSV file
echo "Run,StaticAnalysisTime,InstrTime,ProcessTime,DynamicExecutionTime,bug_depth,totalSched,AS_TRIGGER_TIMES,AS_NUM,MaxMemory,AS_Details" > $OUTPUT_FILE

# Loop 10 times
# for i in {1..10}; do
#     echo "Run #$i"

    # Run the scripts with time -v to measure memory usage
    # Create a temporary file for time output
    TIME_OUTPUT="time_output_1.txt"
    # /usr/bin/time -v $ROOT_DIR/tool/DBDS/run.py -y -d 8 ./i2c_pca_isa_3 2> $TIME_OUTPUT
    /usr/bin/time -v $ROOT_DIR/tool/DBDS/run_assertion.py -y -d 2 ./i2c_pca_isa_3 2> $TIME_OUTPUT

    # Find out directories
    for dir in out_i2c_pca_isa_3_1; do
        if [ -d "$dir" ]; then
            # Define the file path
            FILE="$dir/Errors/all_assertion.txt"

            # Check if the file exists
            if [ -f "$FILE" ]; then
                # Extract the required information from the file using sed
                PROCESS_TIME=$(sed -n '1s/ProcessTime: \(.*\)/\1/p' "$FILE")
                DYNAMIC_EXECUTION_TIME=$(sed -n '2s/DynamicExecutionTime: \(.*\)/\1/p' "$FILE")
                BUG_DEPTH=$(sed -n '3s/bug_depth: \(.*\)/\1/p' "$FILE")
                TOTAL_SCHED=$(sed -n '4s/totalSched: \(.*\)/\1/p' "$FILE")
                AS_TRIGGER_TIMES=$(sed -n '5s/AS trigger times: \(.*\)/\1/p' "$FILE")
                AS_NUM=$(sed -n '6s/Unique AS num: \(.*\)/\1/p' "$FILE")
                DETAILS=$(sed -n '7,$p' "$FILE" | tr '\n' ' ')

                # Remove leading and trailing spaces from DETAILS
                DETAILS=$(echo "$DETAILS" | xargs)

                # Extract maximum memory usage from time output (in KB)
                MAX_MEMORY=$(grep "Maximum resident set size" $TIME_OUTPUT | awk '{print $6}')
                
                # Read timing information from build.sh output files
                STATIC_ANALYSIS_TIME=""
                INSTR_TIME=""
                if [ -f "static_analysis_time.txt" ]; then
                    STATIC_ANALYSIS_TIME=$(cat static_analysis_time.txt)
                fi
                if [ -f "instr_time.txt" ]; then
                    INSTR_TIME=$(cat instr_time.txt)
                fi
                
                # Append the information to the CSV file with memory usage
                echo "1,$STATIC_ANALYSIS_TIME,$INSTR_TIME,$PROCESS_TIME,$DYNAMIC_EXECUTION_TIME,$BUG_DEPTH,$TOTAL_SCHED,$AS_TRIGGER_TIMES,$AS_NUM,$MAX_MEMORY,\"$DETAILS\"" >> $OUTPUT_FILE
                
                # Remove the temporary time output file
                rm $TIME_OUTPUT
            else
                echo "File $FILE does not exist"
            fi
        fi
    done
# done

./cleanDIR.sh

echo "Data collection complete. Results saved to $OUTPUT_FILE"