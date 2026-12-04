check_file(){
    local file="$1"
    if [ -f "$file" ]; then
        return 0
    else
        return 1
    fi
}
show_result(){
    if [ "$exit_code" -eq 0 ]; then
        echo "File $file exists."
    else
        echo "File $file does not exist."
    fi
}
read -p "Enter the file path to check: " file
check_file "$file"
exit_code=$?
show_result "$exit_code"