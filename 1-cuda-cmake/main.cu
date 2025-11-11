#include "cuda_runtime.h"
#include "device_launch_parameters.h"

#include <stdio.h>

#include <iostream>

__global__ void helloWorldFromGpu() {
	printf("Hello from the GPU\n");
}

void printCudaDeviceProperties() {
	int numDevices = 0;
	cudaGetDeviceCount(&numDevices);

	for (int deviceIdx = 0; deviceIdx < numDevices; deviceIdx++) {
		cudaDeviceProp prop;
		if (cudaGetDeviceProperties(&prop, deviceIdx) == cudaSuccess) {
			std::cout << "Device " << deviceIdx << ": " << prop.name << std::endl;
			std::cout << "\tMemory: " << prop.totalGlobalMem / (1024.f * 1024.f * 1024.f) << " GB" << std::endl;
			std::cout << "\tMultiprocessors: " << prop.multiProcessorCount << std::endl;
			std::cout << "\tCUDA Cores / Multiprocessor: " << prop.maxThreadsPerMultiProcessor << std::endl;
			std::cout << "\tCUDA Capability Major/Minor version number: " << prop.major << "." << prop.minor << std::endl;
			std::cout << "\tMemory Bus Width (bits): " << prop.memoryBusWidth << std::endl;
			std::cout << "\tTotal constant memory (bytes): " << prop.totalConstMem << std::endl;
			std::cout << "\tMax threads per block: " << prop.maxThreadsPerBlock << std::endl;
			std::cout << "\tWarp size: " << prop.warpSize << std::endl;
			std::cout << "\tMax threads per multiprocessor: " << prop.maxThreadsPerMultiProcessor << std::endl;
			std::cout << "\tMax shared memory per block (bytes): " << prop.sharedMemPerBlock << std::endl;
			std::cout << "\tMax shared memory per block (kilobytes): " << prop.sharedMemPerBlock / 1024 << std::endl;
			std::cout << "\tMax shared memory per block (megabytes): " << prop.sharedMemPerBlock / (1024.f * 1024.f) << std::endl;
		}
	}
}

int main() {
	helloWorldFromGpu << <1, 1 >> > ();

	cudaDeviceSynchronize();

	printCudaDeviceProperties();
}