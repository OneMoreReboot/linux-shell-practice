#A script that checks whether a background service is running
check_service(){
    local service="$1"
    while true; do
    if [[ -z "$service" ]]; then
    read -r -p "Please enter service:" service
    fi
    if [[ -z "$service" ]]; then
    echo "Input is empty;Please try again:"
    service=""
    continue
    fi
    break
    done
    if systemctl is-active --quiet "$service"; then
    return 0
    else
    return 1
    fi
}
read -r -p "Please enter service:" service
if check_service "$service" >/dev/null 2>&1; then
echo "The service:$service is active"
else
echo "The service:$service is not active or not install"
fi