# 1. 务必备份好硬盘数据，数据无价！建议把个人数据复制两份及以上至外部存储器。

# 2. 下载 win11 镜像
https://www.microsoft.com/en-us/software-download/windows11
# 下载后及时校验镜像哈希值，以确保镜像文件完整性
# 按 win + R 键调出运行框，输入 cmd 并回车，此时打开命令提示符，输入下面命令（其中镜像文件路径可以用 ctrl + shift + c 复制）
certutil -hashfile 镜像文件路径 sha256
# 鼠标左键双击 .iso 镜像文件以装载，假设装载后的盘符为 S

# 3. 对 U 盘进行处理，首先插入一个至少为 16 G 大小的 U 盘
# 按 win + R 键调出运行框，输入 diskpart 命令并回车，此时打开磁盘管理
diskpart
# 输入 list disk 列出所有磁盘，然后根据磁盘容量选择 U 盘对应的盘符，输入
select disk 1
# 清空 U 盘，此步务必再三确认所选盘符，输入
clean
# 新建一个空白分区（大小至少为 16 g，其中16384MB=16*1024MB），输入
create partition primary size=16384
# 格式化为 fat32 标准格式（兼容性最好），输入
format fs=fat32 quick
# 分配 U 盘盘符为 Y，输入
assign letter=Y
# 退出磁盘管理
exit

# 4.制作启动盘，此时假设步骤 2 中 .iso 镜像文件装载后的盘符为 S，步骤3 中处理后 U 盘盘符为 Y（根据实际情况来）
# 按 win + R 键调出运行框，输入 cmd 并按 CTRL + SHIFT+回车，此时以管理员身份打开命令提示符（因为后面分割镜像时候需要管理员权限）
# 把 win11 镜像中除了 sources 文件夹以外的所有文件拷贝至 u 盘(因为sources 文件夹 中的 install.wim 超过了 4 G,无法直接复制，需对该文件夹单独处理)
robocopy S:\ Y:\ /E /R:5 /W:10 /XD sources
# 在 U 盘中创建 sources 文件夹
mkdir Y:\sources
# 把 win11 镜像的 sources 文件夹中除了 install.wim 以外的所有文件拷贝至 U 盘对应 sources 目录下(因为install.wim超过了 4 G,无法直接复制，需对镜像进行分割 )
robocopy S:\sources Y:\sources /E /R:5 /W:10 /XF install.wim
# 对 install.wim 分割为两个 4G 以内 的 install.swm 和 install2.swm
dism /Split-Image /ImageFile:S:\sources\install.wim /SWMFile:Y:\sources\install.swm /FileSize:3900
# 退出命令提示符，至此启动盘制作完成，不要拔出 U 盘。将电脑关机。
exit

# 5.装系统，即将镜像写入至电脑硬盘
# 按电脑开机键，开机时一直按 F2 进入 bios 菜单，然后将 bios 恢复至默认设置，防止后续安装系统时不兼容，此时电脑会再次重启
# 在开机时一直按 F12 进入高级启动菜单，调整 U 盘的启动顺序至顶部。此时电脑再次重启，将自动进入安装新系统的界面。
# 安装时 选择 win 11 workstation ，即windows11 专业工作站版，此版本功能最全，不要选择带后缀 N 的 欧盟版，该版本有阉割。

# 6.新系统开机，此时电脑需要联网并登陆微软账号，此时为了节省时间和保护隐私，应跳过联网。同时按键 SHIFT + F10，打开命令提示符，输入下面命令并回车，以跳过联网，对于台式机应拔下网线
reg add HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\OOBE /v BypassNRO /t REG_DWORD /d 1 /f
# 输入下面命令并回车，以重启系统
shutdown /r /t 0
# 此时重启后，联网界面有一个选项，可以选择“我没有网络”以跳过联网。
# 在创建用户界面，对用户名不要出现中文或空格或任何标点符号，防止后续安装软件不兼容。 应使用英文，并且避免首字符为数字。
# 在隐私选项界面，建议将所有可选选项全部关闭，此时进入windows系统，先不着急联网。

# 7.对系统进行优化，按alt + ctrl + del，打开任务管理器，关闭 OneDrive，edge等不必要的开机自启。
# 在设置，个性化选项中，手动选择一个主题，以避免桌面默认壁纸的广告。然后点击锁屏，选择图片锁屏，以关闭锁屏界面广告
# 在设置-个性化-任务栏中，关闭不用的任务栏图标。

# 8.对电脑进行更新。此时对电脑进行联网，然后进入 设置-windows更新中，对电脑进行更新，此时会自动安装硬件的驱动及相关补丁
# 更新完全后对电脑重启，然后再次进入 设置-windows更新中，对电脑进行更新，重复此步骤直至没有任何可更新的选项。

# 9. 安装中文语言包，并且在 设置-语言-高级语言设置中，选择管理员，将 非 unicode 程序显示语言设置为简体中文，以避免后续安装国产软件出现乱码。

# 10. 安装谷歌浏览器 https://www.google.cn/intl/zh-CN/chrome/ 并设置其为默认浏览器
# 下载 office365 https://officecdn.microsoft.com/db/492350F6-3A01-4F97-B9C0-C7C6DDF67D60/media/zh-CN/O365ProPlusRetail.img
# 使用 heu_kms 对操作系统和 office 进行激活，原作者 github 地址 https://github.com/zbezj/HEU_KMS_Activator ，点击右侧的 release 发行版下载即可，在使用前需关闭杀毒软件。
# 安装 adobe 相关软件并使用 genp激活，详细教程可看帖子 https://wiki.dbzer0.com/genp-guides/ ,打开翻译查看中文即可
# 安装 notepad++ 以高亮显示相关代码

# 11. 上述所有步骤，如有问题，均可询问 ai 或者通过搜索引擎搜索相应教程