# 🚀 User Utility Tool (CLI)

A secure, modular, and production-style Linux User Management CLI built with **Bash**.

This tool provides an interactive terminal interface to simplify system user administration while maintaining safety, validation, and clean architecture principles.

---

## 📌 Overview

**User Utility Tool** is a lightweight CLI system designed to manage Linux users efficiently through a structured menu-driven interface.

It abstracts common system administration tasks into a single unified command such as:

* Creating users securely
* Deleting users safely with cleanup
* Listing system users
* Tracking the most recently added user

---

## ✨ Features

### 🔐 Secure Authentication Handling

* Hidden password input using `read -s`
* Password hashing using `openssl` (MD5-based `-1`)
* Prevents plain-text credential exposure

### 🧠 Smart Validation Layer

* Username existence check using regex:

  ```bash
  grep -w "^$username" /etc/passwd
  ```
* Prevents duplicate user creation and invalid operations

### ⚙️ Automated User Lifecycle Management

* Create users with home directories:

  ```bash
  useradd -m -d /home/username
  ```
* Fully remove users with cleanup:

  ```bash
  userdel -r username
  ```

### 📊 System User Auditing

* Lists only real users (UID ≥ 1000):

  ```bash
  awk -F: '$3 >= 1000' /etc/passwd
  ```
* Safe filtering of system accounts

### 🧩 Clean Modular Design

* Separation of concerns:

  * UI Layer (main.sh)
  * Logic Layer (user_functions.sh)

---

## 📁 Project Architecture

```
/opt/user-utility/
├── main.sh              # Entry point (Interactive CLI Menu)
└── user_functions.sh    # Core backend logic (User operations)
```

---

## ⚡ Installation

### 1. Clone / Deploy Project

```bash
sudo mkdir -p /opt/user-utility
```

Place files inside `/opt/user-utility`

---

### 2. Grant Execution Permissions

```bash
sudo chmod +x /opt/user-utility/main.sh
sudo chmod +x /opt/user-utility/user_functions.sh
```

---

### 3. Create Global CLI Command

```bash
sudo ln -s /opt/user-utility/main.sh /usr/local/bin/user-util
```

---

### 4. Run From Anywhere

```bash
sudo user-util
```

---

## 🖥️ Interface Preview

```
============================
   USER UTILITY TOOL
============================
1) Add User
2) Delete User
3) List Users
4) Last User Added
5) Exit
Enter choice:
```

---

## ⚙️ Functional Breakdown

| Function    | Method                     | Description                           |
| ----------- | -------------------------- | ------------------------------------- |
| Add User    | `useradd + openssl + grep` | Creates user securely with validation |
| Delete User | `userdel -r`               | Fully removes user and home directory |
| List Users  | `awk -F:`                  | Filters human users (UID ≥ 1000)      |
| Last User   | `tail -n 1`                | Retrieves latest created user         |

---

## 🛡️ Security Notes

* Requires `sudo` privileges
* Directly interacts with:

  * `/etc/passwd`
  * `/etc/shadow`
* Designed for Linux/Unix environments only

---

## 📦 Requirements

* Linux OS (Ubuntu / Debian / CentOS)
* Bash v4+
* `openssl` (pre-installed on most systems)

---

## 🎯 Why This Project Matters

This project demonstrates:

* Linux System Administration skills
* Bash scripting proficiency
* Security-aware CLI design
* Modular software architecture
* Real-world DevOps-style tooling

---

## 👨‍💻 Author

seifkhaled

---

## ⭐ Future Improvements

* Add logging system (`/var/log/user-util.log`)
* Add role-based user management
* Export users report to CSV
* Add colorized CLI (tput / ANSI)
* Add systemd service mode
