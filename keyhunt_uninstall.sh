echo "======================"
echo " KeyHunt 清除开始..."
echo "======================"

# 1) 关闭所有相关 screen
echo "[1/5] 关闭所有 screen..."
screen -ls | awk '/keyhunt|keymonitor|tempmon/ {print $1}' | xargs -r -I{} screen -S {} -X quit

# 2) 删除所有快捷命令
echo "[2/5] 删除所有快捷命令..."
for cmd in key qt qzqt qzjs zjm rw csh wd; do
    rm -f "/usr/local/bin/$cmd"
done

# 3) 删除所有脚本和日志
echo "[3/5] 删除所有 KeyHunt 脚本 + 日志..."
rm -f /root/keyhunt_wrapper.sh
rm -f /root/keyhunt_monitor.sh
rm -f /root/tempmon.sh
rm -f /root/install_wd.sh
rm -f /root/install_monitor_color.sh

rm -f /root/keyhunt_live.log
rm -f /root/keyhunt_hit.txt
rm -f /root/msmtp.log

# 4) 删除 KeyHunt 本体（无论旧版/新版/离线版）
echo "[4/5] 删除 KeyHunt 程序与目录..."
rm -rf /root/keyhunt
rm -f /root/keyhunt_local.tar.gz

# 5) 删除邮件系统配置
echo "[5/5] 清理 msmtp 邮件配置..."
rm -f /etc/msmtprc
sed -i '/bind z detach/d' /root/.screenrc

echo "======================"
echo " KeyHunt + 所有脚本 + 所有快捷命令 已完全删除"
echo " 机器状态 = 从未安装过 KeyHunt"
echo "======================"
