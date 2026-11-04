df -h | awk '$1 ~ /^\/dev\// {print $1, $5}' | 
while read -r device usage; do
usage=${usage%\%}
if [ "$usage" -ge 80 ]; then
echo "warning:$device usage rate reaches:${usage}%"
else
echo "normal:$device usage rate reaches:${usage}%"
fi
done
