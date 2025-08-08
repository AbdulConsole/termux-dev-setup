# Termux Dev Setup - Usage Guide

Author: [@abdulconsole](https://github.com/abdulconsole)  
Version: 1.0  

---

## 📌 Overview
**Termux Dev Setup** is a menu-driven script designed to help Termux users quickly install complete development environments for various programming stacks.  
It’s beginner-friendly, lightweight, and requires no prior Linux experience.

---

## 📥 Installing the Script
1. **Update Termux**
    ```bash
    pkg update && pkg upgrade
    ```
2. **Download the script**
    ```bash
    curl -O https://raw.githubusercontent.com/abdulconsole/termux-dev-setup/main/termux-dev-setup.sh
    ```
3. **Make it executable**
    ```bash
    chmod +x termux-dev-setup.sh
    ```
4. **Run the script**
    ```bash
    ./termux-dev-setup.sh
    ```

---

## 🖥 Menu Options

When you run the script, you’ll see:

╔═══════════════════════════════════════════════════════╗ ║     Termux Dev Setup Tool      |   @abdulconsole       ║ ║    Install Dev Stacks Fast     |   v1.0                ║ ╚═══════════════════════════════════════════════════════╝

1. Python Dev


2. Node.js Dev


3. Go Dev


4. Java Dev


5. Web Dev


6. Install All


7. Exit



---

## 📦 Stack Details

| Option | Stack       | Installed Packages |
|--------|------------|--------------------|
| **1**  | Python Dev | `python`, `python-pip` |
| **2**  | Node.js Dev | `nodejs`, `yarn` |
| **3**  | Go Dev     | `golang`, `git` |
| **4**  | Java Dev   | `openjdk-17`, `gradle`, `maven` |
| **5**  | Web Dev    | `apache2`, `php`, `mariadb` |
| **6**  | All Stacks | Installs everything above |

---

## 🛠 Example Usage

**Install Node.js Development Stack:**
```bash
./termux-dev-setup.sh
# Select option 2 from the menu

Install All Stacks:

./termux-dev-setup.sh
# Select option 6


---

❓ Troubleshooting

Error: “This script must be run in Termux.”
→ Make sure you are inside the Termux app on Android, not a desktop terminal.

Slow Downloads
→ Change to a faster Termux mirror:

termux-change-repo

Permission Denied
→ Ensure the script is executable:

chmod +x termux-dev-setup.sh



---

💡 Tips

Always run pkg update && pkg upgrade before using the script.

You can re-run the script anytime to add more stacks later.

Great for hackathons, learning environments, and mobile coding setups.


