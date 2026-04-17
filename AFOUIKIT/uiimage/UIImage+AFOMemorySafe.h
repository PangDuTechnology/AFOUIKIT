//
//  UIImage+AFOMemorySafe.h
//  AFOPlayer
//
//  大图按显示尺寸解码，避免整图解压进内存（ImageIO 缩略图路径）。
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIImage (AFOMemorySafe)

/// 从磁盘路径解码图片，解码尺寸不超过 `maxPixelSize`（长边像素上限）。
+ (nullable UIImage *)afo_imageWithContentsOfFile:(NSString *)path maxPixelSize:(CGFloat)maxPixelSize;

@end

NS_ASSUME_NONNULL_END
