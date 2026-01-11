FILES = src/design/arbiter.v \
	src/design/cam.v \
	src/design/encoder.v \
	src/design/hash_rom.v \
	src/design/hash_round.v \
	src/design/hasher.v \
	src/design/length_finder.v \
	src/design/rotator.v \
	src/design/verifier.v \
	src/sim/arbiter_tb.v \
	src/sim/cam_tb.v \
	src/sim/encoder_tb.v \
	src/sim/hash_rom_tb.v \
	src/sim/hash_round_tb.v \
	src/sim/hasher_tb.v \
	src/sim/length_finder_tb.v \
	src/sim/rotator_tb.v \
	src/sim/verifier_tb.v \
	src/lab1.xdc \
	lab1.runs/impl_1/lab1_top.bit \
	lab1.runs/impl_1/lab1_top_timing_summary_routed.rpt \
	lab1.runs/synth_1/lab1_top.vds

init:
	@vivado -nolog -nojournal -notrace -mode batch -source init_project.tcl
	@echo "Finished initalizing lab. Run vivado on the generated .xpr file to open the project."

submit:
	@rm -f lab1_submission.zip
	@zip -j lab1_submission.zip $(FILES)
	@echo "Generated lab1_submission.zip. If there are any errors, please check if all of your files are in the right places. Congrats on finishing!"
