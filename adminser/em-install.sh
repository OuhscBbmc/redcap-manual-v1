#!/bin/bash
# sudo -v # might be necessary for Ubuntu

( # The parentheses keep a failure from closing your terminal session
set -euo pipefail # Stop at the first error

# Define constants for your EM & environment
name_original="AddValidationTypes-1.2.2"           # Do NOT include the zip file extension
# name_original="redcap-auto-save-value-2.1.0"     # A second example name
# name_original="redcap-em-survey-ui-tweaks-1.2.4" # A third example name
web_redcap_modules_dir="/var/www/html/redcap/modules"
staging_dir="$HOME/Downloads/upgrades/ems"
owner_group="root:apache"      # RHEL
# owner_group="root:www-data"  # Ubuntu

# Rename directory to fit REDCap expectations
cd "$staging_dir"
name_new="${name_original//-/_}"             # replace all dashes with underscores
name_new="$(sed -E 's/([A-Z]+)([A-Z][a-z])/\1_\2/g; s/([a-z0-9])([A-Z])/\1_\2/g' <<< "$name_new")"  # split CamelCase words
name_new="${name_new,,}"                     # convert to lowercase
name_version="${name_new##*_}"               # extract the version
name_new="${name_new%_*}_v${name_version#v}" # insert "v" before the version, if missing
name_new="${name_new#redcap_}"               # remove "redcap_" prefix if present
name_new="${name_new#red_cap_}"              # remove "red_cap_" prefix if present
name_new="${name_new#em_}"                   # remove "em_" prefix if present
# name_new="manually_entered_name_v1.2.3"    # uncomment this line to set the new name non-programmatically
echo Renaming: ["$name_original"] to ["$name_new"]

to_module_dir="$web_redcap_modules_dir/$name_new"

# Verify the downloaded zip file exists
if [[ ! -f "${name_original}.zip" ]]; then
  echo "Error: '${name_original}.zip' not found in $(pwd)" >&2
  exit 1
fi

# Verify this version isn't already installed
if sudo test -e "$to_module_dir"; then
  echo "Error: '$to_module_dir' already exists" >&2
  exit 1
fi

# Unzip the file into a directory.
unzip "${name_original}.zip"

# Rename the directory to fit REDCap expectations.
mv -T "$name_original" "$name_new" # -T prevents nesting inside an existing directory

# Set file & directory permissions & ownership, before the module is live
find "$name_new" -type d -exec chmod 750 {} + # 750 - Directories: owner read/write/execute, group read/execute, others no access
find "$name_new" -type f -exec chmod 644 {} + # 644 - Files: owner read/write, group/others read only
sudo chown -R -- "$owner_group" "$name_new"

# Move to the module directory
sudo mv -T "$name_new" "$to_module_dir"

# Set the SELinux context, if enabled (typical on RHEL)
if command -v selinuxenabled > /dev/null && selinuxenabled; then
  sudo chcon -R -u system_u -t httpd_sys_content_t "$to_module_dir"
fi

# Should see the new directory, as well as any existing ones
sudo ls -al "$web_redcap_modules_dir"
sudo ls -al "$to_module_dir"

echo "Successful installation of [$name_new]"
)
