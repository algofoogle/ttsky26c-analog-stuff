#!/usr/bin/bash

TARGET="tt_um_algofoogle_ttsky26c_analog.mag"
if [ -e "$TARGET" ]; then
    echo "$TARGET already exists"
else

    magic -dnull -noconsole -rcfile magicrc magic_init_project_anton.tcl
fi

