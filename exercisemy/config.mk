# Try setting platform to sky130hd, nangate45, asap7
# Be aware that the time units for asap7 are in ps, not ns!
# You may want to change your constraint.sdc
export PLATFORM    =  asap7

export DESIGN_NAME = low_complexity
export VERILOG_FILES = ../../Desktop/Goncharuk_projects/exercisemy/low_complexity.v
export SDC_FILE      = ../../Desktop/Goncharuk_projects/exercisemy/constraint.sdc

export CORE_UTILIZATION = 35
export PLACE_DENSITY = 0.60
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN = 1.0
