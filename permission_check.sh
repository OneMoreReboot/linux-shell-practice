#An interactive script to check the current user's permissions for a given file
check_permission(){
    local file="$1"
    while true; do
    if [[ -z "$file" ]]; then
    read -r -p "Please enter file path:" file
    fi
    if [[ -z "$file" ]]; then
    echo "Input is empty; Please try again:"
    file=""
    continue
    fi
    if [[ ! -f "$file" ]]; then
    echo "The file path '$file' not exist or is not an directory"
    file=""
    continue
    fi
    break
    done
    echo "checking user $(whoami)"
    echo "File:$file"
    [[ -r "$file" ]] && echo "Readable"
    [[ -w "$file" ]] && echo "Writable"
    [[ -x "$file" ]] && echo "Executable"    
}
read -r -p "Please enter file path:" file
check_permission "$file"