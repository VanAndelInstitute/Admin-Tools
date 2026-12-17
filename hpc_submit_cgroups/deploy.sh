#!/bin/bash

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
cd -- "$script_dir"
cp -a user-0.slice.d /etc/systemd/system
cp -a user-.slice.d /etc/systemd/system
cp -a logind.conf.d /etc/systemd
sudo systemctl unmask systemd-logind.service
sudo systemctl enable --now systemd-logind.service


