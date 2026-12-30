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

# External Module Installation {#sec-adminser-eminstall}

**Chapter Leads**: Will Beasley

::: {.callout-warning appearance="simple"}

## Chapter Draft

This chapter is being written currently,
and is available during development in case the preliminary version is helpful to someone.

If you have suggested modifications or additions, please see [How to Contribute](../index.qmd#sec-welcome-contribute) on the book's welcome page.
:::

## Overview

As described in the Control Center's page for External Modules (EMs):

> External Modules are individual packages of software that can be downloaded and installed by a REDCap administrator.
> Modules can extend REDCap's current functionality, and can also provide customizations and enhancements
> for REDCap's existing behavior and appearance at the system level or project level.

This chapter focuses on installing and upgrading an EM.

See the @sec-adminser-eminstall-resources for resources for other important topics, such as
configuring an EM for your institution's risk profile, and
developing a new EM to fit an unmet need.

## Install/Upgrade

The process to install an EM is fairly similar to the process to upgrade,
so they will be covered together.

### Identify an EM to Install or Update

Knowing which EM to install is sometimes easy
(eg, a post on Community provides a straight-forward recommendation that addresses your obstacle),
and sometimes difficult
(eg, you have a problem that you can't quickly find something that solves it).

On the other hand, knowing when to upgrade is easy.
REDCap compares your installed EMs against the [REDCap Repo](https://redcap.vumc.org/consortium/modules/index.php),
and tells you clearly.

#### Install

The need for an EM typically arises because it provides a solution to a problem
not easily handled by the standard REDCap capabilities.
You can find information in [Community](https://redcap.vumc.org/community) posts,
[REDCap Repo of External Modules](https://redcap.vumc.org/consortium/modules/index.php),
as well as the other resources mentioned in @sec-adminser-eminstall-resources.

#### Update

The Control Center displays the EMs that need to be updated in two places.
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

### Install on Web Server

Log into the web server, where the EM code resides.
Then the process involves a handful of steps.

1. Determine the new name for the EM's directory.
1. Decompress the zip file
1. Set permissions and owners for the directory files.
1. Move the files to the appropriate REDCap modules folder
   where it is available to the service like Apache, nginx, or IIS.

On a Linux distribution like RHEL,
the [code](https://github.com/OuhscBbmc/redcap-manual-v1/blob/main/adminser/em-install.sh)
will be something like this,
which includes some precautionary checks along the way:

```bash
{{< include em-install.sh >}}
```

### Enable Version in Control Center

In the "External Modules - Module Manager" page of the Control Center,
click the green "Enable a module" and find the EM's corresponding entry.

This is the first difference (of two) between installing vs upgrading an EM:

When _installing_, the new entry will say "(Not enabled)".
Choose the most recent version from the dropdown,
then click the green "Enable" button.

However when _updating_, the existing entry will show the version like
"(Current version: v2.0.1)".
Choose the most recent version from the dropdown,
the green "Change Version" button.

### Double-check EM is Available

Once installed and enabled, check the "External Modules - Module Manager" page
to make sure the EM is visible, with the correct version specified.

If something happened, it might be easiest to delete the new directory with something like

```bash
sudo rm -rf /var/www/html/redcap/modules/add_validation_types_v1.2.2/
```

then restart this section from the beginning.

## Clean Up

Take time to fight against the proliferation of unused EMs and old EM versions
on your instance.

### EM Lifecycle

Remember that any unused piece of software (REDCap, EM, or otherwise) is both

1. a feature that your team has to continue to support, and
1. a potential security vulnerability whose risk-reward ratio might not be justified.

When you see an EM that's no longer worth the support costs and security risks,
consider the following path.

1. Identify the projects still using the EM,
   by clicking the gray "View Usage" button.
   Note that some project may be merely test projects
   that aren't involved in any research workflow.
1. Identify the admins of those projects
   by then clicking the gray "Export List With Design Rights Users" button.
1. Notify the admins that the EM eventually will be not available.
   Work with them to set a reasonable timeline.
   (Let's say it will take them three weeks to safely adopt another approach.)

1. _Disable_ the EM after three weeks.
1. _Delete_ the EM after another few weeks.

::: {.callout-warning appearance="simple"}

## Delete Immediately if Security Concerns Exist

Feel empowered to abandon this slow transition
if there is reason to suspect the EM presents a security vulnerability.

Consider both (1) the PHP code of the EM, and
(2) any dependent packages used by the EM.
:::

### Disable

If an EM is no longer being used, strongly consider disabling it.

1. In the "External Modules - Module Manager",
   scroll down to the "Modules Currently Available on this System" list
   and find the corresponding entry.
1. Click the gray "Disable" button.

### Delete

To delete the EM:

1. Disable it first, as described in the previous section.
   Otherwise, it will un-delete itself!

1. Check you have the correct folder by

   ```bash
   cd /var/www/html/redcap/modules
   ls
   ```

   As an example, say you want to remove the deprecated "add_validation_types_v1.2.2" EM.

1. Remove the folder with something like

   ```bash
   sudo rm -rf add_validation_types_v1.2.2/
   ```

   If you are concerned about removing it forever[^reinstall-em],
   consider moving it to another directory that's not accessible to the webserver.

   ```bash
   # Assuming the ~/old-ems directory already exists:
   sudo mv add_validation_types_v1.2.2/ ~/old-ems
   ```

   This is our slight preference, because it has permitted a quick recovery when we messed up something,
   like when the directory names don't align.

   [^reinstall-em]:
     This threat is small, because
     as Greg Neils and others have said,
     almost always you can go back to the EM's repository to
     download and install a previous version.

### Delete Old Versions

This is the second difference (of two) between installing vs upgrading an EM:

After an EM has been upgraded and is running stably,
take time to delete old EM versions.
After installing an EM for the first time,
there shouldn't be a previous version to delete.

## Troubleshooting

Here are common snags we have encountered.

### Similar Names between Different EMs

Some obstacles are common enough that different developers have released similar,
but different EMs.
Pay attention to subtle naming differences.

For example, there are currently six hits for "image map"
on the [REDCap Repo of EMs](https://redcap.vumc.org/consortium/modules/index.php).

### EM Name Changed between Versions of the Same EM

Here's another illustration how the names within and between versions of a _the same_ EM aren't canonical.

For example, the name "Custom Imagemap - v1.17"
changed only to "Custom Imagemap - v1.18",
despite the fact their directory names are much more different:
"imagechecks_v1.17" vs "customimagemap_v1.18".
This difference was enough that the convenient upgrade mechanism described above got confused,
and didn't link the two versions to provide a straight-forward upgrade.

A short-term solution is to rename the new version's directory
to match the old version's style.
(In this example, `sudo mv customimagemap_v1.18/ imagechecks_v1.18`).

I'll ask around about a long-term solution.

If the connection between the new EM
and the predecessor EM isn't obvious to you,
here are a few tricks as you poke around.

1. Examine the [REDCap Repo for EMs](https://redcap.vumc.org/consortium/modules/index.php).
   Pay attention particularly to the directory name in parentheses, that follows the EM's name.
   In this example, it reads:

   > Custom Imagemap   (imagechecks_v1.18)

1. A common source of discrepancy is the leading "redcap_" in the name.
   You may need to comment out
   `name_new="${name_new#redcap_}"`,
   and its neighboring lines
   in order to stay consistent.

1. Search the contents of the EMs' files for the developer's name
   with [grep](https://www.geeksforgeeks.org/linux-unix/grep-command-in-unixlinux/)[^grep-options].

   ```bash
   cd /var/www/html/redcap/modules
   sudo grep -ril "vanderschaeghe"

   # Returned four hits:
   # ./customimagemap_v1.18/config.json
   # ./imagechecks_v1.17/config.json
   # ./imagemap_radio_v1.9/config.json
   # ./hidden_by_role_v1.3/config.json
   ```

   [^grep-options]:
     Explanation of `grep` options:
     * `r`: recursively search subdirectories
     * `i`: case-insensitive matching
     * `l`: prints only the filenames with matching content

1. Search the top-level EM directory names for the old and new version numbers.
   (In this case, 1.17 and 1.18).

   ```bash
   cd /var/www/html/redcap/modules
   sudo find . -type d -name '*v1.17*'
   # Returned: ./imagechecks_v1.17
   sudo find . -type d -name '*v1.18*'
   # Returned: ./customimagemap_v1.18
   ```

1. You could search for a word in the EM with
   something like `sudo  grep -ril "image"`.
   Unfortunately in this case, the term "image" is so common
   that hundreds of files are returned.

### Naming Convention Problems

The zip file downloaded from the Releases page of the EM repo
typically doesn't match REDCap's desired naming convention.
The script above tries to standardize the format programmatically in a few ways.

If it doesn't fit your desired name, then uncomment the following line in the script,
and set it to the desired value: `name_new="manually_entered_name_v1.2.3"`

#### Snake Case and "v"

The script above tries to standardize the format programmatically by

1. replacing dashes with underscores,
1. [converting](https://khalilstemmler.com/blogs/camel-case-snake-case-pascal-case/) PascalCase and camelCase to snake_case, and
1. inserting a "v" before the semantic version number,
   if it's missing.

If you need to manually specify the eventual name,
just directly set the value of `name_new`
before the line that starts with `echo Renaming`.

#### Removing Leading "redcap" in Name

The script also standardizes the name programmatically by removing "redcap_"
from the beginning of the name.
(As well as variations that started like "REDCap_" or "redcap_em_")
This prefix won't cause an error (like dashes will cause an error).
But it seems like a lot of EMs start with "redcap" in the name on the GitHub releases page,
but drop it from the directory name.
This script tries to keep the process more consistent.

Note that this eventual directory name is _not_ what is seen in the REDCap Control Center.
That name is controlled by the `name` entry in its config.json file,
which is found in the root directory of each EM.

{Can someone please double-check this section especially?}

### Double-checking

#### New EM isn't Visible in the "Available Modules" Popout

This is actually fine.
EMs appear here only if they're installed by not enabled,
or if they're installed with another (newer or older) version visible in
`.../redcap/modules/`.

If this is your first time installing the EM,
or you've deleted the older versions, it _shouldn't_ appear
when you click the green "Enable a Module" button.

## Next Steps

This approach works well for small numbers of EMs.
If you find that you're installing and upgrading so many EMs that it
is consuming a lot of your team's time,
consider using a script like the one Greg Neils
[has advocated](https://redcap.vumc.org/community/post.php?id=217253&comment=281939),
which clones an EM directly from GitHub,
and makes it more efficient to deploy to multiple web servers simultaneously.

## Resources {#sec-adminser-eminstall-resources}

The core of this approach was based on Daniel and Greg's Community posts.
Bas's material discusses many important details not covered here,
such as configuration, developer tools, and system- and project-level module management.
Developers should start with the external-module-framework-docs repo.

1. [REDCap Repo](https://redcap.vumc.org/consortium/modules/index.php) of EMs.

1. [REDCap Community](https://redcap.vumc.org/community/) has several resources, including

   * [EM Group](https://redcap.vumc.org/community/index.php?space=173)
   * [EM Development Corner - Monthly Call](https://redcap.vumc.org/community/post.php?id=250608)
   * [EM _Space_](https://redcap.vumc.org/community/index.php?space=93)
   * Many _Topics_ such as
     [external modules](https://redcap.vumc.org/community/index.php?&topic=25866),
     [external module development](https://redcap.vumc.org/community/index.php?&topic=71372), and
     [external module framework](https://redcap.vumc.org/community/index.php?topic=126561)

1. [Daniel Laxar](https://dhps.lbg.ac.at/team/daniel-laxar/?lang=en)'s Community post [217253](https://redcap.vumc.org/community/post.php?id=217253)

1. [Greg Neils](https://www.linkedin.com/in/greg-neils/)'s script [attached](https://redcap.vumc.org/community/post.php?id=217253&comment=281939) in a comment of
   Community post [217253](https://redcap.vumc.org/community/post.php?id=217253).

1. The [External Modules Overview and Manager](https://bdeveer.github.io/REDCap_KB_RAG/RC-EM-01_External-Modules-Overview-and-Manager/)
   Chapter of
   [REDCap Knowledge Base](https://bdeveer.github.io/REDCap_KB_RAG/) by Bas de Veer.

1. Chapter 24 of [The REDCap Handbook](https://basdeveer.com/) by Bas de Veer.

1. [external-module-framework-docs](https://github.com/vanderbilt-redcap/external-module-framework-docs/) repo, maintained by Vanderbilt.

::: {.callout-note appearance="simple"}

## Additional Chapter Details

This chapter was last edited in December 2026.
If you have suggested modifications or additions, please see [How to Contribute](../index.qmd#sec-welcome-contribute) on the book's welcome page.
:::
