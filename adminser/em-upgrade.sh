#!/bin/bash

# Define constants for your EM & environment
name_original="AddValidationTypes-1.2.2" # Do NOT include the zip file extension
# web_redcap_modules_dir="/var/www/html/modules"
web_redcap_modules_dir="$HOME/Downloads/upgrades/em/modules"
staging_dir="$HOME/Downloads/upgrades/em"

# Rename to fit REDCap expectations
cd $staging_dir
name_new="${name_original//-/_}"                 # replace all dashes with underscores
name_new="$(sed -E 's/([A-Z]+)([A-Z][a-z])/\1_\2/g; s/([a-z0-9])([A-Z])/\1_\2/g' <<< "$name_new")"  # split CamelCase words
name_new="${name_new,,}"                     # convert to lowercase
name_new="${name_new%_*}_v${name_new##*_}"   # insert "v" before the version
echo Renaming: ["$name_original"] to ["$name_new"]

# Verify the file exists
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
sudo mv "$name_new" $web_redcap_modules_dir/"$name_new"

# Verify it was moved to the correct location.
# cd /var/www/html/redcap/modules
cd $web_redcap_modules_dir

# Should see the new directory, as well as the existing one
ls -a


to_module_dir="$web_redcap_modules_dir/$name_new"
