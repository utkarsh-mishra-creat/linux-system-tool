log_file="$HOME/system_report.log"
echo "My First Linux Project is Running!" | tee -a $log_file
echo "===== System Information ====="  | tee -a $log_file
echo "Hostname: $(hostname)" | tee -a $log_file
echo "OS: $(uname -o)" | tee -a $log_file
echo "Kernel Version: $(uname -r)" | tee -a $log_file
echo "CPU Info: $(lscpu | grep 'Model name')" | tee -a $log_file
echo "Memory Info: $(free -h)" | tee -a $log_file
echo "Disk Usage: $(df -h /)" | tee -a $log_file
echo "===== Backup Section =====" | tee -a $log_file
backup_dir="$HOME/backup"
mkdir -p $backup_dir
cp -r $HOME/Documents $backup_dir
echo "Documents folder backed up to $backup_dir" | tee -a $log_file
