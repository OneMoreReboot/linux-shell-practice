#Enter a directory to count the number of files it contains
#and determine the total disk space occupied by the entire directory.
dir_report(){
    local dir="$1"
    while true; do
    if [[ -z "$dir" ]]; then
    read -r -p "Please enter directory:"
    fi 
    if [[ -z "$dir" ]]; then
    echo "Input is empty;Please try again:"
    dir=""
    continue
    fi
    if [[ ! -d "$dir" ]]; then
    echo "The directory path:$dir does not exist or does not dirextory"
    dir=""
    continue
    fi
    break
    done
    disk_usage=$(du -sh "$dir")
    file=$(find "$dir" -type f)
    if [[ -z "$file" ]]; then
    echo "The directory:$dir is null directory"
    else
    echo "file list:"
    echo "$file"

    count=$(printf '%s\n' "$file" | wc -l)
    echo "file count:$count"
    echo "disk usage:$disk_usage"
    fi    
}
read -r -p "Please enter directory:" dir
dir_report "$dir"