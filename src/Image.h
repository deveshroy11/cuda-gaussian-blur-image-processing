#ifndef IMAGE_H
#define IMAGE_H

#include <string>
#include <vector>

class Image {
public:
    Image();
    ~Image();

    bool load(const std::string& filepath);
    bool save(const std::string& filepath) const;

    int getWidth() const { return width; }
    int getHeight() const { return height; }
    int getChannels() const { return channels; }
    unsigned char* getData() const { return data; }
    
    void setData(unsigned char* newData, int newWidth, int newHeight, int newChannels);

private:
    int width;
    int height;
    int channels;
    unsigned char* data;
    bool ownsData; 
};

#endif 
