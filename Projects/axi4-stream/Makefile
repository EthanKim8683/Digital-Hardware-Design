TBS := $(wildcard tb/*.sv)
SRCS := $(wildcard src/*.sv)
VVPS := $(patsubst tb/%_tb.sv, sim/%.vvp, $(TBS))
TESTS := $(patsubst tb/%_tb.sv, test-%, $(TBS))

test: $(TESTS)

test-%: sim/%.vvp
	vvp $<

.PHONY: test test-%

sim/%.vvp: tb/%_tb.sv $(SRCS)
	mkdir -p sim
	iverilog -g2012 -Wall -s $*_tb -o $@ $^

.PRECIOUS: sim/%.vvp
