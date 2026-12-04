#This script allows you to locate log files that have not been modified for a certain period—using 7 days
#as an example—and includes an interactive component.
check_old_logs(){
    local dir="$1"
    echo "=== old log finder ==="
    while true; do
    if [[ -z "$dir" ]]; then
    read -r -p "Please enter disectory:" dir
    fi
    if [[ -z "$dir" ]]; then
    echo "Input is empty;Please try again"
    dir=""
    continue
    fi
    if [[ ! -d "$dir" ]]; then
    echo "The file path: '$dir' does not exist"
    dir=""
    continue
    fi
    break
    done
    echo "Searching old log files..."
    old_logs=$(find "$dir" -type f -name "*.log" -mtime +6)
    if [[ -z "$old_logs" ]]; then
    echo "No old log files found"
    echo "old log count:0"
    else
    echo "$old_logs"
    count=$(printf '%s\n' "$old_logs" | wc -l)
    echo "old log count:$count"
    fi
}
read -r -p "Please enter disectory to check:" dir
check_old_logs "$dir"