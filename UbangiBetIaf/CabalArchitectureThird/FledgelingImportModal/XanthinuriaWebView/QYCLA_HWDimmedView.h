
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, DimState) {
	DimStateMax,
	DimStateOff,
	DimStatePercent,
};

typedef void(^didTap)(UITapGestureRecognizer *recognizer);

@interface QYCLA_HWDimmedView : UIView

@property (nonatomic, assign) DimState qyParm_dimState;
@property (nonatomic, assign) CGFloat qyParm_percent;
@property (nullable, nonatomic, copy) didTap qyParm_tapBlock;
@property (nullable, nonatomic, strong) UIColor *blurTintColor;




- (instancetype)initWithDimAlpha:(CGFloat)dimAlpha qyParm_blurRadius:(CGFloat)qyParm_blurRadius;

@end

NS_ASSUME_NONNULL_END
