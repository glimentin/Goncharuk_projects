# Try setting platform to sky130hd, nangate45, asap7
# Be aware that the time units for asap7 are in ps, not ns!
# You may want to change your constraint.sdc
export PLATFORM    =  nangate45

export DESIGN_NAME = low_complexity
# Verilog: относительно папки scripts
export VERILOG_FILES = $(abspath $(dir $(DESIGN_CONFIG))/../../../../Goncharuk_projects/exercisemy/low_complexity.v)

# SDC: в той же папке, что config.mk
export SDC_FILE = $(abspath $(dir $(DESIGN_CONFIG))/constraint.sdc)

export CORE_UTILIZATION = 35
export PLACE_DENSITY = 0.60
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN = 1.0
