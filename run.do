vlib work
vlog top_module.v top_module_tb.v
vsim -voptargs=+acc work.top_tb
add wave -position insertpoint  \
sim:/top_tb/clk \
sim:/top_tb/rst_n \
sim:/top_tb/MOSI \
sim:/top_tb/SS_n \
sim:/top_tb/MISO \
sim:/top_tb/top_1/tx_data \
sim:/top_tb/top_1/rx_data \
sim:/top_tb/top_1/rx_valid \
sim:/top_tb/top_1/tx_valid 
run -all
#quit -sim