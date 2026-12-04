#red-->echo -e "\033[31m......\033[0m"
#green -->echo -e "\033[32m......\033[0m"
#yellow -->echo -e "\033[33m......\033[0m"
#echo -e -->"-e"Have `echo` interpret escape characters in a string"
find_files(){
    local path="$1"
    local size
    local specify_size
    local specify_files
    while true; do
    if [[ -z "$path" ]]; then
    read -r -p "Please enter file path:" path
    fi
    if [[ -z "$path" ]]; then
    echo -e "\033[31mInput is empty;Please try again:\033[0m"
    path=""
    continue
    fi
    if [[ ! -e "$path" ]]; then
    echo -e "\033[31mfile path:\033[0m'\033[32m$path\033[0m' \033[31mdoes not exist\033[0m"
    path=""
    continue
    fi
    break
    done
    if [[ -f "$path" ]]; then
    echo -e "The file path:\033[32m'$path'\033[0m is file;not directory"
    size=$(du -ah "$path" | awk 'NR==1 {printf "%s", $1'})
    echo -e "The file path:\033[32m'$path'\033[0m space occupified:\033[32m$size\033[0m"
    exit 1
    fi
    if [[ -d "$path" ]]; then
    read -r -p "Please enter specify size:" specify_size
    specify_files=$(find "$path" -type f -name "*.sh" -size +"$specify_size")
    fi
    if [[ -z "$specify_files" ]]; then
    echo -e "\033[33mNo files match your criteria\033[0m"
    else
    echo "list of matches:"
    echo -e "\033[32m$specify_files\033[0m"
    fi
}
read -r -p "Please enter file path:" path
find_files "$path"