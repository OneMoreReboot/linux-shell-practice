#1. Accept an IP address input from the user.
#2. Write a function to receive this input.
#3. The main program outputs the result based on the value returned by the function.
check_host(){
    local host="$1"
    if [[ -z "$host" ]]; then
    echo "IP address cannot be empty"
    fi
    if ping -c 1 -w 2 "$host" >/dev/null 2>&1; then
    return 0
    else
    return 1
    fi
}
read -p "Please enter IP address:" host
if check_host "$host"; then
echo "Connection Successful"
else
echo "Connection Failed"
fi