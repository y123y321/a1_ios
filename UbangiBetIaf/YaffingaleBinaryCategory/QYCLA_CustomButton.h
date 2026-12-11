
#import <UIKit/UIKit.h>

typedef NS_ENUM(NSInteger, YZECustomType) {
    YZECustomTypeTitleLeftImageRightLeft,
    YZECustomTypeTitleLeftImageRightCenter,
    YZECustomTypeTitleLeftImageRightRight,
    YZECustomTypeTitleRightImageLeftLeft,
    YZECustomTypeTitleRightImageLeftCenter,
    YZECustomTypeTitleRightImageLeftRight,
    YZECustomTypeTitleTopImageBottomTop,
    YZECustomTypeTitleTopImageBottomCenter,
    YZECustomTypeTitleTopImageBottomBottom,
    YZECustomTypeTitleBottomImageTopTop,
    YZECustomTypeTitleBottomImageTopCenter,
    YZECustomTypeTitleBottomImageTopBottom,
};


NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_CustomButton : UIButton
@property (nonatomic , strong) id  info;

@property (nonatomic, assign) YZECustomType qyParm_customType;
@property (nonatomic, assign) CGFloat start;
@property (nonatomic, assign) CGFloat margin;


+ (QYCLA_CustomButton *)newBtnByPram:(UIColor*)color font:(UIFont*)font title:(NSString *)str;

@end

NS_ASSUME_NONNULL_END
