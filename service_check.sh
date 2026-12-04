#!/bin/bash
check_service(){
    local service="$1"
    if systemctl is-active --quiet "$service"; then
        return 0
    else
        return 1
    fi
}
show_result(){
    if [ "$exit_code" -eq 0 ]; then
        echo "Service $service is running."
    else
        echo "Service $service is not running."
    fi
}
read -p "Enter the service name to check: " service
check_service "$service"
exit_code=$?
show_result "$exit_code"