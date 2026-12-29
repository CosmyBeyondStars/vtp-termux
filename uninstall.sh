#!/data/data/com.termux/files/usr/bin/bash

CUR_DIR=${PWD}

BUILD_FILES=(
        "repos/aeroshell-kwin-components/build"
        "repos/aeroshell-workspace/build"
        "repos/vistathemeplasma-icons/build"
        "repos/vistathemeplasma-sounds/build"
        "repos/smod/build"
        "build"
)

function uninstall_cmake_component {
    if [ ! -f "$CUR_DIR/$1/install_manifest.txt" ]; then
        echo -e "File install_manifest.txt in $CUR_DIR/$1 was not found."
        echo -e "If this component was already removed from the system, you can ignore this message.\n"
        echo -e "Otherwise, to generate this file, run install.sh as detailed in the install guide of this repo."
        echo -e "Afterwards, re-run this script."
    else
        cd "$CUR_DIR/$1"
        BUILD_TOOL=make
        if [ -f "build.ninja" ]; then
            BUILD_TOOL=ninja
        fi
        $BUILD_TOOL uninstall
        echo -e "Done."
        cd "$CUR_DIR"
    fi
}

for path in ${BUILD_FILES[@]}; do
    uninstall_cmake_component "$path"
done

kwriteconfig6 --file "~/.config/vistathemeplasmarc" --group OOTB --key wizardRun --type bool false

echo "Done. To complete the uninstallation, reinstall KDE Plasma's 'libplasma' package."
