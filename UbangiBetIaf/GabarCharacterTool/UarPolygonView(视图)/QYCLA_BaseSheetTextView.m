
#import "QYCLA_BaseSheetTextView.h"
#import <LEEAlert.h>
#import "WHC_AutoLayout.h"

@implementation QYCLA_BaseSheetTextView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
        self.frame = CGRectMake(0, 0, kWidth, kScaleWidth(280)+MIN(kSafeAreaBottomHeight, 10));
    }
    return self;
}

- (void)setupUI {
    UILabel *lab = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    [self addSubview:lab];
    self.qyParm_titleLab = lab;
    
    
    UIButton *but = [UIButton new];
    [but setImage:kIMAGEMake(kHMD("quick_icon_close")) forState:UIControlStateNormal];

    [but setEnlargeEdgeWithTop:10 right:10 bottom:10 left:10];
    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [LEEAlert closeWithCompletionBlock:nil];
    }];
    [self addSubview:but];
    
    
    QYCLA_PlaceholderTextView *qyParm_signatureTV = [[QYCLA_PlaceholderTextView alloc] init];
    qyParm_signatureTV.textContainerInset = UIEdgeInsetsMake(8, 10, 8, 10);
    qyParm_signatureTV.layer.cornerRadius = 12;
    qyParm_signatureTV.backgroundColor = kBackgroundColor;
    qyParm_signatureTV.qyParm_placeholderColor = kTitleColor999;
    qyParm_signatureTV.maxNumberOfWords = 20;
    qyParm_signatureTV.showTips = YES;
    qyParm_signatureTV.font = kGlobelRegularFont(14);
    qyParm_signatureTV.textColor = kTitleColor222;
    [self addSubview:qyParm_signatureTV];
    self.qyParm_signatureTV = qyParm_signatureTV;

    
    QYCLA_GradientButton *saveBtn = [QYCLA_GradientButton new];
    saveBtn.qyParm_gradientType = YZEGradientTypeLeftToRight;
    saveBtn.qyParm_gradientColorArrays = @[kThemeColor2,kThemeColor3];
    [saveBtn setTitleColor:kWhiteColor forState:UIControlStateNormal];
    [saveBtn.titleLabel setFont:kGlobelMediumFont(14)];
    [self addSubview:saveBtn];
    [saveBtn addTarget:self action:@selector(touchSave) forControlEvents:UIControlEventTouchUpInside];
    kCornerViewBorderRadius(saveBtn, 20, 0, [UIColor clearColor]);

    self.qyParm_saveBtn = saveBtn;
    
    lab.whc_TopSpace(kMargin16).whc_CenterX(0);
    but.whc_RightSpace(kScaleWidth(20)).whc_CenterYToView(0, lab);
    qyParm_signatureTV.whc_Size(kScaleWidth(343), kScaleWidth(144)).whc_CenterX(0).whc_TopSpaceToView(kMargin16, lab);
    saveBtn.whc_Size(kScaleWidth(240), 40).whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(20), qyParm_signatureTV);
}

- (void)touchSave {
    if (self.qyParm_signatureTV.text.isNotBlank && self.qyParm_signatureTV.text.length > 0) {
        if (self.qyParm_clickSure) {
            self.qyParm_clickSure(self.qyParm_signatureTV.text);
        }
        [LEEAlert closeWithCompletionBlock:nil];
    }else{
        [Toast showTipsViewWithString:@"请填写内容哦"];
    }
}

@end
