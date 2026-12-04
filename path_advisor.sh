path_advisor(){
    local path="$1"
    local result
    local report
    while true; do
    if [[ -z "$path" ]]; then
    read -r -p "Please enter file path:" path
    fi
    if [[ -z "$path" ]]; then
    echo "Input is empty;Please try again:"
    path=""
    continue
    fi
    if [[ ! -e "$path" ]]; then
    echo "The file path:$path is not exist"
    path=""
    continue
    fi
    break
    done
    if [[ -f "$path" ]]; then
    echo "The file path:$path is file"
    result=$(du -sh "$path" | awk 'NR==1 {printf "%s", $1}')
    echo "The file space occupified:$result"
    elif [[ -d "$path" ]]; then
    echo "The file path:$path is directory"
    result=$(du -sh "$path" | awk 'NR==1 {printf "%s", $1}')
    echo "The directory space occupified:$result"
    report=$(du -ah "$path")
    echo "The space occupied by this directory, its subdirectories, and its files:"
    echo "$report"
    fi
    echo "The current user $(whoami) has all permission for $path:"
    [[ -r "$path" ]] && echo "Readable"
    [[ -w "$path" ]] && echo "Writable"
    [[ -x "$path" ]] && echo "Executable"
}
read -r -p "Please enter file path:" path
path_advisor "$path"