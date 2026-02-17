#!/bin/sh

filename=$(sqlite3 "$HOME/Library/Application Support/Code/User/globalStorage/state.vscdb" "
select replace(json_extract(e.value,'$.fileUri'),'file://','')
from ItemTable i, json_each(json_extract(i.value,'$.entries')) e
where i.key='history.recentlyOpenedPathsList'
  and json_extract(e.value,'$.fileUri') glob '*.[cp][py]*'
limit 1;
")
scripts_dir=/Users/cadenz./VisualStudioProjects/Olympiads/scripts

extension="${filename##*.}"

if [ "$extension" = "py" ]; then
    ./.venv/bin/python "$filename" < input.txt
elif [ "$extension" = "cpp" ]; then
    /bin/sh "$scripts_dir/run_cpp.sh" "$filename"
fi

echo "\033[1;31mend\033[0m"
