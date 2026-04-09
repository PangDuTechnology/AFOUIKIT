//
//  UIImage+AFOMemorySafe.m
//  AFOPlayer
//

#import "UIImage+AFOMemorySafe.h"
#import <ImageIO/ImageIO.h>

@implementation UIImage (AFOMemorySafe)

+ (nullable UIImage *)afo_imageWithContentsOfFile:(NSString *)path maxPixelSize:(CGFloat)maxPixelSize {
    if (path.length == 0 || maxPixelSize < 1.0) {
        return nil;
    }
    NSURL *url = [NSURL fileURLWithPath:path isDirectory:NO];
    CGImageSourceRef source = CGImageSourceCreateWithURL((__bridge CFURLRef)url, NULL);
    if (!source) {
        return nil;
    }
    NSDictionary *options = @{
        (id)kCGImageSourceCreateThumbnailFromImageAlways: @YES,
        (id)kCGImageSourceShouldCacheImmediately: @NO,
        (id)kCGImageSourceCreateThumbnailWithTransform: @YES,
        (id)kCGImageSourceThumbnailMaxPixelSize: @(MAX(1.0, maxPixelSize)),
    };
    CGImageRef cgImage = CGImageSourceCreateThumbnailAtIndex(source, 0, (__bridge CFDictionaryRef)options);
    CFRelease(source);
    if (!cgImage) {
        return nil;
    }
    UIImage *image = [UIImage imageWithCGImage:cgImage scale:[UIScreen mainScreen].scale orientation:UIImageOrientationUp];
    CGImageRelease(cgImage);
    return image;
}

@end
