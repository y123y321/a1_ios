
#import "QYCLA_SetRoomBaseView.h"
@interface QYCLA_SetRoomBaseView ()



@end

@implementation QYCLA_SetRoomBaseView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
        
    }
    return self;
    
}
- (void)qyFunc_setUpView {
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = kGlobelRegularFont(14);
    titleLabel.textColor = kTitleColor222;
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat titleLabelX = kScaleWidth(16);
    CGFloat titleLabelY = 0;
    CGFloat titleLabelW = kScaleWidth(116);
    CGFloat titleLabelH = self.height;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
}

@end
