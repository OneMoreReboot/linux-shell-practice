#An interactive script to check the total disk space occupied by a directory,
# as well as which of its subdirectories are consuming the most space.
directory_size_report(){
    local dir="$1"
    local source
    local usagerate
    local dir_size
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

    source=$(df -h "$dir" | awk 'NR==2 {printf "%s", $1}')
    usagerate=$(df -h "$dir" | awk 'NR==2 {printf "%s", $5'})
    echo "The directory belong:'$source'"
    echo "$usagerate"
    dir_size=$(du -sh "$dir" | awk 'NR==1 {printf "%s", $1}')
    echo "The diretory path:'$dir' space occupied:'$dir_size'"
    result=$(du -ah "$dir")
    echo "The diretory path:'$dir' disk space usage by directories and files at all levels:"
    echo "$result"
}
read -r -p "Please enter directory:" dir
directory_size_report "$dir"