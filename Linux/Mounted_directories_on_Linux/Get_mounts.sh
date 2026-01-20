#!/bin/bash
mapfile -t path_mnt < <(findmnt -rn -o TARGET -t cifs)
mapfile -t path_remote < <(findmnt -rn -o SOURCE -t cifs)
declare -A mounts; for i in "${!path_mnt[@]}"; do mounts[${path_mnt[$i]}]="${path_remote[$i]}"; done
#output1=$(for i in "${!mounts[@]}"; do printf '{ "%s": "%s" },' "$i" "${mounts[$i]}"; done;)
output1=$(for i in "${!mounts[@]}"; do printf '{ "path_mnt": "%s", "path_remote": "%s" },' "$i" "${mounts[$i]}"; done;)
output2=$(echo "$output1" | sed 's/\\x20/ /g')
json="[${output2%?}]"
unset mounts
echo $json