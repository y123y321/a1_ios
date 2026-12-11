
#import "QYCLA_HWPanContainerView.h"

@interface QYCLA_HWPanContainerView ()

@property (nonatomic, strong) UIView *contentView;

@end

@implementation QYCLA_HWPanContainerView

- (instancetype)initWithPresentedView:(UIView *)qyParm_presentedView frame:(CGRect)frame {
	self = [super initWithFrame:frame];
    if (self) {
    	_contentView = [UIView new];
        
    	_contentView.frame = self.bounds;
		[self addSubview:_contentView];
		[_contentView addSubview:qyParm_presentedView];
    }
	
    return self;
}

- (void)updateShadow:(UIColor *)shadowColor shadowRadius:(CGFloat)shadowRadius shadowOffset:(CGSize)shadowOffset shadowOpacity:(float)shadowOpacity {
    
    self.layer.shadowColor = shadowColor.CGColor;
    self.layer.shadowRadius = shadowRadius;
    self.layer.shadowOffset = shadowOffset;
    self.layer.shadowOpacity = shadowOpacity;
}

@end

@implementation UIView (PanContainer)

- (QYCLA_HWPanContainerView *)qyParm_panContainerView {
	for (UIView *subview in self.subviews) {
		if ([subview isKindOfClass:QYCLA_HWPanContainerView.class]) {
			return (QYCLA_HWPanContainerView *) subview;
		}
	}
	return nil;
}


@end
