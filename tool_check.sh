#An interactive script checker for verifying the availability of system operations and maintenance commands
check_command(){
    local command="$1"
    while true; do
    if [[ -z "$command" ]]; then
    read -r -p "Please enter command:" command
    fi
    if [[ -z "$command" ]]; then
    echo "Input is empty;Please try again:"
    command=""
    continue
    fi
    break
    done
    echo "Searching the command..."
    if command -v "$command" >/dev/null 2>&1; then
    return 0
    else
    return 1
    fi
}
read -r -p "Please enter command:" command
if check_command "$command"; then
echo "The command '$command' available"
else
echo "The command '$command' unavavilable"
fi