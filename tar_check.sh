#Backup Archive Integrity Tool
#1. Verify whether the user-provided file path exists and whether it is a directory.
#2. Iterate through the directory to locate all `.tar.gz` files.
#3. Check if each archive is readable; track the number of unreadable files and generate a final report.
normal_count=0
abnormal_count=0
check_archive(){
    local archive="$1"
    for item in "$archive"/*; do
    if [[ -d "$item" ]]; then
    check_archive "$item"
    else
    case "$item" in
    *.tar.gz)
    if tar -tzf "$item" >/dev/null 2>&1; then
    echo "Can read backup packet:$item"
    normal_count=$((normal_count + 1))
    else
    echo "Can not read backup packet:$item"
    abnormal_count=$((abnormal_count + 1))
    fi
    ;;
    esac
    fi
    done
}
read -p "Please enter file:" archive
if [[ ! -d "$archive" ]]; then
echo "Directory does not expert"
exit 1
fi
check_archive "$archive"
echo "Normal backup packet count:$normal_count"
echo "Abnormal backup packet count:$abnormal_count"