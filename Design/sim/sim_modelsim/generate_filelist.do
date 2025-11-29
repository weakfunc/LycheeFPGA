set ProjDir             E:/Desktop/LycheeFPGA/Design
set FPGA_sim_scrDir     $ProjDir/sim/sim_src
set ScriptsDir          $ProjDir/sim/sim_modelsim

set outfile             "filelist.f"
set outfile_sv          "filelist_sv.f"
set outfile_IP_xilinx   "filelist_IP_xilinx.f"

set ipDirs_xilinx [list $ProjDir/FPGA/src/ip]

set veriDirs [list $ProjDir/code \
$FPGA_sim_scrDir]

set pathGroups {
    outfile $veriDirs
    outfile_IP_xilinx $ipDirs_xilinx
}

source $ScriptsDir/list_file.tcl

# 清空旧文件
#file delete -force $outfile

# 打开文件写入句柄(追加模式)
set fh [open $outfile "w"]

set fh [open $outfile "w"]
foreach dir $veriDirs {
    foreach file [list_file $dir "verilog"] {
        puts $fh [file join $dir $file]
        flush $fh
    }
}
close $fh

set fh [open $outfile_sv "w"]
foreach dir $FPGA_sim_scrDir {
    foreach file [list_file $dir "sys_veri"] {
        puts $fh [file join $dir $file]
        flush $fh
    }
}
close $fh

# 定义递归函数
proc write_netlists {dir fh} {
    foreach file [glob -nocomplain -directory $dir *] {
        if {[file isdirectory $file]} {
            # 递归子目录
            write_netlists $file $fh
        } elseif {[string match *_netlist.v $file]} {
            puts $fh $file
        }
    }
}

# 开始递归查找
set fh [open $outfile_IP_xilinx "w"]
write_netlists $ipDirs_xilinx $fh

# 关闭文件
close $fh