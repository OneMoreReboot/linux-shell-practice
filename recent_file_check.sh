#A script that checks for files in a given directory that have been modified within the last 24 hours.
check_recents_files(){
    local dir="$1"
    local modified_files
    local modified_count
    while true; do
    if [[ -z "$dir" ]]; then
    read -r -p "Please enter directory:" dir
    fi
    if [[ -z "$dir" ]]; then
    echo "Input is empty;Please try again:"
    dir=""
    continue
    fi
    if [[ ! -d "$dir" ]]; then
    echo "The directory path:$dir does not exist or not directory"
    dir=""
    continue
    fi
    break
    done
    echo "Searching check $dir ..."
    mouified_files=$(find "$dir" -type f -mmin -1440)
    if [[ -z "$mouified_files" ]]; then
    echo "The directory:$dir,no mouified files within 24 hours"
    echo "Mouified files count:0"
    else
    mouified_count=$(printf '%s\n' "$mouified_files" | wc -l )
    echo "mouified files list:"
    echo "$mouified_files"
    echo "mouified files count:$mouified_count"
    fi
}
read -r -p "Please enter directory:" dir
check_recents_files "$dir"