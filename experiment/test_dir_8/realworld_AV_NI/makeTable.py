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
root_dir = os.path.join(os.environ.get('ROOT_DIR', '/workdir/DD4AV'), 'realworld_AV_NI')

# Define column names
# fieldnames = ["Program", "DynamicExecutionTime", "bug_depth", "firstAVSched", "AVSched", "totalSched", "AV_num",
#               "AV_Details"]
fieldnames = ["Program", "StaticAnalysisTime","InstrTime","ProcessTime","DynamicExecutionTime", "bug_depth", "AVSched", "totalSched", "AV_num", "MaxMemory", "AV_Details"]

# List used to store summary results
summary_data = []

for folder_name in sorted(os.listdir(root_dir)):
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
                # "firstAVSched": [],
                "AVSched": [],
                "totalSched": [],
                "AV_num": [],
                "MaxMemory":[],
                "AV_Details": []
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
                if not has_header and len(first_row) >= 11:
                    columns["StaticAnalysisTime"].append(float(first_row[1]))
                    columns["InstrTime"].append(float(first_row[2]))
                    columns["ProcessTime"].append(float(first_row[3]))
                    columns["DynamicExecutionTime"].append(float(first_row[4]))
                    columns["bug_depth"].append(int(first_row[5]))
                    columns["AVSched"].append(int(first_row[6]))
                    columns["totalSched"].append(int(first_row[7]))
                    columns["AV_num"].append(int(first_row[8]))
                    columns["MaxMemory"].append(int(first_row[9]))
                    columns["AV_Details"].append(first_row[10])
                
                # Process remaining rows
                for row in reader:
                    if len(row) >= 11:  # Ensure the row has enough columns
                        columns["StaticAnalysisTime"].append(float(row[1])) 
                        columns["InstrTime"].append(float(row[2])) 
                        columns["ProcessTime"].append(float(row[3])) 
                        columns["DynamicExecutionTime"].append(float(row[4])) 
                        columns["bug_depth"].append(int(row[5])) 
                        # columns["firstAVSched"].append(int(row["firstAVSched"]))
                        columns["AVSched"].append(int(row[6])) 
                        columns["totalSched"].append(int(row[7]))  
                        columns["AV_num"].append(int(row[8]))  
                        columns["MaxMemory"].append(int(row[9]))
                        columns["AV_Details"].append(row[10]) 

            # Check if we have any data
            if not columns["AV_num"]:
                print(f"Warning: No data found in {output_csv_path}")
                continue
                
            # maximun of AVNum
            max_av_num = max(columns["AV_num"])
            # AVNum index
            max_av_num_index = columns["AV_num"].index(max_av_num)
            # Get AV_Details according to index
            corresponding_av_details = columns["AV_Details"][max_av_num_index]

            # Calculate the average of each output.csv
            averages = {
                "Program": folder_name,
                "StaticAnalysisTime": round(mean(columns["StaticAnalysisTime"]), 3),  # Keep two decimal places
                "InstrTime": round(mean(columns["InstrTime"]), 3),  # Keep two decimal places
                "ProcessTime": round(mean(columns["ProcessTime"]), 6),  # Keep two decimal places
                "DynamicExecutionTime": round(mean(columns["DynamicExecutionTime"]), 6),  # Keep two decimal places
                "bug_depth": mean(columns["bug_depth"]),
                # "firstAVSched": round(mean(columns["firstAVSched"])),  # Rounding
                "AVSched": round(mean(columns["AVSched"])),  # Rounding
                "totalSched": round(mean(columns["totalSched"])),  # Rounding
                "AV_num": round(mean(columns["AV_num"])),  # Rounding
                "MaxMemory": round(mean(columns["MaxMemory"])),  # Rounding
                "AV_Details": corresponding_av_details  # It may not match AVNum because one is rounded, while the other is the detailed AV information when AVNum is at its maximum. This needs to be executed in detail.
            }

            summary_data.append(averages)

# Write summary results to summary_output.csv
with open(summary_output_file, 'w', newline='') as csvfile:
    writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
    writer.writeheader()
    for data in summary_data:
        writer.writerow(data)

print("The aggregation is complete and the results have been saved to", summary_output_file)
