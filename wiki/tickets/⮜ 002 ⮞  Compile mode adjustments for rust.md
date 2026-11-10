---
created: 2026-11-19T11:28
finished: 
---
#ticket/open

> The plugin is trash, I should build my own, it breaks at all

## Tasks

## Description
-> I adjusted the table in `<plugndir>/../error/init.lua`
-> Removed everything else, added rust, because gnu becomes priority 
   every time apparently, no matter the order
=> This is just a workaround, not a solution, it will break as soon as i 
   use it for c projects again, but maybe i can add something to override 
   the config variable in such cases?

*The problem*
- The matcher always chooses *gnu* instead of rust, for the rust output file
    -> So the jump never works


**Perf**
- For whatever reason `_parse_errors(..)` is called multiple times for one 
  buffer, no wonder it is that laggy
