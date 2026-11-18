# Restore Old Right-Click Context Menu in Windows 11

Starting with Windows 11, the context menu in the File Explorer has been refreshed to a more compact and modern design. However, this new context menu displays fewer items compared to the legacy context menu. This guide discusses how to restore the legacy context menu in Windows 11, allowing it to show up by default.

![image](https://github.com/user-attachments/assets/5f370f86-6b66-4a58-ad56-317f3f5e5a50)

> **Update (Nov 2026):** On newer Windows 11 builds (for example after KB5132061, build 26200.9974) the original registry key alone is no longer enough. A **second key** is now needed, and both are included below and in the script. Thanks to everyone who reported and solved this in [Issue #2](../../issues/2). This is an unofficial tweak and a future Windows update may break it again.

You can still access the legacy right-click context menu by clicking "Show more options" at the end of the list or by pressing **Shift + F10** (or by holding **Shift** while right-clicking). If you want the legacy menu to appear by default, you'll need to add the registry entries detailed below.

![image](https://github.com/user-attachments/assets/08888924-3042-4f60-a03b-2230871f537f)

## Steps to Restore the Old Context Menu

### Option 1: Manual Method

1. **Right-click the Start button** and choose **Windows Terminal** (or **Windows PowerShell**).

2. **Copy the commands below**, paste them into the Windows Terminal window, and press **Enter**:

   ```bash
   reg.exe add "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /f /ve
   reg.exe add "HKCU\Software\Classes\CLSID\{51668040-5e31-4023-bbe3-149163bd80f1}\InprocServer32" /f /ve
   ```

3. **Restart File Explorer** or your computer for the changes to take effect.

4. You should now see the legacy right-click context menu by default.

![image](https://github.com/user-attachments/assets/f3fa8d5d-0938-49fe-84c6-492457ef2890)

### Option 2: Using the Script

For a quicker and easier method, you can use the provided script to restore the legacy context menu automatically.

1. **Download the script** from the repository.

2. **Run the script** by double-clicking it. Administrator rights are normally not needed because the keys are under `HKCU` (your own user). If the script reports an error, try right-clicking it and selecting "Run as administrator".

3. The script will automatically add the necessary registry entries and prompt you to restart File Explorer.

   ![image](https://github.com/user-attachments/assets/ba46f726-a1aa-4772-9bf4-92fc5bf0d710)

   **To restart File Explorer:**
   - Open **Task Manager** (`Ctrl+Shift+Esc`).
   - Find **Windows Explorer** in the list of processes.
   - Right-click on **Windows Explorer** and select **Restart**.

## Restoring Modern Context Menus

To undo this change, open a Terminal window and execute the following commands:

```bash
reg.exe delete "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}" /f
reg.exe delete "HKCU\Software\Classes\CLSID\{51668040-5e31-4023-bbe3-149163bd80f1}" /f
```

**Restart File Explorer** or your computer for the changes to take effect. If a command says the key cannot be found, it is already removed and you can ignore it.

## Notes

- Newer Windows 11 builds also have a settings page: **Settings > Personalization > Context menu**, where you can customize the items shown (it appears gradually after the update).
- If something does not work, tell us your Windows build number in an issue so we can document which builds are supported.
