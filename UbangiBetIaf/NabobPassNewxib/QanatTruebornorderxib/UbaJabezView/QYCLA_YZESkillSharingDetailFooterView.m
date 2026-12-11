
#import "QYCLA_YZESkillSharingDetailFooterView.h"
#import "QYCLA_GradientButton.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_YZESkillSharingDetailFooterView()

@property (strong, nonatomic) IBOutletCollection(QYCLA_GradientButton) NSArray *qyParm_btnArr;

@property (copy,nonatomic)void(^qyParm_chatBlock)(void);
@property (copy,nonatomic)void(^qyParm_giftBlock)(void);
@property (copy,nonatomic)void(^qyParm_orderBlock)(void);

@end

@implementation QYCLA_YZESkillSharingDetailFooterView

- (void)awakeFromNib{
    [super awakeFromNib];
    NSArray *colorArray = @[kThemeColor2, kThemeColor3];
    UIFont *font = kGlobelRegularFont(16);
    for (QYCLA_GradientButton *btn in _qyParm_btnArr) {
        [btn.titleLabel setFont:font];
        [btn setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    }

    [self addLayout];
    self.backgroundColor = [UIColor clearColor];
    
    
    QYCLA_GradientButton *btn = _qyParm_btnArr[2];
    btn.qyParm_gradientType = YZEGradientTypeLeftToRight;
    btn.qyParm_gradientColorArrays = colorArray;

    [_qyParm_btnArr[2] setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("homepage_private_order")]forState:UIControlStateNormal];
}

- (void)addLayout {
    CGFloat height = 40;
    UIButton *btn1 = _qyParm_btnArr[0];
    btn1.whc_LeftSpace(kMargin15).whc_CenterY(0).whc_Size(kScaleWidth(85), height);
    UIButton *btn2 = _qyParm_btnArr[1];
    btn2.whc_LeftSpaceToView(kScaleWidth(25), btn1).whc_CenterY(0).whc_Size(kScaleWidth(85), height);
    UIButton *btn3 = _qyParm_btnArr[2];
    btn3.whc_RightSpace(kMargin15).whc_CenterY(0).whc_Size(kScaleWidth(125), height);

    for (QYCLA_GradientButton *btn in _qyParm_btnArr) {
        btn.layer.masksToBounds = true;
        btn.layer.cornerRadius = height/2;
    }
    [btn1 setBackgroundColor:kWhiteColor];
    [btn2 setBackgroundColor:kWhiteColor];
    [btn1 setTitleColor:kThemeColor forState:UIControlStateNormal];
    [btn2 setTitleColor:kThemeColor forState:UIControlStateNormal];
    btn2.layer.borderWidth = 1;
    btn1.layer.borderWidth = 1;
    btn1.layer.borderColor = kThemeColor.CGColor;
    btn2.layer.borderColor = kThemeColor.CGColor;
}

- (IBAction)chatClick:(QYCLA_GradientButton *)sender {
    if (self.qyParm_chatBlock) {
        self.qyParm_chatBlock();
    }
}
- (IBAction)giftClick:(QYCLA_GradientButton *)sender {
    if (self.qyParm_giftBlock) {
        self.qyParm_giftBlock();
    }
}
- (IBAction)orderClick:(QYCLA_GradientButton *)sender {
    if (self.qyParm_orderBlock) {
        self.qyParm_orderBlock();
    }
}

- (void)setBlock:(void (^)(void))block qyParm_giftBlock:(void (^)(void))qyParm_giftBlock qyParm_orderBlock:(void (^)(void))qyParm_orderBlock{
    self.qyParm_chatBlock = block;
    self.qyParm_giftBlock = qyParm_giftBlock;
    self.qyParm_orderBlock = qyParm_orderBlock;
}


@end
