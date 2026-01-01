onerror {exit -code 1}
vlib work
vcom -work work lw15.vho
vcom -work work output_files/Waveform.vwf.vht
vsim -novopt -c -t 1ps -L fiftyfivenm -L altera -L altera_mf -L 220model -L sgate -L altera_lnsim work.lw15_vhd_vec_tst
vcd file -direction lw15.msim.vcd
vcd add -internal lw15_vhd_vec_tst/*
vcd add -internal lw15_vhd_vec_tst/i1/*
proc simTimestamp {} {
    echo "Simulation time: $::now ps"
    if { [string equal running [runStatus]] } {
        after 2500 simTimestamp
    }
}
after 2500 simTimestamp
run -all
quit -f



