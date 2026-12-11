
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HWPanContainerView : UIView

@property (nonatomic, strong, readonly) UIView *contentView;

- (instancetype)initWithPresentedView:(UIView *)qyParm_presentedView frame:(CGRect)frame;

- (void)updateShadow:(UIColor *)shadowColor
        shadowRadius:(CGFloat)shadowRadius
        shadowOffset:(CGSize)shadowOffset
       shadowOpacity:(float)shadowOpacity;

@end

@interface UIView (PanContainer)

@property (nullable, nonatomic, strong, readonly) QYCLA_HWPanContainerView *qyParm_panContainerView;

@end

NS_ASSUME_NONNULL_END
