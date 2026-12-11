
#import "QYCLA_PublicLabel.h"


@implementation QYCLA_PublicLabel
- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super initWithCoder:coder];
    if (self) {
        [self SetUpSize];

    }
    return self;
}
- (instancetype)init
{
    self = [super init];
    if (self) {
        [self SetUpSize];
    }
    return self;
}
- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self SetUpSize];
    }
    return self;
}
-(void)SetUpSize {

    self.type = 0;
}

- (void)setType:(NSInteger)type {
    _type = type;
    UIFont *font;
    switch (type) {
        case PublicLabelFontTypeMedium:
            font = kGlobelMediumFont(self.font.pointSize);
            break;
        case PublicLabelFontTypeRegular:
            font = kGlobelRegularFont(self.font.pointSize);
            break;
        case PublicLabelFontTypeSemibold:
            font = kGlobelSemiboldFont(self.font.pointSize);
            break;
            
        default:
            break;
    }
    
    self.font = font;
}


@end


@implementation PublicButton

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super initWithCoder:coder];
    if (self) {
        [self setupUI];

    }
    return self;
}
- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
    }
    return self;
}
- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI  {
    self.titleLabel.font = kGlobelMediumFont(16);
    kCornerViewBorderRadius(self, self.height/2, 0, [UIColor clearColor]);
    [self SetUpButton];
}

-(void)SetUpButton {
    UIImage *qyParm_img = [UIImage qyFunc_gradientColorImageFromColors:@[kThemeColor,kThemeColor] qyParm_gradientType:(GradientTypeLeftToRight) imgSize:CGSizeMake(kScaleWidth(110), kScaleWidth(38))];
    [self setBackgroundImage:qyParm_img forState:(UIControlStateNormal)];
    [self setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    kCornerViewBorderRadius(self, self.height/2, 0, [UIColor clearColor]);
}

- (void)setupBordBtn {
    [self setBackgroundImage:nil forState:(UIControlStateNormal)];
    kCornerViewBorderRadius(self, self.height/2, 1, kThemeColor);
    [self setTitleColor:kThemeColor forState:(UIControlStateNormal)];
}

- (void)setType:(NSInteger)type {
    _type = type;

    if (type == 0) {
        [self SetUpButton];
    } else {
        [self setupBordBtn];
    }
}



@end
