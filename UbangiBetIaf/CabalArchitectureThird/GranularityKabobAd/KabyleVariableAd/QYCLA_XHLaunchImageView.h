//  代码地址:https://github.com/CoderZhuXH/QYCLA_XHLaunchAd

#import <UIKit/UIKit.h>




typedef NS_ENUM(NSInteger,SourceType) {
    


    SourceTypeLaunchImage = 1,
    


    SourceTypeLaunchScreen = 2,
};

typedef NS_ENUM(NSInteger,LaunchImagesSource){
    LaunchImagesSourceLaunchImage = 1,
    LaunchImagesSourceLaunchScreen = 2,
};

@interface QYCLA_XHLaunchImageView : UIImageView

- (instancetype)initWithSourceType:(SourceType)sourceType;

@end
