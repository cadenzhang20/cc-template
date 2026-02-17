#!/bin/sh

last_py_path=$(sqlite3 "$HOME/Library/Application Support/Code/User/globalStorage/state.vscdb" "
with data(value) as (
  select json_extract(value,'$.entries')
  from ItemTable
  where key='history.recentlyOpenedPathsList'
)
select replace(json_extract(json_each.value,'$.fileUri'),'file://','')
from data, json_each(data.value)
where json_extract(json_each.value,'$.fileUri') like 'file://%.py'
limit 1;
")

$1 $last_py_path < input.txt