cmake_minimum_required(VERSION 3.8)
project(cmeresearch_msgs)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

# find dependencies
find_package(ament_cmake REQUIRED)
# uncomment the following section in order to fill in
# further dependencies manually.
find_package(rosidl_default_generators REQUIRED)
find_package(std_msgs REQUIRED)
find_package(action_msgs REQUIRED)


if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  # ament_copyright knows only "GPL-3.0-or-later" headers; our files carry
  # "SPDX-License-Identifier: GPL-3.0-only", checked by the CI workflow.
  set(ament_cmake_copyright_FOUND TRUE)
  ament_lint_auto_find_test_dependencies()

  # Interface guard: registration, serialization and wire-format (type hash) checks.
  find_package(ament_cmake_pytest REQUIRED)
  ament_add_pytest_test(test_interfaces test/test_interfaces.py TIMEOUT 60)
endif()

rosidl_generate_interfaces(${PROJECT_NAME}
        "msg/TinkerStepperFeedback.msg"
        "msg/TinkerStepperCommand.msg"
        "msg/RobotState.msg"
        "msg/SystemStats.msg"
        "msg/NavStatus.msg"
        "action/MoveSteps.action"
        DEPENDENCIES std_msgs action_msgs
)

ament_package()
