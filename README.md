# SyncBackup

Schedules periodic sync of specified folders to a local backup directory.

## Reason

I created this project because I have a bad habit of using `Shift+Delete`, which permanently deletes files instead of sending them to the Recycle Bin. While I use git, cloud storage, and recovery tools like Recuva, there are a few systems at my workplace where these solutions aren't available. This backup utility is very helpful in such cases, providing an extra layer of protection against accidental deletion. It also helps protect my important files from deletion by others, ensuring there is always a backup available. Additionally, it is useful in situations like power failures, where files might be lost unexpectedly.

## Features

-   **Automated Sync:** Backs up files/folders listed in `SOURCES.txt` to a local `BACKUP` directory with complete directory tree ignoring files/folders listed in `IGNORE.txt`.
-   **Rotating Logs:** Keeps the last 5 sync logs for troubleshooting.
-   **Scheduling:** Easily schedule or unschedule the backup task to run every 15 minutes.
-   **Notifications:** Persistent popup messages for errors and status.
-   **Silent Operation:** Sync runs hidden in the background.

## Files

-   `sync.bat` — Main backup script.
-   `sync_silent.vbs` — Runs the backup script silently.
-   `schedule.bat` — Schedules the backup task via Windows Task Scheduler.
-   `deschedule.bat` — Removes the scheduled backup task.
-   `msgbox.vbs` — Displays persistent popup notifications.
-   `assoc_vbs.bat` — Ensures `.vbs` files open with Windows Script Host.
-   `SOURCES.txt` — List of files/folders to back up (one per line, `absolute path`).
-   `IGNORE.txt` — List of files/folders to back up (one per line, `can be pattern`).

## Usage

1. **Configure Sources and Ignore:**  
   Create `SOURCES.txt` with full paths to files/folders you want to back up and create `IGNORE.txt` with patterns of files/folders to ignore.

2. **Set VBS Association (Optional):**  
   Run `assoc_vbs.bat` as administrator if `.vbs` files do not open correctly.

3. **Schedule Backup:**  
   Run `schedule.bat` to schedule the backup every 15 minutes.

4. **Unschedule Backup:**  
   Run `deschedule.bat` to remove the scheduled backup task.

## Requirements

-   Windows OS
    -   Personally tested and used on `Windows 7 32-bit` as the PCs I actively work on nowadays have this OS only so I might update the scripts later if I need this to adapt to other OS as well.
-   Administrative privileges for scheduling tasks and file associations.

## Notes

-   Backups are stored in the `BACKUP` folder next to the scripts.
-   Logs are saved as `sync_*.log` files.
-   Errors and status messages appear as persistent popups.
