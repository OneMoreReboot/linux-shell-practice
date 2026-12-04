#1. User input
#2. Check if the directory exists
#3. Iterate through all contents within the directory
#4. Determine whether each item is a directory or a regular file
#5. Count the total number of directories and regular files
#6. Output the counts for directories and regular files, 
#!/bin/bash
dir_count=0
file_count=0
count_iten(){
    local iten="$1"
    if [[ -f "$iten" ]]; then
    file_count=$((file_count+1))
    elif [[ -d "$iten" ]]; then
    dir_count=$((dir_count+1))
    fi
}
travese_dir(){
    local dir="$1"
    if [[ -d "$dir" ]]; then
      for file in "$dir"/*; do
      [[ -e "$file" ]] || continue
      count_iten "$file"
       if [[ -d "$file" ]]; then
        echo "dir:$file"
        travese_dir "$file"
       elif [[ -f "$file" ]]; then
        echo "file:$file"
       else
        echo "otherfile:$file"
       fi
     done
    else
    echo "The file is not a directory or does not exist:$dir"
    fi
}
read -p "Please enter the file you wish to look up:" path
if [[ -d "$path" ]]; then
 travese_dir "$path"
echo "dir count:$dir_count"
echo "file count:$file_count"
else
 echo "The file is not a directory or does not exist"
 fi