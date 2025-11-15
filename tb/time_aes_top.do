#tcl脚本  自动化仿真

#创建工作库 名为work
vlib work  

#映射工作库 work 到 work
vmap work work

#编译testbench文件
vlog aes_top_tb.v

#若要仿真IP核必须添加该文件
#vlog altera_mf.v

#编译被仿真文件

vlog ../time_aes_128/aes_sbox.v 
vlog ../time_aes_128/aes_top.v
vlog ../time_aes_128/invshiftrow.v
vlog ../time_aes_128/sbox_word.v
vlog ../time_aes_128/mixcolum.v
vlog ../time_aes_128/memory_S_inv.v
vlog ../time_aes_128/memory_S.v
vlog ../time_aes_128/key_extend.v
vlog ../time_aes_128/key_memory.v
vlog ../time_aes_128/addroundkey.v
#对IP核进行仿真
#vlog ../par/ipcore/pll.v

#指定仿真顶层
vsim -novopt work.aes_top_tb

#添加testbench顶层模块中的信号到波形窗
add wave -position insertpoint sim:/aes_top_tb//*

#表示让该tb_clk信号显示黄色
#add wave -noupdate -color Yellow /aes_top_tb/clk

#表示让div_coef信号用十进制tb_led来显示
#add wave -noupdate -radix decimal /aes_top_tb/tb_led 

#运行2000个时间单位
#run 2000 

#一直仿真下去
#run–all