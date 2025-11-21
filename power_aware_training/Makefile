SIMV = simv

all: $(SIMV)

$(SIMV): 
	vcs -full64 -sverilog -kdb -debug_access+all -lca -f $(WORKAREA)/filelist/design.f -upf $(WORKAREA)/upf/design.upf

run: $(SIMV)
	./$(SIMV)

clean:
	rm -rf novas.conf novas_dump.log novas.rc csrc simv simv.daidir ucli.key verdiLog waves.fsdb mvsim_native_reports radvcm unifiedInference.log vc_hdrs.h vcs_command.log vcs_lpmsg.log VCS_NLP_* verdi_config_file