from PIL import Image, ImageFilter, ImageEnhance, ImageCms, ImageChops, ImageOps
import os
import numpy as np

def sepia(img):
    '''
    @效果：老照片（深褐色）
    @param img: instance of Image
    @return: instance of Image
    '''
    
    # 获得图片的宽、高
    width, height = img.size

    pix = img.load()

    for w in range(width):
        for h in range(height):
            cr_p = pix[w, h] # 当前像素点

            R = (25756 * cr_p[0] + 50397 * cr_p[1] + 12386 * cr_p[2]) >> 16
            G = (22872 * cr_p[0] + 44958 * cr_p[1] + 11010 * cr_p[2]) >> 16;
            B = (17826 * cr_p[0] + 34996 * cr_p[1] + 8585 * cr_p[2]) >> 16;

            if R < 0: R = 0
            if R > 255: R = 255

            if G < 0: G = 0
            if G > 255: G = 255

            if B < 0: B = 0
            if B > 255: B = 255

            pix[w, h] = R, G, B

    return img




gscale2 = "@%#*+=-   "

def getAverageL(image):
    im = np.array(image)
    w,h = im.shape
    return np.average(im.reshape(w*h))

def covertImageToAscii(image, cols, scale):

    W, H = im.size[0], im.size[1]

    w = W/cols
    h = w/scale

    rows = int(H/h)

    if cols > W or rows > H:
        print("Image too small for specified cols!")
        exit(0)

    aimg = []

    for j in range(rows):
        y1 = int(j*h)
        y2 = int((j+1)*h)

        if j == rows-1:
            y2 = H
        
        aimg.append("")

        for i in range(cols):

            #crop image to tile
            x1 = int(i*w)
            x2 = int((i+1)*w)

            if i == cols-1:
                x2 = W
            
            img = image.crop((x1,y1, x2, y2))

            avg = int(getAverageL(img))

            gsval = gscale2[int((avg*9)/255)]

            aimg[j] += gsval
        
    return aimg

count = 0

for x in os.listdir("./rawFrames"):
    count += 1
    im = Image.open("./rawFrames/"+x)
    im = ImageEnhance.Brightness(im).enhance(2)
    im = ImageEnhance.Contrast(im).enhance(0.7)
    im = sepia(im)
    im = ImageChops.invert(im)
    im = im.convert('L')

    aimg = covertImageToAscii(im, 90, 0.46)

    im.close()

    f = open('./prepFrames/{:03}.txt'.format(count), 'w')
    for row in aimg:
        f.write(row + '\n')

    f.close()
    
    print('Frame: {} Parsed. Written to prepFrames/{:03}.txt'.format(count,count))
