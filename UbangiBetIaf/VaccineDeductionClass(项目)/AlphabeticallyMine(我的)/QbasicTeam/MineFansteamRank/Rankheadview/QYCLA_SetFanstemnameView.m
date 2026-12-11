
#import "QYCLA_SetFanstemnameView.h"
#import "WHC_AutoLayout.h"

@implementation QYCLA_SetFanstemnameView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    [self qyFunc_setTitle:@"设置粉丝团名称"];
    self.shadowView.hidden = true;

    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(260) + kSafeAreaBottomHeight;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    self.containerView.backgroundColor = [UIColor whiteColor];
    
//    UILabel *lab = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
//    lab.text = @"团名仅能设置1次，不可修改";
//    [self.containerView addSubview:lab];
    

    QYCLA_PlaceholderTextView *qyParm_signatureTV = [[QYCLA_PlaceholderTextView alloc] init];
    qyParm_signatureTV.textContainerInset = UIEdgeInsetsMake(8, 10, 8, 10);
    qyParm_signatureTV.layer.cornerRadius = 6;
    qyParm_signatureTV.backgroundColor = kBackgroundColor;
    qyParm_signatureTV.placeholder = @"取一个属于自己的粉团名吧~";
    qyParm_signatureTV.qyParm_placeholderColor = kTitleColor999;
    qyParm_signatureTV.maxNumberOfWords = 4;
    qyParm_signatureTV.showTips = YES;
    qyParm_signatureTV.font = kGlobelRegularFont(14);
    qyParm_signatureTV.textColor = kTitleColor222;
    [self.containerView insertSubview:qyParm_signatureTV belowSubview:self.shadowView];
    self.qyParm_signatureTV = qyParm_signatureTV;
    
    
    UIButton *saveBtn = [UIButton new];
    [saveBtn setTitle:@"确定" forState:UIControlStateNormal];
    [saveBtn setBackgroundColor:kThemeColor];
    [saveBtn setTitleColor:kWhiteColor forState:UIControlStateNormal];
    [saveBtn.titleLabel setFont:kGlobelMediumFont(14)];
    [self.containerView addSubview:saveBtn];
    [saveBtn addTarget:self action:@selector(touchSave) forControlEvents:UIControlEventTouchUpInside];

    CGFloat webX = kMargin16;
    CGFloat webY = TITLE_HEIGHT ;

//    lab.whc_CenterX(0).whc_TopSpace(webY);
    saveBtn.whc_Size(kScaleWidth(240), 40).whc_CenterX(0).whc_BottomSpace(kScaleWidth(20));
    qyParm_signatureTV.whc_LeftSpace(webX).whc_RightSpace(webX).whc_TopSpace(webY + 10).whc_BottomSpaceToView(-kScaleWidth(20), saveBtn);
    kCornerViewBorderRadius(saveBtn, 20, 0, [UIColor clearColor]);
}

- (void)touchSave {
    if (self.qyParm_signatureTV.text.isNotBlank && self.qyParm_signatureTV.text.length > 0) {
        if (self.qyParm_clickSure) {
            self.qyParm_clickSure(self.qyParm_signatureTV.text);
        }
        [self qyFunc_hideView];
    }else{
        [Toast showTipsViewWithString:@"请填写内容哦"];
    }
}

- (void)setReqParm:(NSString *)qyParm_parm{
    self.qyParm_parm = qyParm_parm;
    self.qyParm_signatureTV.text = qyParm_parm;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    

    
}

@end
