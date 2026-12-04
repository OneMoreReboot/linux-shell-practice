#Log Inspection Tool
#1. The user provides a file path.
#2. The tool counts the number of ERROR and WARNING entries.
#3. The tool displays the last 5 lines of the log file.
#4. The tool generates a report based on the number of ERROR entries: if the count is greater than 0,
 #it indicates that errors were found; if it is 0, it indicates that no errors were found.
 error_count=0
 warning_count=0
 check_log(){
    local log="$1"
    if [[ ! -f "$log" ]]; then
    echo "File does not expert or is not a regular file"
    return 1
    fi
    error_count=$((grep -c "ERROR" "$log"))
    warning_count=$((grep -c "WARNING" "$log"))
    return 0
 }
 check_count(){
    local file="$1"
    if check_log "$file"; then
    echo "ERROR count: $error_count"
    echo "WARNING count: $warning_count"
    if [[ "$error_count" -gt 0 ]]; then
    echo "Found errors,Please check the log"
    else
    echo "No error found"
    fi
    echo "Last 5 lines:"
    tail -n 5 "$file"
    else
    echo "log inspection failed"
    fi
 }
 read -p "Please enter log file:" file
 check_count "$file"