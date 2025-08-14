vlib work
vlog dsp.v dsp_tb.v
vsim -voptargs=+acc work.dsp_tp
add wave *
run -all
#quit -sim
