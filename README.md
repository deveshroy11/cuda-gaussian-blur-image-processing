## Project Overview

This project implements a high-performance image processing pipeline utilizing NVIDIA CUDA for massive parallelism. It applies Gaussian blur filters to large-scale grayscale datasets, demonstrating efficient GPU acceleration. The architecture is designed with modularity in mind, cleanly separating image I/O operations from the high-performance CUDA processing kernels.

---

## Dataset Information

The project utilizes the **USC SIPI Miscellaneous Volume** dataset, consisting of 39 high-resolution TIFF images (256×256 to 1024×1024). These have been pre-converted to PNG format to ensure compatibility with the ingestion pipeline.

---

## System Architecture

The codebase is organized as follows:

```bash
cuda_image_project/
├── src/                       # Source code
│   ├── main.cu                # Application entry point and orchestration
│   ├── Image.cpp/h            # Image I/O abstraction layer
│   └── CudaProcessor.cu/h     # CUDA kernel and device memory management
├── include/                   # External dependencies (stb_image)
├── data/                      # Input datasets
├── output/                    # Processed results and logs
├── run.sh                     # Automated build and execution script
└── Makefile                   # Build configuration
```

## Execution

To compile and execute the pipeline:

```bash
./run.sh
```

The automation script handles compilation via `make`, directory initialization, and batch processing of all input images. Execution metrics and logs are stored in `output/logs/execution.log`.
