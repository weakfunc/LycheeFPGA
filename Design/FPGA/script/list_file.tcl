# list_file.tcl - ÐÞÕý°æ±¾

proc list_file { dir ftype } {
    global Fl
    set Fl {}
    list_file1 $dir $ftype
    set fl2 $Fl
    #delete the global variable
    unset Fl
    return $fl2
}

proc list_file1 { dir ftype } {
    if {![file exists $dir] || ![file isdirectory $dir]} {
        return
    }
    global Fl
    set files [glob -nocomplain -- $dir/*]
    foreach fileName $files {
        if {[file isfile $fileName]} {
            if {$ftype=="verilog"} {
                # read verilog file
                set fExt [file extension $fileName]
                if {$fExt==".v" || $fExt==".sv"} {
                    lappend Fl $fileName
                }
            } elseif {$ftype=="vhdl"} {
                # read vhdl file
                set fExt [file extension $fileName]
                if {$fExt==".vh" || $fExt==".vhd"} {
                    lappend Fl $fileName
                }
            } elseif {$ftype=="ip"} {
                # read ip file
                set fExt [file extension $fileName]
                if {$fExt==".xci"} {
                    lappend Fl $fileName
                }
            } elseif {$ftype=="bda"} {
                # read BD file
                set fExt [file extension $fileName]
                if {$fExt==".bda"} {
                    lappend Fl $fileName
                }
            } elseif {$ftype=="xdc"} {
                set fExt [file extension $fileName]
                if {$fExt==".xdc"} {
                    lappend Fl $fileName
                }
            }
        } elseif {[file isdirectory $fileName]} {
            list_file1 $fileName $ftype
        }
    }
}