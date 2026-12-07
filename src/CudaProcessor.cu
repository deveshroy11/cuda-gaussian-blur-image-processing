#include "CudaProcessor.h"
#include <cuda_runtime.h>
#include <iostream>

__global__ void gaussian_blur_kernel(unsigned char* input, unsigned char* output, int width, int height) {
    int x = blockIdx.x * blockDim.x + threadIdx.x;
    int y = blockIdx.y * blockDim.y + threadIdx.y;

    int kernel[3][3] = {{1,2,1}, {2,4,2}, {1,2,1}};
    int sum = 0;

    if (x > 0 && y > 0 && x < width - 1 && y < height - 1) {
        int value = 0;
        for (int dy = -1; dy <= 1; dy++) {
            for (int dx = -1; dx <= 1; dx++) {
                value += input[(y+dy)*width + (x+dx)] * kernel[dy+1][dx+1];
                sum += kernel[dy+1][dx+1];
            }
        }
        output[y*width + x] = value / sum;
    } else if (x < width && y < height) {
        output[y*width + x] = input[y*width + x];
    }
}

CudaProcessor::CudaProcessor() {}

CudaProcessor::~CudaProcessor() {
}

void CudaProcessor::checkCudaError(const char* msg) {
    cudaError_t err = cudaGetLastError();
    if (cudaSuccess != err) {
        std::cerr << "CUDA Error: " << msg << " - " << cudaGetErrorString(err) << std::endl;
        exit(EXIT_FAILURE);
    }
}

Image* CudaProcessor::applyGaussianBlur(const Image& inputImage) {
    int width = inputImage.getWidth();
    int height = inputImage.getHeight();
    size_t img_size = width * height * sizeof(unsigned char);

    unsigned char *d_input, *d_output;

    cudaMalloc(&d_input, img_size);
    cudaMalloc(&d_output, img_size);
    checkCudaError("Allocating device memory");

    cudaMemcpy(d_input, inputImage.getData(), img_size, cudaMemcpyHostToDevice);
    checkCudaError("Copying data to device");

    dim3 threads(16, 16);
    dim3 blocks((width + 15) / 16, (height + 15) / 16);
    gaussian_blur_kernel<<<blocks, threads>>>(d_input, d_output, width, height);
    checkCudaError("Kernel execution");
    
    cudaDeviceSynchronize();

    unsigned char* h_output = new unsigned char[width * height];
    cudaMemcpy(h_output, d_output, img_size, cudaMemcpyDeviceToHost);
    checkCudaError("Copying data to host");

    cudaFree(d_input);
    cudaFree(d_output);

    Image* result = new Image();
    result->setData(h_output, width, height, 1);
    return result;
}
