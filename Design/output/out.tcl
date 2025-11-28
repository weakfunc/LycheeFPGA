set TopName top

set output_base     E:/Desktop/LycheeFPGA/Design/output
set impl_path       E:/Desktop/LycheeFPGA/Design/FPGA/proj/prj.runs/impl_1

set timestamp [clock format [clock seconds] -format "%Y-%m-%d_%H-%M-%S"]
set output_dir [file join $output_base "$timestamp"]
file mkdir $output_dir

file copy -force [file join $impl_path/$TopName.bit] $output_dir/
file copy -force [file join $impl_path/$TopName.ltx] $output_dir/
write_hw_platform -fixed -include_bit -force -file $output_base/$timestamp/$TopName.xsa

set readme_file [open [file join $output_dir "README.txt"] w]
puts $readme_file "
vivado 2021.1

dds≤‚ ‘

"
close $readme_file
exec cmd.exe /c start "" $output_dir