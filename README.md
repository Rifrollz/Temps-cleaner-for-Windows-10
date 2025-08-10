# System Utility Tool - Windows Temp Cleaner

A comprehensive Windows batch script utility for cleaning temporary files, system caches, and optimizing system performance.

## 🚀 Features

### System Cleanup
- **User Temp Files**: Cleans user-specific temporary files
- **Windows Temp**: Removes system temporary files
- **Prefetch Files**: Cleans Windows prefetch cache for faster boot times
- **Browser Caches**: Removes cache from Chrome, Firefox, and Edge
- **Recycle Bin**: Empties the system recycle bin
- **Windows Update Cache**: Cleans downloaded update files and logs
- **System Error Logs**: Removes old error log files

### System Information
- **Disk Space Analysis**: Shows usage for all drives
- **System Specifications**: Displays RAM, CPU, and OS information
- **Performance Metrics**: Real-time system status

### Network Tools
- **IP Configuration**: Complete network adapter information
- **Connectivity Testing**: Ping tests to major DNS servers
- **DNS Cache Management**: Flush DNS cache for network troubleshooting

## 📋 Requirements

- **Operating System**: Windows 10/11 (may work on Windows 8.1)
- **Permissions**: Administrator privileges required
- **System**: Any Windows PC with batch script support

## ⚠️ Important Safety Notes

**⚠️ WARNING: Always run as Administrator for best results**

- Some files may be protected by Windows and cannot be deleted (this is normal)
- The tool skips files that are currently in use
- Browser caches will be cleared - you may need to re-login to some websites
- Windows Update cache cleaning may require re-downloading updates

## 🚀 How to Use

### Quick Start
1. **Right-click** on `Temps cleaner v2.bat`
2. Select **"Run as administrator"**
3. Choose your desired option from the main menu

![Main Menu](screenshoots/Screenshot-1.jpg)

### Step-by-Step Usage

#### 1. System Cleanup
- Select option `[1]` from the main menu
- Review what will be cleaned
- Confirm with `Y` to proceed
- Wait for the cleanup process to complete
- Review the summary of cleaned locations

![System Cleanup Process](screenshoots/Screenshot-2.jpg)

#### 2. System Information
- Select option `[2]` from the main menu
- View disk space usage for all drives
- Check system specifications (RAM, CPU, OS)
- Press any key to return to main menu

#### 3. Network Tools
- Select option `[3]` from the main menu
- Choose from available network utilities:
  - `[1]` - Show IP configuration
  - `[2]` - Test internet connectivity
  - `[3]` - Flush DNS cache
  - `[4]` - Return to main menu

## 🔧 What Gets Cleaned

| Category | Location | Description |
|----------|----------|-------------|
| **User Temp** | `%TEMP%` | User-specific temporary files |
| **System Temp** | `C:\Windows\Temp` | System temporary files |
| **Prefetch** | `C:\Windows\Prefetch` | Boot optimization files |
| **Chrome Cache** | `%LocalAppData%\Google\Chrome\User Data\Default\Cache` | Browser cache and code cache |
| **Firefox Cache** | `%LocalAppData%\Mozilla\Firefox\Profiles\*\cache2` | Browser cache files |
| **Edge Cache** | `%LocalAppData%\Microsoft\Edge\User Data\Default\Cache` | Browser cache and code cache |
| **Recycle Bin** | System-wide | Empties all recycle bins |
| **Windows Update** | `C:\Windows\SoftwareDistribution\Download` | Downloaded update files |
| **System Logs** | `C:\Windows\Logs\CBS` | Component-based servicing logs |

## 📊 Expected Results

After running the cleanup:
- **Faster system performance** - Reduced disk I/O from temp files
- **More free disk space** - Typically 100MB to several GB freed
- **Improved boot times** - Cleaner prefetch and temp directories
- **Better browser performance** - Fresh cache starts

## 🛡️ Safety Features

- **Protected file detection**: Automatically skips system-critical files
- **In-use file protection**: Won't delete files currently being used
- **Error handling**: Graceful handling of permission issues
- **Progress tracking**: Shows cleanup status for each operation
- **Summary report**: Displays what was successfully cleaned

## 🔍 Troubleshooting

### Common Issues

**"Access Denied" errors:**
- Ensure you're running as Administrator
- Some files are protected by Windows (normal behavior)

**Browser cache not cleaned:**
- Close all browser windows before running
- Some browsers may have additional cache locations

**Prefetch files not deleted:**
- These are protected by Windows Defender
- Partial cleaning is normal and sufficient

### If Something Goes Wrong

1. **Restart your computer** - This will restore normal operation
2. **Check Windows Update** - May need to re-download updates
3. **Clear browser data manually** - If automatic cleaning failed

## 📝 Technical Details

- **Script Type**: Windows Batch (.bat)
- **Compatibility**: Windows 10/11, Windows 8.1
- **Dependencies**: Built-in Windows commands only
- **Execution Time**: 1-5 minutes depending on system size
- **Logging**: Minimal console output with progress indicators

## 🤝 Contributing

This tool was created by **@rifkins**. 

To contribute improvements:
1. Test thoroughly on your system
2. Ensure backward compatibility
3. Follow Windows batch script best practices
4. Test with different Windows versions

## 📄 License

This utility is provided as-is for educational and personal use. Use at your own risk.

## ⚡ Performance Tips

- Run cleanup when the system is idle
- Close unnecessary applications before cleanup
- Run weekly for optimal performance
- Combine with regular disk cleanup for best results

---

**Made with ❤️ by @rifkins**

*For Windows system optimization and maintenance* 