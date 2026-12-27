#!/usr/bin/env bash
set -euo pipefail

# System Information
system_information(){
    local name_device user_current date_now time_device disk_usage memory
    name_device=$(uname -n)
    user_current=$(whoami)
    date_now=$(date -I)
    time_device=$(uptime -p)
    disk_usage=$(df -lH)
    memory=$(free -lh)
    echo "=========== SYSTEM MONITOR ==========="
    echo
    echo "Hostname: $name_device"
    echo "Current User: $user_current"
    echo "Date: $date_now"
    echo "Uptime: $time_device"
    echo
    echo "======== DISK USAGE ========"
    echo "$disk_usage"
    echo "======== MEMORY USAGE ========"
    echo
    echo "$memory"
    echo
    echo "====================================="
    echo
}

# Collect Processes (user | all | columns)
collect_processes(){
	local user
	user=$(whoami)
    if [[ "$1" == "$user" ]]; then
        ps -u "$user"
    elif [[ "$1" == "all" ]]; then
        ps -ef
    elif [[ "$1" == "columns" ]]; then
        ps -eo "%U %p %c"
    fi
}

display_current_processes(){
    collect_processes user
}

display_all_processes(){
    collect_processes all | less -S
}

display_process_columns(){
    collect_processes columns
}

# Search Process
search_process(){
    local name_prc status_pgrep
    read -r -p "Do you wanna search any process: " name_prc
    echo
    if pgrep -a -x "$name_prc"; then
        echo
    else
        status_pgrep=$?
        if [[ "$status_pgrep" -eq 1 ]]; then
            echo "Process not found"
        elif [[ "$status_pgrep" -eq 2 ]]; then
            echo "Invalid command usage"
        else
            echo "Unexpected error: $status_pgrep"
        fi
    fi
}

# Kill Process
kill_process(){
    local kill_prc pid_prc answer status_pid status_kill
    read -r -p "Do you wanna kill any name process: " kill_prc
    echo
    if pgrep -a -x "$kill_prc"; then
        echo
        read -r -p "Enter PID to process of killing " pid_prc
        ## Search PID to killing
        if ps -p "$pid_prc" -o pid,user,comm; then
            ## Confirmation to kill
            read -r -p "Are you sure do you wanna kill it ? (Yes/No) " answer
            if [[ "${answer,,}" == "yes" ]]; then
                echo
                if kill "$pid_prc"; then
                    echo
                    echo "Terminate"
                else
                    status_pid=$?
                    if [[ "$status_pid" -eq 1 ]]; then
                        echo "Process not found"
                    elif [[ "$status_pid" -eq 2 ]]; then
                        echo "Invalid command usage"
                    else
                        echo "Unexpected error: $status_pid"
                    fi
                fi
            fi
        else
            echo "Stoping kill process"
        fi
    else
        status_kill=$?
        if [[ "$status_kill" -eq 1 ]]; then
            echo "Process not found"
        elif [[ "$status_kill" -eq 2 ]]; then
            echo "Invalid command usage"
        else
            echo "Unexpected error: $status_kill"
        fi
    fi
}

# System Monitor (menu)
system_monitor(){
    local num_prc opt_prc
    echo "----------------------"
    echo
    echo "1:Process current user"
    echo "2:Processes the system"
    echo "3:Processes USER,PID,COMMAND"
    echo
    echo ">Options advanced ,just enter :10"
    echo
    echo "----------------------"
    read -r -p "Enter number: " num_prc
    if [[ "$num_prc" == "1" ]]; then
        display_current_processes
    elif [[ "$num_prc" == "2" ]]; then
        display_all_processes
    elif [[ "$num_prc" == "3" ]]; then
        display_process_columns
    elif [[ "$num_prc" == "10" ]]; then
        echo "============================"
        echo "Search prcess ,enter :search"
        echo
        echo "kill process ,enter :kill"
        echo "============================"
        read -r -p "Enter option: " opt_prc
        if [[ "$opt_prc" == "search" ]]; then
            search_process
        elif [[ "$opt_prc" == "kill" ]]; then
            kill_process
        else
            echo "Not found key"
        fi
    else
        echo "Don't choose any number is sort in this array"
    fi
}

system_reports(){
    local file_rpt_sys time_sys time_sys_file
    time_sys_file=$(date +"%Y-%m-%d_%H-%M")
    time_sys=$(date +"%Y-%m-%d %H:%M")
    file_rpt_sys="system_report_$time_sys_file.txt"
    mkdir -p ./reports/system
    {
        echo "============================================= SYSTEM REPORT ==================================================="
        echo "Generated at: $time_sys"
        echo
        system_information
    } > "./reports/system/$file_rpt_sys"
    echo "Report saved: ./reports/system/$file_rpt_sys"
}

process_reports(){
    local file_rpt_prc time_prc time_prc_file
    time_prc_file=$(date +"%Y-%m-%d_%H-%M")
    time_prc=$(date +"%Y-%m-%d %H:%M")
    file_rpt_prc="process_report_$time_prc_file.txt"
    mkdir -p ./reports/processes
    {
        echo "============================================= PROCESS REPORT ==========================================="
        echo "Generated at: $time_prc"
        echo
        echo "============================================= CURRENT PROCESSES =========================================="
	display_current_processes
	echo
        echo "============================================= SYSTEM PROCESSES =========================================="
	display_all_processes
	echo
        echo "============================================= PROCESS PID,USER,COMM =========================================="
	display_process_columns
	echo
    } > "./reports/processes/$file_rpt_prc"
    echo "Report saved: ./reports/processes/$file_rpt_prc"
}

# Window System
main(){
    local number
    echo "1:System Information"
    echo "2:System Monitor"
    echo "3:System Reports"
    echo "4:Process Reports"
    echo
    read -r -p "Choose any number: " number
    if [[ "$number" == 1 ]]; then
        system_information
    elif [[ "$number" == 2 ]]; then
        system_monitor
    elif [[ "$number" == 3 ]]; then
        system_reports
    elif [[ "$number" == 4 ]]; then
        process_reports
    else
        echo "Invalid option. Please try again."
    fi
}

main
