export CROSS_COMPILE=/src/compiler/bin/aarch64-linux-android-
export ARCH=arm64 && export SUBARCH=arm64
make clean
make mrproper
make neostra8163_tb_m_defconfig
make -j$(nproc --all) > output.log&
tail -f output.log
