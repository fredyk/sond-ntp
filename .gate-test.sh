#!/bin/sh
# Runs the suite inside the CI container with the Sond toolchain copied under .tools.
export HOME=/w/.tools/home PATH=/w/.tools/home/.local/bin:$PATH
cd /w && sond test sond-ntp_test.snd 2>&1 | tail -40
