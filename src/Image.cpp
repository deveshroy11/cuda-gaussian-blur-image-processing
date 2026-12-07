#include "Image.h"
#define STB_IMAGE_IMPLEMENTATION
#define STB_IMAGE_WRITE_IMPLEMENTATION
#include "../include/stb_image.h"
#include "../include/stb_image_write.h"
#include <iostream>

Image::Image() : width(0), height(0), channels(0), data(nullptr), ownsData(false) {}

Image::~Image() {
    if (data) {
        if (ownsData) {
             delete[] data;
        } else {
            stbi_image_free(data);
        }
    }
}

bool Image::load(const std::string& filepath) {
    if (data) {
        if (ownsData) delete[] data;
        else stbi_image_free(data);
        data = nullptr;
    }

    data = stbi_load(filepath.c_str(), &width, &height, &channels, 1); 
    if (!data) {
        std::cerr << "Failed to load image: " << filepath << std::endl;
        return false;
    }
    ownsData = false; 
    return true;
}

bool Image::save(const std::string& filepath) const {
    if (!data) return false;
    return stbi_write_png(filepath.c_str(), width, height, 1, data, width) != 0;
}

void Image::setData(unsigned char* newData, int newWidth, int newHeight, int newChannels) {
    if (data) {
        if (ownsData) delete[] data;
        else stbi_image_free(data);
    }
    data = newData;
    width = newWidth;
    height = newHeight;
    channels = newChannels;
    ownsData = true;
}
