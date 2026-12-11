
#import <UIKit/UIKit.h>

typedef enum : NSUInteger {
    PublicLabelFontTypeMedium,
    PublicLabelFontTypeRegular,
    PublicLabelFontTypeSemibold
} PublicLabelFontType;

NS_ASSUME_NONNULL_BEGIN
IB_DESIGNABLE
@interface QYCLA_PublicLabel : UILabel

@property (nonatomic, assign) IBInspectable NSInteger type;

@end


@interface PublicButton : UIButton

@property (nonatomic, assign) IBInspectable NSInteger type;

@end



NS_ASSUME_NONNULL_END
