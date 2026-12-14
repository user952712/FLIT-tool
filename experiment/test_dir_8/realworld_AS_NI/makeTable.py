#!/usr/bin/env python3

import os
import csv
import argparse
from statistics import mean, mode

# Parse command-line arguments
parser = argparse.ArgumentParser(description='Process some input files.')
parser.add_argument('-w', type=str, required=True, help="Specify the output type: 'DD' or 'RAN' or 'NP'")
args = parser.parse_args()

read_output_file = 'output.csv'
# Set the read and write output file path based on the -w parameter
if args.w == 'DD':
    read_output_file = 'output.csv'
    summary_output_file = 'summary_output.csv'
elif args.w == 'RAN':
    read_output_file = 'output_RAN.csv'
    summary_output_file = 'summary_RAN_output.csv'
elif args.w == 'NP':
    read_output_file = 'output_NP.csv'
    summary_output_file = 'summary_NP_output.csv'
else:
    raise ValueError("Invalid value for -w parameter. Use 'DD' or 'random' or 'NP'.")

# Get the root directory from the environment variable
root_dir = os.path.join(os.environ.get('ROOT_DIR', '/workdir/DD4AV'), 'realworld_AS_NI')

# Define column names
fieldnames = ["Program", "StaticAnalysisTime","InstrTime","ProcessTime","DynamicExecutionTime", "bug_depth", "totalSched", "AS_Trigger_Times", "AS_num", "MaxMemory", "AS_Details"]

# List used to store summary results
summary_data = []

for folder_name in sorted(os.listdir(root_dir)):
    # Skip wdt_pci_1 folder
    if folder_name == "wdt_pci_1" :
        continue
    
    folder_path = os.path.join(root_dir, folder_name)

    if os.path.isdir(folder_path):
        output_csv_path = os.path.join(folder_path, read_output_file)

        if os.path.exists(output_csv_path):
            columns = {
                "StaticAnalysisTime": [],
                "InstrTime": [],
                "ProcessTime": [],
                "DynamicExecutionTime": [],
                "bug_depth": [],
                "totalSched": [],
                "AS_Trigger_Times": [],
                "AS_num": [],
                "MaxMemory": [],
                "AS_Details": []
            }

            # Read each output.csv file (auto-detect header)
            with open(output_csv_path, 'r') as csvfile:
                reader = csv.reader(csvfile)
                first_row = next(reader, None)
                if first_row is None:
                    continue
                
                # Check if first row is header by trying to convert second column to float
                has_header = False
                try:
                    float(first_row[1])  # Try to convert DynamicExecutionTime to float
                except (ValueError, IndexError):
                    has_header = True
                
                # If no header, process the first row as data
                if not has_header and len(first_row) >= 10:
                    columns["StaticAnalysisTime"].append(float(first_row[1]))
                    columns["InstrTime"].append(float(first_row[2]))
                    columns["ProcessTime"].append(float(first_row[3]))
                    columns["DynamicExecutionTime"].append(float(first_row[4]))
                    columns["bug_depth"].append(int(first_row[5]))
                    columns["totalSched"].append(int(first_row[6]))
                    columns["AS_Trigger_Times"].append(int(first_row[7]))
                    columns["AS_num"].append(int(first_row[8]))
                    columns["MaxMemory"].append(int(first_row[9]))
                    columns["AS_Details"].append(first_row[10] if len(first_row) > 10 else "")
                
                # Process remaining rows
                for row in reader:
                    if len(row) >= 10:  # Ensure the row has enough columns
                        columns["StaticAnalysisTime"].append(float(row[1])) 
                        columns["InstrTime"].append(float(row[2])) 
                        columns["ProcessTime"].append(float(row[3])) 
                        columns["DynamicExecutionTime"].append(float(row[4])) 
                        columns["bug_depth"].append(int(row[5])) 
                        columns["totalSched"].append(int(row[6]))  
                        columns["AS_Trigger_Times"].append(int(row[7]))  
                        columns["AS_num"].append(int(row[8]))  
                        columns["MaxMemory"].append(int(row[9]))
                        columns["AS_Details"].append(row[10] if len(row) > 10 else "") 

            # Check if we have any data
            if not columns["AS_num"]:
                print(f"Warning: No data found in {output_csv_path}")
                continue
                
            # maximun of AS_num
            max_as_num = max(columns["AS_num"])
            # AS_num index
            max_as_num_index = columns["AS_num"].index(max_as_num)
            # Get AS_Details according to index
            corresponding_as_details = columns["AS_Details"][max_as_num_index]

            # Calculate the average of each output.csv
            averages = {
                "Program": folder_name,
                "StaticAnalysisTime": round(mean(columns["StaticAnalysisTime"]), 3),  # Keep two decimal places
                "InstrTime": round(mean(columns["InstrTime"]), 3),  # Keep two decimal places
                "ProcessTime": round(mean(columns["ProcessTime"]), 6),  # Keep two decimal places
                "DynamicExecutionTime": round(mean(columns["DynamicExecutionTime"]), 6),  # Keep two decimal places
                "bug_depth": mean(columns["bug_depth"]),
                "totalSched": round(mean(columns["totalSched"])),  # Rounding
                "AS_Trigger_Times": round(mean(columns["AS_Trigger_Times"])),  # Rounding
                "AS_num": round(mean(columns["AS_num"])),  # Rounding
                "MaxMemory": round(mean(columns["MaxMemory"])),  # Rounding
                "AS_Details": corresponding_as_details  # It may not match AS_num because one is rounded, while the other is the detailed AS information when AS_num is at its maximum. This needs to be executed in detail.
            }

            summary_data.append(averages)

# Write summary results to summary_output.csv
with open(summary_output_file, 'w', newline='') as csvfile:
    writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
    writer.writeheader()
    for data in summary_data:
        writer.writerow(data)

print("The aggregation is complete and the results have been saved to", summary_output_file)
