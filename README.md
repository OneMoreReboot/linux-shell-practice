
Write a script to accomplish the following tasks:
#1 Check system disk usage
#2 Find partitions where disk usage exceeds 80%
#3 If such partitions are found, output a warning
#4 If not, output that disk space is normal

# First, extract variables
#result=$(df -h)
# But there's a point: the "df -h" command outputs a lot of unnecessary information; we only need the detailed disk info
# For example: only need something like "/dev/nvme0n1p2 ......"
# Using my own computer's output as an example
#linux>df -h
#linux>......
#/dev/nvme0n1p2  468G  22G  422G   5%  /  (this is what we need) but to be more precise, just the first column "/dev/nvme0n1p2" and the fifth column "5%"
# Next, judge the output results
# Use a for/while loop to check partitions
# Then extract the disk usage as a pure number and store it in a variable called usage, and the device name in a variable called device
# How to remove the % from the usage and extract the device name and usage at the same time?
# This is where you use while read to read data and split each line into two variables  usage=${usage%%}
# After that, just use if to make the judgment
