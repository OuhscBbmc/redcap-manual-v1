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

# External Module Management {#sec-adminser-em}

**Chapter Leads**: Will Beasley

::: {.callout-warning appearance="simple"}

## Chapter Draft

This chapter is being written currently,
and is available during development in case the preliminary version is helpful to someone.

If you have suggested modifications or additions, please see [How to Contribute](../index.qmd#sec-welcome-contribute) on the book's welcome page.
:::

## Installation/Upgrade {#sec-adminser-em-prep}

The process to install an External Module (EM) is fairly similar to
the process to upgrade.

### Identify an EM to Install or Update

#### Install

The need for an EM typically arises because it provides a solution.
You can find candidates in [Community](https://redcap.vumc.org/community) posts and the
[REDCap Repo of External Modules](https://redcap.vumc.org/consortium/modules/index.php).

#### Update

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

Upgrade the EM code residing on the web server,
so log into the web server.

Decompress the files and
move them to the appropriate REDCap folder
where they are visible and available to users.

On a Linux distribution like RHEL, the code is:

```bash
{{< include em-upgrade.sh >}}
```

### Select Version in Control Center

In the "External Modules - Module Manager" page of the Control Center,
click the green "Enable a module" and find the EM's corresponding entry.

New entries will say "(Not enabled)",
while existing entries to updated will show the version like "(Current version: v2.0.1)".
Choose the most recent version from the dropdown,
then click the green "Enable" button (visible for new EMs) or
the green "Change Version" button (visible for existing EMs).

## Troubleshooting

### Naming Problems

::: {.callout-note appearance="simple"}

## Additional Chapter Details

This chapter was last edited in December 2026.
If you have suggested modifications or additions, please see [How to Contribute](../index.qmd#sec-welcome-contribute) on the book's welcome page.
:::
