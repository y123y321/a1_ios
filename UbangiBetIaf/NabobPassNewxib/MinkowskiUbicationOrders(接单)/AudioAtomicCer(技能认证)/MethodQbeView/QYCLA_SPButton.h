
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN


typedef NS_ENUM(NSInteger, SPButtonImagePosition) {
    SPButtonImagePositionLeft   = 0,     
    SPButtonImagePositionRight  = 1,     
    SPButtonImagePositionTop    = 2,     
    SPButtonImagePositionBottom = 3      
};

IB_DESIGNABLE
@interface QYCLA_SPButton : UIButton

- (instancetype)initWithImagePosition:(SPButtonImagePosition)imagePosition;

#if TARGET_INTERFACE_BUILDER 
@property (nonatomic,assign) IBInspectable NSInteger imagePosition; 
@property (nonatomic, assign) IBInspectable CGFloat imageTitleSpace; 
#else 
@property (nonatomic) SPButtonImagePosition imagePosition; 
@property (nonatomic, assign) CGFloat imageTitleSpace; 
#endif


@end


NS_ASSUME_NONNULL_END
