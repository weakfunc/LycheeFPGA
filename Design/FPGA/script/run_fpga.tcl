start_gui

set device xc7z020
set package clg400
set speed -2
set part $device$package$speed

set ProjName prj

set ProjDir         E:/Desktop/LycheeFPGA/Design
set VivadoProjDir   $ProjDir/FPGA/proj
set RTLscrDir       $ProjDir/code
set FPGAsrcDir      $ProjDir/FPGA/src
set BitOutDir       $VivadoProjDir/$ProjName.runs/impl_1
set OutBundleDir    $ProjDir/output
set ScriptsDir      $ProjDir/FPGA/script


set systemTime [clock seconds]
set time [clock format $systemTime -format "%y-%m-%d_%H-%M-%S"]
set_param general.maxThreads 12

create_project -force $ProjName $VivadoProjDir -part $part

source $ScriptsDir/list_file.tcl
#add files
set verilog_files1 [list_file $RTLscrDir "verilog"]
if {[llength $verilog_files1] > 0} {
    add_files $verilog_files1
}
set verilog_files2 [list_file $FPGAsrcDir/src "verilog"]
if {[llength $verilog_files2] > 0} {
    add_files $verilog_files2
}
set verilog_files3 [list_file $FPGAsrcDir/src "vhdl"]
if {[llength $verilog_files3] > 0} {
    add_files $verilog_files3
}
set verilog_files4 [list_file $FPGAsrcDir/ip "ip"]
if {[llength $verilog_files4] > 0} {
    add_files $verilog_files4
}
set bd_tcl_file "$FPGAsrcDir/bd/mcu_design/hw_handoff/mcu_design_bd.tcl"
if {[file exists $bd_tcl_file]} {
    source $bd_tcl_file
} 
set verilog_files5 [list_file $FPGAsrcDir/bd/mcu_design/ip "ip"]
if {[llength $verilog_files5] > 0} {
    read_ip $verilog_files5
}
set verilog_files6 [list_file $FPGAsrcDir/bd/mcu_design/hdl "verilog"]
if {[llength $verilog_files6] > 0} {
    add_files $verilog_files6
}

add_files -fileset constrs_1 $FPGAsrcDir/xdc/timing.xdc
add_files -fileset constrs_1 $FPGAsrcDir/xdc/pin.xdc
