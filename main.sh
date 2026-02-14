#!/usr/bin/env bash
directory=$1
file_list=()

while IFS= read -r -d '' file; do
  file_list+=("$(stat -c %i:%Y:%s:%n "$file")")
done < <(find "$directory" -type f -print0)

watcher() {
  while true; do

    new_file_list=()
    index=0

    while IFS= read -r -d '' file; do
      new_stat="$(stat -c %i:%Y:%s:%n "$file")"
      if [[ "$new_stat" != "${file_list[$index]}" ]]; then
	echo "$new_stat != ${file_list[$index]}"
      fi
      new_file_list+=("$new_stat")
      ((index++))
    done < <(find "$directory" -type f -print0)
    file_list=("${new_file_list[@]}")

  done
}

watcher
