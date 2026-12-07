#include "Image.h"
#include "CudaProcessor.h"
#include <iostream>
#include <filesystem>
#include <string>

using namespace std;
namespace fs = std::filesystem;

int main(int argc, char** argv) {
    if (argc != 3) {
        cout << "Usage: ./image_processor <input_dir> <output_dir>\n";
        return 1;
    }

    string input_dir = argv[1];
    string output_dir = argv[2];

    CudaProcessor processor;

    for (const auto& file : fs::directory_iterator(input_dir)) {
        if (file.path().extension() == ".png") {
            string input_path = file.path().string();
            string output_path = output_dir + "/" + file.path().filename().string();
            
            cout << "Processing " << file.path().filename().string() << endl;
            
            Image inputImage;
            if (!inputImage.load(input_path)) {
                continue;
            }

            Image* outputImage = processor.applyGaussianBlur(inputImage);
            
            if (outputImage) {
                if (!outputImage->save(output_path)) {
                    cerr << "Failed to save output: " << output_path << endl;
                }
                delete outputImage;
            }
        }
    }

    return 0;
}
