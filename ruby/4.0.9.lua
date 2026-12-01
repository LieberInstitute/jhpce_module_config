-- -*- lua -*-
-- vim:ft=lua:et:ts=4

help([[
This module loads ruby version 4.0.9.
]])

whatis("ruby")

if not string.match(os.getenv("HOSTNAME"),"compute") and not  string.match(os.getenv("HOSTNAME"),"transfer") then  
    LmodError("\
This package can only be loaded on a compute or transfer node. Please use srun to connect to a valid compute or transfer node.")
end

LmodMessage("Loading LIBD SLURM module for ruby/4.0.9")
prepend_path("PATH", "/jhpce/shared/libd/core/ruby/4.0.9/rubyinstall/bin")
prepend_path("MANPATH","/jhpce/shared/libd/core/ruby/4.0.9/rubyinstall/share/man/man1")

