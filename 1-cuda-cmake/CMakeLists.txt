cmake_minimum_required(VERSION 3.18)

project(CUDALearning LANGUAGES CXX CUDA)

# Set C++ standard
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Set CUDA standard
set(CMAKE_CUDA_STANDARD 17)
set(CMAKE_CUDA_STANDARD_REQUIRED ON)

# Set CUDA architectures (adjust based on your GPU)
# Common options: 50, 60, 70, 75, 80, 86, 89, 90
set(CMAKE_CUDA_ARCHITECTURES 75)

# CUDA compile options
set(CMAKE_CUDA_FLAGS "${CMAKE_CUDA_FLAGS} -Xcompiler -Wall")

# Add executable
add_executable(cuda_example main.cu)

# Link CUDA runtime
target_link_libraries(cuda_example PRIVATE cudart)
