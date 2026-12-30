#!/bin/bash
sudo -v

# Define constants for your EM & environment
# name_original="AddValidationTypes-1.2.2" # Do NOT include the zip file extension
# name_original="redcap-auto-save-value-2.1.0" # Do NOT include the zip file extension
name_original="redcap-em-survey-ui-tweaks-1.2.4" # Do NOT include the zip file extension

web_redcap_modules_dir="/var/www/html/redcap/modules"
# web_redcap_modules_dir="$HOME/Downloads/upgrades/em/modules"
staging_dir="$HOME/Downloads/upgrades/ems"
owner_group="root:apache"      # RHEL web server
# owner_group="root:www-data"      # Ubuntu dev machine

# Rename to fit REDCap expectations
cd $staging_dir
name_new="${name_original//-/_}"             # replace all dashes with underscores
name_new="$(sed -E 's/([A-Z]+)([A-Z][a-z])/\1_\2/g; s/([a-z0-9])([A-Z])/\1_\2/g' <<< "$name_new")"  # split CamelCase words
name_new="${name_new,,}"                     # convert to lowercase
name_new="${name_new%_*}_v${name_new##*_}"   # insert "v" before the version
name_new="${name_new#redcap_}"               # remove "redcap_" prefix if present
name_new="${name_new#red_cap_}"              # remove "red_cap_" prefix if present
name_new="${name_new#em_}"                   # remove "em_" prefix if present
# name_new="manually_entered_name_v1.2.3"    # uncomment this line to set the new name non-programmatically
echo Renaming: ["$name_original"] to ["$name_new"]

# Verify the downloaded zip file exists
if [[ ! -f "${name_original}.zip" ]]; then
  echo "Error: '${name_original}.zip' not found in $(pwd)" >&2
  echo "Terminal session will close in 10 seconds."
  sleep 10
  exit 1
fi

# Unzip the file into a directory.
unzip "${name_original}.zip"

# Rename the directory to fit REDCap expectations.
mv "$name_original" "$name_new"

# Move to the module directory
sudo mv "$name_new" "$web_redcap_modules_dir/$name_new"

# Verify it was moved to the correct location.
cd $web_redcap_modules_dir

# Should see the new directory, as well as the existing one
ls -al

to_module_dir="$web_redcap_modules_dir/$name_new"
echo "$to_module_dir"

# Verify the EM file exists
if [[ ! -d "$to_module_dir" ]]; then
  echo "Error: '$to_module_dir' not found in $(pwd)" >&2
  echo "Terminal session will close in 10 seconds."
  sleep 10
  exit 1
fi

echo "$to_module_dir"

# Set file & directory permissions & ownership
ls -al "$to_module_dir"
find "$to_module_dir" -type d -exec chmod 750 {} + # 750 - Directories: owner read/write/execute, group read/execute, others no access
find "$to_module_dir" -type f -exec chmod 644 {} + # 644 - Files: owner read/write, group/others read only
sudo chown -R -- "$owner_group" "$to_module_dir"

sudo ls -al "$to_module_dir"

# For SELinux context, typical on RHEL
sudo chcon -u system_u -t httpd_sys_content_t -R "$to_module_dir"

echo "Successful installation of [$name_new]"
# Clean up on dev machine:
# sudo rm -rf "$to_module_dir"
