#!/bin/bash
#
# Copyright (C) 2026 Intel Corporation
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

PKG_NAME="$1"
KERNEL_VER="$2"
CONF_FILE="/etc/dracut.conf.d/ipu-omit.conf"

[ -f "$CONF_FILE" ] || exit 0

# Matches both "name/ver, kernel, arch: installed" and "name, ver, kernel, arch: installed".
if [ -n "$PKG_NAME" ] &&
   dkms status -m "$PKG_NAME" 2>/dev/null | grep ': installed'; then
	echo "post_remove: $PKG_NAME still installed for another kernel, keeping $CONF_FILE"
	exit 0
fi

rm -f "$CONF_FILE" || exit 1
echo "post_remove: removed $CONF_FILE"
