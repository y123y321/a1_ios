
#import "QYCLA_SeatBaseHoneyView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_SeatBaseHoneyView ()


@property (nonatomic, weak) UILabel *qyParm_honeyLabel;
@property(nonatomic, copy) NSString *honeyImageName;
@end

@implementation QYCLA_SeatBaseHoneyView
- (instancetype)init {
    
    if (self = [super init]) {
        self.whc_Height(kScaleWidth(12));
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_honeyImageView = [[UIImageView alloc] init];
    qyParm_honeyImageView.contentMode = UIViewContentModeCenter;


    
    
    [self addSubview:qyParm_honeyImageView];
    self.qyParm_honeyImageView = qyParm_honeyImageView;
    
    UILabel *qyParm_honeyLabel = [[UILabel alloc] init];
    qyParm_honeyLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_honeyLabel.textColor = kColor(0xffffff);
    qyParm_honeyLabel.text = @"0";




    qyParm_honeyLabel.font = kGlobelSemiboldFont(8);
    [self addSubview:qyParm_honeyLabel];
    self.qyParm_honeyLabel = qyParm_honeyLabel;
    
    
    
    
    
    CGFloat honeyImageViewW = kScaleWidth(6);
    CGFloat honeyImageViewX = honeyImageViewW;
    qyParm_honeyImageView.whc_Size(0, honeyImageViewW).whc_CenterY(0).whc_LeftSpace(honeyImageViewX);
    
    
    qyParm_honeyLabel.whc_CenterY(0).whc_LeftSpaceToView(2, qyParm_honeyImageView).whc_WidthAuto().whc_Width(kScaleWidth(16)).whc_GreaterOrEqual()
    .whc_Width(kScaleWidth(36)).whc_LessOrEqual();

    self.whc_RightSpaceEqualViewOffset(qyParm_honeyLabel, -honeyImageViewX);
    
}

- (void)qyFunc_dSeticonImage:(NSString *)imageName {
    self.honeyImageName = imageName;
    self.qyParm_honeyImageView.image = [QYCLA_Image qyFunc_imageNamed:imageName];
    self.qyParm_honeyImageView.whc_Width(kScaleWidth(6));
}

- (void)qyFunc_setViewColorWithGender:(YZEUserGenderType)gender {
    self.qyParm_honeyImageView.whc_Width(kScaleWidth(6));
    if (!self.honeyImageName.isNotBlank) {
        self.qyParm_honeyImageView.image = kIMAGEMake(kHMD("room_seat_honey"));
    }

    if (gender == YZEUserGenderFemale) {
        self.backgroundColor = kRGBColor(0xFF71B4, 0.6);
    } else {
        self.backgroundColor = kRGBColor(0x3EC6FF, 0.6);
    }
    
}

- (void)qyFunc_setHoney:(NSString *)honeyValue {
    CGFloat honey = [honeyValue floatValue];
    if(honey > 0){
      self.qyParm_honeyLabel.text = [NSString stringWithFormat:@"%.0f",honey];
    }else{
        self.qyParm_honeyLabel.text = @"0";
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat rad = kScaleWidth(6);
    [self  qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft|UIRectCornerTopRight|UIRectCornerBottomRight cornerRadius:rad];
}

@end
