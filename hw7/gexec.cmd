# project name
name hw7
# execution graph
job 1   -post { extract_vars "$wdir" n1_dvs.out 1 }  -o n1_dvs "sde -e -l n1_dvs.cmd"
job 2 -d "1"  -post { extract_vars "$wdir" n2_des.out 2 }  -o n2_des "sdevice pp2_des.cmd"
check sde_dvs.cmd 1701242540
check sdevice_des.cmd 1701242445
check global_tooldb 1508972145
check gtree.dat 1701242121
# included files
