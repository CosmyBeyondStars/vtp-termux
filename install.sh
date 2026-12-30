#!/data/data/com.termux/files/usr/bin/bash
CUR_DIR=${PWD}
PROC_N=$(nproc)

BRANCH_VERSION="Plasma/6.8"

LIBEXEC_DIR="$PREFIX/libexec"

mkdir -p repos
mkdir -p manifest
cd repos

# libplasma last
git clone --depth=1 https://gitgud.io/aeroshell/libplasma.git libplasma
cd libplasma
git pull
git checkout $BRANCH_VERSION
git apply "$CUR_DIR/patches/libplasma.patch"
mkdir -p build
cd build
cmake .. -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_INSTALL_PREFIX=$PREFIX || exit 1
make -j $PROC_N || exit 1
make install || exit 1
cp ./install_manifest.txt "$CUR_DIR/manifest/libplasma_install_manifest.txt"
cd "$CUR_DIR/repos"

# SMOD
git clone https://gitgud.io/aeroshell/smod.git smod
cd smod
git pull
git checkout $BRANCH_VERSION
mkdir -p build
cd build
cmake .. -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_INSTALL_PREFIX=$PREFIX || exit 1
make -j $PROC_N || exit 1
make install || exit 1
cp ./install_manifest.txt "$CUR_DIR/manifest/smod_install_manifest.txt"
cd "$CUR_DIR/repos"

# Aeroshell Workspace
git clone https://gitgud.io/aeroshell/aeroshell-workspace.git aeroshell-workspace
cd aeroshell-workspace
git pull
git checkout $BRANCH_VERSION
git apply "$CUR_DIR/patches/workspace.patch"
mkdir -p build
cd build
cmake .. -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_INSTALL_PREFIX=$PREFIX || exit 1
make -j $PROC_N || exit 1
make install || exit 1
update-mime-database "$PREFIX/local/share/mime"
cp ./install_manifest.txt "$CUR_DIR/manifest/aeroshell-workspace_install_manifest.txt"
cd "$CUR_DIR/repos"

# Aeroshell KWin
git clone https://gitgud.io/aeroshell/aeroshell-kwin-components.git aeroshell-kwin-components
cd aeroshell-kwin-components
git pull
git checkout $BRANCH_VERSION
git apply "$CUR_DIR/patches/kwin.patch"
mkdir -p build
cd build
cmake .. -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_INSTALL_PREFIX=$PREFIX -DKWIN_BUILD_WAYLAND=ON || exit 1
make -j $PROC_N || exit 1
make install || exit 1
cp ./install_manifest.txt "$CUR_DIR/manifest/aeroshell-kwin-components_install_manifest.txt"
cd "$CUR_DIR/repos"

# Vistathemeplasma icons
git clone https://gitgud.io/aeroshell/vtp/vistathemeplasma-icons vistathemeplasma-icons
cd vistathemeplasma-icons
git pull
mkdir -p build
cd build
cmake .. -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_INSTALL_PREFIX=$PREFIX || exit 1
make -j $PROC_N || exit 1
make install || exit 1
cp ./install_manifest.txt "$CUR_DIR/manifest/icons_install_manifest.txt"
cd "$CUR_DIR/repos"

# Vistathemeplasma sounds
git clone https://gitgud.io/aeroshell/vtp/vistathemeplasma-sounds vistathemeplasma-sounds
cd vistathemeplasma-sounds
git pull
mkdir -p build
cd build
cmake .. -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_INSTALL_PREFIX=$PREFIX || exit 1
make -j $PROC_N || exit 1
make install || exit 1
cp ./install_manifest.txt "$CUR_DIR/manifest/sounds_install_manifest.txt"
cd "$CUR_DIR/repos"

# WMP Toolbar
git clone https://gitgud.io/catpswin56/wmp-toolbar-plasmoid wmp-toolbar-plasmoid
cd wmp-toolbar-plasmoid
git pull
mkdir -p build
cd build
cmake .. -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_INSTALL_PREFIX=$PREFIX || exit 1
make -j $PROC_N || exit 1
make install || exit 1
cp ./install_manifest.txt "$CUR_DIR/manifest/wmptoolbar_install_manifest.txt"
cd "$CUR_DIR/repos"

# Vistathemeplasma
cd "$CUR_DIR"
mkdir -p build
cd build
cmake .. -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_INSTALL_PREFIX=$PREFIX -DCMAKE_INSTALL_LIBEXECDIR=$LIBEXEC_DIR || exit 1
make -j $PROC_N || exit 1
make install || exit 1
cp ./install_manifest.txt "$CUR_DIR/manifest/vistathemeplasma_install_manifest.txt"
cd "$CUR_DIR/repos"

echo "Done."
