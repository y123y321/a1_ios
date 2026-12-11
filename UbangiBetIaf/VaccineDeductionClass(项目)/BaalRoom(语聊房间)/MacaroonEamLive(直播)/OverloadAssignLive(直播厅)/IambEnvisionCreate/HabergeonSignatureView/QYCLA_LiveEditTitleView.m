
#import "QYCLA_LiveEditTitleView.h"
#import "WHC_AutoLayout.h"

@implementation QYCLA_LiveEditTitleView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    [self qyFunc_setTitle:@"房间话题"];
    
    [self.qyParm_closeButton setImage:nil forState:UIControlStateNormal];
    [self.qyParm_closeButton setTitle:@"取消" forState:UIControlStateNormal];
    [self.qyParm_closeButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [self.qyParm_closeButton.titleLabel setFont:kGlobelRegularFont(14)];

    UIButton *saveBtn = [UIButton new];
    [saveBtn setTitle:@"确定" forState:UIControlStateNormal];
    [saveBtn setTitleColor:kThemeColor forState:UIControlStateNormal];
    [saveBtn.titleLabel setFont:kGlobelRegularFont(14)];
    [self.containerView addSubview:saveBtn];
    saveBtn.whc_SizeEqualView(self.qyParm_closeButton).whc_RightSpace(kMargin16).whc_CenterYToView(0, self.titleLabel);
    [saveBtn addTarget:self action:@selector(touchSave) forControlEvents:UIControlEventTouchUpInside];
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(260) + kSafeAreaBottomHeight;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    self.containerView.backgroundColor = [UIColor whiteColor];
    
    QYCLA_PlaceholderTextView *qyParm_signatureTV = [[QYCLA_PlaceholderTextView alloc] init];
    qyParm_signatureTV.textContainerInset = UIEdgeInsetsMake(8, 10, 8, 10);
    qyParm_signatureTV.layer.cornerRadius = 6;
    qyParm_signatureTV.backgroundColor = kColor(0xEDEDED);
    qyParm_signatureTV.placeholder = @"请输入话题内容";
    qyParm_signatureTV.qyParm_placeholderColor = kTitleColor999;
    qyParm_signatureTV.maxNumberOfWords = 500;
    qyParm_signatureTV.showTips = YES;
    qyParm_signatureTV.font = kGlobelRegularFont(14);
    qyParm_signatureTV.textColor = kTitleColor222;
    [self.containerView insertSubview:qyParm_signatureTV belowSubview:self.shadowView];
    self.qyParm_signatureTV = qyParm_signatureTV;
    
    
}

- (void)touchSave {
    if (self.qyParm_clickSure) {
        self.qyParm_clickSure(self.qyParm_signatureTV.text);
    }
    [self qyFunc_hideView];
}

- (void)setReqParm:(NSString *)qyParm_parm{
    self.qyParm_parm = qyParm_parm;
    self.qyParm_signatureTV.text = qyParm_parm;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat closeButtonW = kScaleWidth(55);
    CGFloat closeButtonH = kScaleWidth(33);
    CGFloat closeButtonX = kMargin16;
    CGFloat closeButtonY = (self.titleLabel.height - closeButtonH) * 0.5 + self.titleLabel.mj_y;
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);

    
    CGFloat webX = kMargin16;
    CGFloat webY = TITLE_HEIGHT + kScaleWidth(5);
    CGFloat webH = self.containerView.height - kSafeAreaBottomHeight - TITLE_HEIGHT - kScaleWidth(25);
    CGFloat webW = self.containerView.width - webX * 2;
    self.qyParm_signatureTV.frame = CGRectMake(webX, webY, webW, webH);
}

@end
