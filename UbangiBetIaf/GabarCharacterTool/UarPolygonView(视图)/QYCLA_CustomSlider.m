
#import "QYCLA_CustomSlider.h"

@implementation QYCLA_CustomSlider

- (instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self _setup];
        
        [self _setupSubViews];
        
        [self _makeSubViewsConstraints];
    }
    return self;
}

- (instancetype)init {
    if (self = [super init]) {
        [self _setup];
        
        [self _setupSubViews];
        
        [self _makeSubViewsConstraints];
    }
    return self;
}

- (void)_setup{
    self.minimumValue = 1;
    self.maximumValue = 5;
}

- (void)_setupSubViews
{
    
}

- (void)_makeSubViewsConstraints{
    
}

-(CGRect)trackRectForBounds:(CGRect)bounds
{

    CGFloat height = kScaleWidth(6);
    
    bounds.size.height = height;
    bounds.origin.y = (self.height - height) * 0.5;
    self.layer.cornerRadius = kScaleWidth(3);
    return bounds;
}



@end
