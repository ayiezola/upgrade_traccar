📦 Traccar Upgrade Script for Ubuntu

This repository contains a simple and reliable Bash script to automatically upgrade Traccar on Ubuntu Server.
It handles stopping the service, backing up configs, downloading the installer, and performing the upgrade safely.

🚀 Features

Stops Traccar service before upgrade

Automatically backs up:

traccar.xml (configuration)

H2 database (database.mv.db)

Downloads the specified Traccar version

Extracts and runs the official installer

Starts Traccar again after upgrade

Clean and easy to use

📁 Files

upgrade_traccar.sh – Main upgrade script
