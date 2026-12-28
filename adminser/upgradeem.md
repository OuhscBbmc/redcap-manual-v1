---
abstract: >
  Keep your server's EMs updated with the newest
  features and security fixes.

author:
  - name: Will Beasley
    affiliation: University of Oklahoma Health Campus
    affiliation-url: https://ouhsc.edu/bbmc/
    email: wibeasley@hotmail.com
    orcid: 0000-0002-5613-5006
    attributes:
      corresponding: true

csl: ../assets/csl/apa-7e.csl
---

# Upgrade External Modules {#sec-adminser-upgradeem}

**Chapter Leads**: Will Beasley

::: {.callout-warning appearance="simple"}

## Chapter Draft

This chapter is being written currently,
and is available during development in case the preliminary version is helpful to someone.

If you have suggested modifications or additions, please see [How to Contribute](../index.qmd#sec-welcome-contribute) on the book's welcome page.
:::

## Preparation {#sec-adminser-upgradeem-prep}

### Identify EMs to Update

The Control Center offers two paths to enumerate the EMs that need to be updated.
The first is the Control Center Home.
The second is the "External Modules - Module Manager",
near the bottom of the Control Center's left-hand panel.
Click the red "View Updates" button to expand the list of
EMs that are running old versions.

### Download New Version from GitHub

In the REDCap console entry for the EM, click its gray "Release Notes" button.
This will take you to the EM's latest Release Version on GitHub.
Read the notes and see if anything might require further investigation for your environment.
Download the zip file to the client machine.

### Transfer file

Transfer the zipped file from your client machine to the web server,
using a tool like [WinSCP](https://winscp.net/).
For this scenario, say it's transferred to the "Downloads/upgrades/ems" directory
of the user's home directory.

### Update Web Server

Upgrade the PHP code residing on the web server,
so log into the web server.

Decompress the files and
move them to the appropriate REDCap folder
where they are visible and available to users.

On a Linux distribution like RHEL, the code is:

```bash
# Do NOT include the zip file extension
name_original="AddValidationTypes-1.2.2"
cd ~/Downloads/upgrades/em

name_new="${name_original//-/_}"                 # replace all dashes with underscores
name_new="$(sed -E 's/([A-Z]+)([A-Z][a-z])/\1_\2/g; s/([a-z0-9])([A-Z])/\1_\2/g' <<< "$name_new")"  # split CamelCase words
name_new="${name_new,,}"                    # convert to lowercase
name_new="${name_new%_*}_v${name_new##*_}"   # insert "v" before the version

echo Renaming: ["$name_original"] to ["$name_new"]

# Unzip the file into a directory.
unzip "${name_zip}.zip"

# Rename the directory to fit REDCap expectations.
mv "$name_zip" "$name_em"

# Move to the module directory
sudo mv "$name_em" ~/Downloads/modules/"$name_em"

# Verify it was moved to the correct location.
cd ~/Downloads/modules/
# cd /var/www/html/redcap/modules

# Should see the new directory, as well as the existing one
ls -a
```

::: {.callout-note appearance="simple"}

## Additional Chapter Details

This chapter was last edited in December 2026.
If you have suggested modifications or additions, please see [How to Contribute](../index.qmd#sec-welcome-contribute) on the book's welcome page.
:::
