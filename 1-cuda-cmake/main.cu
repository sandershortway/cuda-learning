#include "cuda_runtime.h"
#include "device_launch_parameters.h"

#include <stdio.h>

__global__ void helloWorldFromGpu() {
	printf("Hello from the GPU");
}

int main() {
	helloWorldFromGpu << <1, 1 >> > ();
}