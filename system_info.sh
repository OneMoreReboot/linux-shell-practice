<< 'EOF'
主要练习awk,用/proc/cpuinfo来练习
ls /proc
会输出一大堆数字和还有英文字母的文件或者目录
例如ls
1      11676  143    2299  426   6210  88    9558        dynamic_debug
10     117    14351  23    427   6227  8849  956         execdomains
100    11733  14356  2300  428   6230  8873  9569        fb
1006   11774  144    2301  429   6269  8874  9574        filesystems
101    11811  14446  2302  43    63    8895  9577        fs
10145  119    147    24    431   6302  8896  9582        interrupts
102    12     148    246   446   6305  89    9583        iomem
103    120    149    2489  45    6316  8902  9592        ioports
10361  121    14991  2490  450   6342  8903  96          irq
10434  122    15     2491  451   6372  8904  9602        kallsyms
10438  123    150    2492  452   639   8905  963         kcore
10468  12339  15055  2497  459   64    8908  964         key-users
105    124    15073  2498  46    6448  90    965         keys
10533  125    151    2499  47    6470  9035  97          kmsg
10535  12562  15103  25    48    65    9039  9700        kpagecgroup
10536  12566  152    2500  49    6551  9046  9734        kpagecount
10538  12567  153    2501  5     6562  9050  9740        kpageflags
10542  126    154    2502  508   66    9074  976         latency_stats
10545  12641  15428  2503  51    6600  9091  977         loadavg
106    127    15469  2504  52    662   91    9788        locks
107    128    155    2505  53    6691  9189  9790        mdstat
10758  129    157    2506  54    67    92    981         meminfo
108    12991  15761  2507  55    6768  93    9854        misc
10876  12992  15782  2508  550   6862  9334  9874        modules
10883  12996  158    2509  552   69    9335  9880        mounts
109    13     15836  2510  553   6941  9336  9885        mtrr
10931  130    15849  27    554   6974  9358  9886        net
10997  1319   15891  28    557   7     9366  9888        pagetypeinfo
11084  13193  16     29    558   70    9377  9892        partitions
11085  132    16228  3     562   7013  94    9898        pressure
11092  133    17     30    564   71    9403  99          schedstat
11093  13322  172    31    565   72    9448  9916        scsi
11095  13335  173    33    566   73    9455  992         self
111    13343  174    34    569   75    9457  9922        slabinfo
11110  13387  175    35    57    76    9482  9927        softirqs
11137  134    176    354   58    764   9490  9937        stat
11140  135    177    36    5805  77    95    9950        swaps
11188  13578  178    37    59    78    9502  acpi        sys
112    136    179    3825  6     79    952   asound      sysrq-trigger
11202  137    18     39    60    8     9524  bootconfig  sysvipc
11278  138    180    4     61    81    9525  buddyinfo   thread-self
11295  139    181    40    6171  82    9526  bus         timer_list
113    13939  182    407   6172  8281  9529  cgroups     tty
11336  13952  188    408   6174  83    9532  cmdline     uptime
114    14     19     41    6175  84    9535  consoles    version
115    140    2      412   6183  85    9536  cpuinfo     version_signature
116    141    20     413   6185  8579  9539  crypto      vmallocinfo
11650  14161  21     414   619   8582  9545  devices     vmstat
11652  142    2116   415   6199  8599  9546  diskstats   zoneinfo
11674  14235  2159   42    6203  87    9549  dma
11675  14274  22     425   6207  8773  9554  driver

这些数字都是电脑正在运行的程序编号也就是PID,每一个进程都有自己的pid而/proc会给他们准备一个对应的目录
而英文字母的大部分系统内核文件
比如：
cat /proc/cpuinfo  >>> 则是查看cpu信息
cat /proc/meminfo  >>>查看内存信息
cat /proc/uptime   >>>查看系统运行时间
cat /proc/version  >>>查看内核版本信息
还有一点，/proc里面的东西很特殊
假设在系统内创建一个文件 >>> touch test.txt
这个文件会实际创建在硬盘上的，但是/proc/cpuinfo不一样,他看上去是像一个普通文件,但实际上不是硬盘上的普通文件
他更像是一个实时查询窗口,所以他里面的内容会随着系统运行而变化
所以/proc 也称为虚拟文件系统
那下面简单了解一下/proc/cpuinfo文件内容的大概解读:
1.processor:逻辑处理器编号
假设一颗 CPU 有：
- 8 个物理核心。
- 每个核心支持 2 个线程   那么/proc/cpuinfo可能出现16组处理器信息
2.vendor_id:cpu厂商
常见的：
- GenuineIntel:Intel
- AuthenticAMD:AMD

3.model name:cpu型号

4.cpu cores:物理核心数量
cpu cores : 8
siblings  : 16
通常可以理解为：
- 8 个物理核心。
- 16 个逻辑处理器

5. flags:CPU 支持哪些指令集

sse一种处理器指令集 
sse2 SSE 的扩展版本 
avx 一种更高级的向量指令集 
avx2 AVX 的增强版本 
vmx Intel 虚拟化相关功能 
svm AMD 虚拟化相关功能 

大概就这些吧，其他的也不重要
EOF

<< 'EOF'
大概写一个可以显示系统运行时间,cpu型号,以及可用内存和总内存的脚本
EOF

show_uptime(){
    echo "===系统现在运行的时间==="
    hours=$(uptime -p | awk '/up/ {printf $2}')
    minutes=$(uptime -p | awk -F, '{printf $2}' | awk '{printf $1}')
    echo "已经运行了:$hours小时,$minutes分钟"
    echo
}
show_cpu(){
    echo "===CPU信息==="
    awk -F: '/model name/ {printf $2; exit}' /proc/cpuinfo
    
    echo
    echo
}
show_memory(){
    echo "===内存信息==="
    awk '/MemTotal:/ {total = $2}
    /MemAvailable:/ {avaiable = $2}
    END {
    printf "总内存: %.2f GB\n", total/1024/1024
    printf "可用内存: %.2f GB\n", avaiable/1024/1024
    }' /proc/meminfo
    
    echo
}
show_uptime
show_cpu
show_memory

# awk 知识笔记：匹配行、分隔符、字段

# 假设有一行内容：
# hello GPU NVIDIA RTX 3060

# 1. /.../ 负责寻找符合条件的整行
# 例如：
# awk '/GPU/ {print}' test.txt
# 只要这一行包含 GPU，就会执行后面的 print。
# 注意：/GPU/ 匹配的是整行，不是只提取 GPU 这个单词。

# 2. $1、$2、$3 负责从匹配到的行中取字段
# 例如：
# awk '/GPU/ {print $1, $2, $3}' test.txt
# 没有指定 -F 时，awk 默认按照空格、Tab 等空白字符划分字段。
# $1 = hello
# $2 = GPU
# $3 = NVIDIA
# $4 = RTX
# $5 = 3060

# 3. /.../ 匹配什么，不会改变字段编号
# 例如：
# awk '/NVIDIA/ {print $1, $2, $3}' test.txt
# 虽然这次匹配的是 NVIDIA，但字段仍然是：
# $1 = hello
# $2 = GPU
# $3 = NVIDIA
# 因为 /NVIDIA/ 只是负责筛选整行。

# 4. -F 负责指定用什么符号切割一行
# 例如：
# awk -F: '/GPU/ {print $2}' test.txt
# -F: 表示遇到冒号就切割。
# 如果没有指定 -F，默认按照空白字符切割。
# 注意：字段编号取决于分隔符，而不是 /.../ 中匹配的内容。

# 5. ^ 和 $ 可以限制匹配的位置
# /GPU/       ：这一行只要包含 GPU 就匹配。
# /^GPU/      ：这一行必须以 GPU 开头。
# /GPU$/      ：这一行必须以 GPU 结尾。

# 记住：
# /.../ 负责筛选哪一行。
# -F 负责决定怎么切割。
# $1、$2、$3 负责取切割后的第几个字段。
# 这三者各干各的活，不要混在一起理解。