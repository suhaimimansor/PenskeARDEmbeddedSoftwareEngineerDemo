cmake_minimum_required(VERSION 3.20)
project(VehicleSimulator VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Source files
file(GLOB_RECURSE SOURCES "src/*.cpp")
file(GLOB_RECURSE HEADERS "include/*.h" "include/*.hpp")

# Main executable
add_executable(vehicle_simulator ${SOURCES})
target_include_directories(vehicle_simulator PRIVATE include)

# Tests
enable_testing()
file(GLOB_RECURSE TEST_SOURCES "tests/*.cpp")
if(TEST_SOURCES)
    add_executable(vehicle_simulator_tests ${TEST_SOURCES})
    target_include_directories(vehicle_simulator_tests PRIVATE include)
    add_test(NAME VehicleSimulatorTests COMMAND vehicle_simulator_tests)
endif()
