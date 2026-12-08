backup_file(){
    local path="$1"
    local backup_dir
    local backup_file
    local backup_time
    while true; do
    if [[ -z "$path" ]]; then
    read -r -p "Please enter file path:" path
    fi
    if [[ -z "$path" ]]; then
    echo -e "\033[31mInput is empty;Please try again\033[0m"
    path=""
    continue
    fi
    if [[ ! -f "$path" ]]; then
    echo -e "\033[31mThe file path:$path does not exist or not a file;Please again check\\033[0m"
    path=""
    continue
    fi
    break
    done
    read -r -p "Please enter backup directory:" backup_dir

    while true; do
    if [[ -z "$backup_dir" ]]; then
    read -r -p "Please enter backup directory:" backup_dir
    fi
    if [[ -z "$backup_dir" ]]; then
    echo -e "\033[31mBackup directory cannot be empty\033[0m"
    backup_dir=""
    continue
    fi
    break
    done

    if ! mkdir -p "$backup_dir"; then
    echo -e "\033[31mFailed to create backup directory\033[0m"
    return 1
    fi

    backup_time=$(date +%Y-%m-%d_%H:%M:%S)
    backup_file="${path##*/}_$backup_time"

    if cp "$path" "$backup_dir/$backup_file"; then
    echo -e "\033[32mBackup successful: $backup_dir/$backup_file\033[0m"
    else
    echo -e "\033[31mBackup failed!\033[0m"
    fi

}
read -r -p "Please enter file path:" path
backup_file "$path"