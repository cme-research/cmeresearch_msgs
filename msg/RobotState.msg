# State of the robot, published by cmeresearch_robot_state/sm_robot (latched)
# and bridged to the web dashboard over MQTT.

# Values of state.
string STATE_INITIALIZING=initializing    # waiting for every wheel driver to report ready
string STATE_IDLE=idle                    # ready, not moving
string STATE_MOVING=moving                # a velocity command is being executed
string STATE_EMERGENCY_STOP=emergency_stop
string STATE_DRIVER_ERROR=driver_error    # a wheel driver reported error

# Values of driver_states, as published by cmeresearch_stepper_driver on its
# state topic. An empty string means the driver has not reported yet.
string DRIVER_CONNECTING=connecting       # waiting for brickd / the bricklet
string DRIVER_INITIALIZED=initialized     # configured and ready
string DRIVER_IDLE=idle                   # ready again after low_voltage
string DRIVER_LOW_VOLTAGE=low_voltage     # supply voltage below the limit, motor off
string DRIVER_DISCONNECTED=disconnected   # lost the bricklet after it was ready
string DRIVER_ERROR=error

std_msgs/Header header
string state
# One entry per wheel driver: wheel name (e.g. front_left) and its state.
string[] driver_names
string[] driver_states
