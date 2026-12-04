#Check whether the specified directory is a mount point for a mounted disk or partition.
check_mount(){
    local dir="$1"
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
    echo "The directiry path:$dir does directory or not exist"
    dir=""
    continue
    fi
    break
    done
    if mountpoint -q "$dir"; then
    result=$(df -h "$dir")
    return 0
    else
    return 1
    fi
}
read -r -p "Please enter directory:" dir
check_mount "$dir"
if check_mount "$dir"; then
echo "Mounted"
echo "$result"
else
echo "Not Mounted"
fi