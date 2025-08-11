#!/bin/sh

set -eux

find /root/rpmbuild/BUILD -maxdepth 2 -name 'linux*' -type d -exec ln -s {} /opt/amneziawg-linux-kernel-module/src/kernel ";"
make -C /opt/amneziawg-linux-kernel-module/src KERNELRELEASE="$KERNELRELEASE" KERNELDIR="/usr/src/kernels/$KERNELRELEASE"