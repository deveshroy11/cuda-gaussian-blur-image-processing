#ifndef CUDA_PROCESSOR_H
#define CUDA_PROCESSOR_H

#include "Image.h"

class CudaProcessor {
public:
    CudaProcessor();
    ~CudaProcessor();

    Image* applyGaussianBlur(const Image& inputImage);

private:
    void checkCudaError(const char* msg);
};

#endif 
