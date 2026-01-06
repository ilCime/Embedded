
VHDLDIR      = SRC
WORKDIR      = WORK
VCDDIR       = VCD
MAIN         = tb
VCDFILE      = $(MAIN).vcd
TIME         = "40ns"
#
GHDL         = ghdl
GHDLFLAGS    = --std=08
GHDLRUNFLAGS = --vcd=$(VCDFILE) --stop-time=$(TIME)
GTKWAVE      = gtkwave

all : run

run : elaboration
	$(GHDL) -c $(GHDLFLAGS) -r $(MAIN) $(GHDLRUNFLAGS)
	mv $(MAIN).vcd VCD
	mv *.cf $(WORKDIR)

elaboration : analysis
	$(GHDL) -c $(GHDLFLAGS) -e $(MAIN)

analysis: clean
	$(GHDL) -a $(GHDLFLAGS) $(VHDLDIR)/fulladder.vhd
	$(GHDL) -a $(GHDLFLAGS) $(VHDLDIR)/vecgen.vhd
	$(GHDL) -a $(GHDLFLAGS) $(VHDLDIR)/$(MAIN).vhd

clean: force
	@rm -f $(WORKDIR)/* $(VCDDIR)/*.vcd *.cf *.vcd *.out

wave:
	$(GTKWAVE) $(VCDDIR)/$(VCDFILE) -O /dev/null >& /dev/null

force:
