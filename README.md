# Lineage buildscripts
========================

First I recommend checking the official LineageOS wiki instructions for building for zippo here to see what are the dependencies and how to install them
https://wiki.lineageos.org/devices/zippo/build

Also please note that repopick.sh isn't always updated. Please check LineageOS Gerrit in case there is changes to repopick topics.

Starting from zero:
---------
    # cd into your ROM's folder (IE, from scratch I would mkdir -p ~/android/lineage-22.1 && cd ~/android/lineage-22.1)
    repo init -u https://github.com/LineageOS/android.git -b lineage-22.1 --git-lfs
    mkdir -p .repo/local_manifests
    curl https://raw.githubusercontent.com/lenovo-sm8150/local_manifests/lineage-22.1/lenovo.xml > .repo/local_manifests/lenovo.xml
    repo sync

If you've already synced Lineage-Sources:
----------
    # cd into your ROM's folder
    mkdir -p .repo/local_manifests
    curl https://raw.githubusercontent.com/lenovo-sm8150/local_manifests/lineage-22.1/lenovo.xml > .repo/local_manifests/lenovo.xml
    repo sync

Building
----------
    # cd into your ROM's folder
    curl https://raw.githubusercontent.com/lenovo-sm8150/local_manifests/lineage-22.1/heart_clean_build.sh > heart_clean_build.sh
    curl https://raw.githubusercontent.com/lenovo-sm8150/local_manifests/lineage-22.1/heart_dirty_build.sh > heart_dirty_build.sh
    curl https://raw.githubusercontent.com/lenovo-sm8150/local_manifests/lineage-22.1/zippo_clean_build.sh > zippo_clean_build.sh
    curl https://raw.githubusercontent.com/lenovo-sm8150/local_manifests/lineage-22.1/zippo_dirty_build.sh > zippo_dirty_build.sh
    ./heart_clean_build.sh // for heart clean builds
    ./heart_dirty_build.sh // for heart dirty builds
    ./zippo_clean_build.sh // for zippo clean builds
    ./zippo_dirty_build.sh // for zippo dirty builds

I made these modified scripts for convenience plus logs terminal output to files for easy scrolling later in your favorite text editor.
