.SILENT:

TEST ?= fifo_txrx_test

# Robust path setup
export REPO_ROOT := $(shell cd ../.. && pwd)
export DV_ROOT := ${REPO_ROOT}/verif
export RTL_ROOT := $(REPO_ROOT)/design
export UVM_HOME := /proj/verif_release_ro/uvmkit-1.2/5.2.2/uvm
export SYNOPSYS_SIM_SETUP := ${DV_ROOT}/synopsys_sim.setup

ifeq (${COV}, 1)
	CODE_COV = -cm line+tgl+cond+branch+assert+fsm
else
	CODE_COV = 
endif

ifeq (${ICO}, 1)
	ICO_CMD = +ntb_solver_bias_prognosis_config=2 \
	+ntb_solver_bias_store_record=./ICO_PROGNOSIS \
	+ntb_solver_bias_test_type=uvm
else
	ICO_CMD = 
endif

test:
	echo ${CODE_COV}
	echo ${ICO_CMD}

# Debug targets
print-paths:
	@echo "REPO_ROOT: ${REPO_ROOT}"
	@echo "DV_ROOT: ${DV_ROOT}"
	@echo "RTL_ROOT: ${RTL_ROOT}"
	@echo "Setup file: ${SYNOPSYS_SIM_SETUP}"
	@test -f "${SYNOPSYS_SIM_SETUP}" || echo "ERROR: Setup file missing!"
	@echo "AGENT_ROOT : ${AGENT_ROOT} "
	@echo "DEFINE_ROOT: ${DEF_ROOT} "

LSF_CMD = bsub -n 2 -R "rusage[mem=20G]" -q K800_imix -I

clean:
	rm -rf AN.DB 
	rm -rf csrc 
	rm -rf simv.daidir 
	rm -rf vc_hdrs.h 
	rm -rf *log 
	rm -rf work_*
	rm -rf simv
	rm -rf DVEfiles
	rm -rf ucli.key
	rm -rf inter.vpd
	rm -rf inter.fsdb*
	rm -rf novas*
	rm -rf verdi_config_file vcdplus.vpd verdiLog
	rm -rf wave*vcd
	rm -rf test*fsdb
	rm -rf test.vf .fsm.sch.verilog.xml simv.vdb vdCovLog
	rm -rf ICO_PROGNOSIS prog_rpt prog.lst

# Library initialization
init_libs:
	mkdir -p work_uvm work_dut work_tb

#<built in vcs, compiled with -ntb_opts uvm-1.2>build_uvm: init_libs
#<built in vcs, compiled with -ntb_opts uvm-1.2>	vlogan -work work_uvm \
#<built in vcs, compiled with -ntb_opts uvm-1.2>	-ntb_opts uvm-1.2 -kdb -full64 \
#<built in vcs, compiled with -ntb_opts uvm-1.2>	-l build_uvm.log

#<moved to fifo_rtl_flist.f> build_dut: init_libs
#<moved to fifo_rtl_flist.f> 	vlogan -work work_dut \
#<moved to fifo_rtl_flist.f> 	-ntb_opts uvm-1.2 -kdb -full64 \
#<moved to fifo_rtl_flist.f> 	-file fifo_rtl_flist.f \
#<moved to fifo_rtl_flist.f> 	-l build_dut.log

# Add these paths to your existing Makefile
#export UVM_SRC_DIR := ${UVM_HOME}/src
#export TB_UVMLIB_DIR := ${DV_ROOT}/uvm_lib  # Where your UVM testbench files are stored


 #<moved to fifo_tb_flist.f> build_tb: init_libs
 #<moved to fifo_tb_flist.f> 	vlogan -work work_tb \
 #<moved to fifo_tb_flist.f> 	-ntb_opts uvm-1.2 -full64 -kdb \
 #<moved to fifo_tb_flist.f> 	+incdir+${REPO_ROOT}/intf \
 #<moved to fifo_tb_flist.f> 	+incdir+${RTL_ROOT} \
 #<moved to fifo_tb_flist.f> 	+incdir+${AGENT_ROOT} \
 #<moved to fifo_tb_flist.f> 	+incdir+${ENV_ROOT} \
 #<moved to fifo_tb_flist.f> 	+incdir+${SEQ_ROOT} \
 #<moved to fifo_tb_flist.f> 	+incdir+${REPO_ROOT}/tests \
 #<moved to fifo_tb_flist.f> 	+incdir+${DV_ROOT} \
 #<moved to fifo_tb_flist.f> 	fifo_tb_pkg.sv \
 #<moved to fifo_tb_flist.f> 	${REPO_ROOT}/intf/fifo_if.sv \
 #<moved to fifo_tb_flist.f> 	-file fifo_tb_flist.f \
 #<moved to fifo_tb_flist.f> 	-l build_tb.log


# Proper parallel build with dependencies
build_all: build_uvm build_dut build_tb
#build_all: build_uvm build_tb build_dut

build: clean
	vcs ${CODE_COV} -top tb_top -kdb -sverilog -full64 -debug_access+all \
	-ntb_opts uvm-1.2 \
	-l build.log \
	-file fifo_tb_flist.f \
	-file fifo_rtl_flist.f \
	-override_timescale=1ns/1ps \
	+vcs+lic+wait

run:
	./simv ${CODE_COV} ${ICO_CMD} +UVM_TESTNAME=${TEST} -l run.log -seed 0

rungui:
	$(LSF_CMD) ${CODE_COV} ./simv +UVM_TESTNAME=${TEST} -gui -l run.log

buildrun: build run


# ico related command
gen_report:
	cd ${DV_ROOT}/sim &&\
	find ./ICO_PROGNOSIS -name "*record*cdb" > prog.lst &&\
	cat prog.lst

.PHONY: clean init_libs build_uvm build_dut build_tb build_all build run buildrun print-paths