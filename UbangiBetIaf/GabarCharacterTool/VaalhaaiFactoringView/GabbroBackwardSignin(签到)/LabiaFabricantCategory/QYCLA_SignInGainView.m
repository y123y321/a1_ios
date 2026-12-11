
#import "QYCLA_SignInGainView.h"
#import "QYCLA_SignedInModel.h"
#import "AppDelegate.h"
@interface QYCLA_SignInGainView ()

@property (nonatomic, weak) UIImageView *qyParm_containerImage;
@property (nonatomic, weak) UIImageView *qyParm_iconImage;
@property (nonatomic, weak) UILabel *detailLabel;
@property (nonatomic, weak) UILabel *qyParm_tipsLabel;
@property (nonatomic, strong) QYCLA_SignedInModel *qyParm_signedInModel;
@end

@implementation QYCLA_SignInGainView

+ (instancetype)qyFunc_gainViewWithSignedInModel:(QYCLA_SignedInModel *)qyParm_signedInModel {
    
    QYCLA_SignInGainView *view = [[QYCLA_SignInGainView alloc] initWithFrame:[UIScreen mainScreen].bounds qyParm_signedInModel:qyParm_signedInModel];
    
    return view;
}

- (instancetype)initWithFrame:(CGRect)frame qyParm_signedInModel:(QYCLA_SignedInModel *)qyParm_signedInModel {
    
    if (self = [super initWithFrame:frame]) {
        
        self.qyParm_signedInModel = qyParm_signedInModel;
        
        [self qyFunc_setUpView];
        
        [self qyFunc_setData];
        
        [self qyFunc_showView];
        
        [self qyFunc_addGesture];
    }
    return self;
}

- (void)qyFunc_addGesture {
    
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_hideView)]];
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_containerImage = [[UIImageView alloc] init];
    qyParm_containerImage.image = [QYCLA_Image qyFunc_imageNamed:kHMD("signin_gain_back")];

    [self addSubview:qyParm_containerImage];
    self.qyParm_containerImage = qyParm_containerImage;
    
    UIImageView *qyParm_iconImage = [[UIImageView alloc] init];
    qyParm_iconImage.contentMode = UIViewContentModeScaleAspectFit;
    [qyParm_containerImage addSubview:qyParm_iconImage];
    self.qyParm_iconImage = qyParm_iconImage;
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.textAlignment = NSTextAlignmentCenter;
    detailLabel.font = kGlobelRegularFont(14);
    detailLabel.textColor = kTitleColor222;
    [qyParm_containerImage addSubview:detailLabel];
    self.detailLabel = detailLabel;
    
    UILabel *qyParm_tipsLabel = [[UILabel alloc] init];
    qyParm_tipsLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_tipsLabel.font = kGlobelRegularFont(11);
    qyParm_tipsLabel.textColor = kTitleColor999;
    [qyParm_containerImage addSubview:qyParm_tipsLabel];
    self.qyParm_tipsLabel = qyParm_tipsLabel;
    
}

- (void)qyFunc_setData {
    
    if ([self.qyParm_signedInModel.special_goods_category isEqualToString:kHMD("score")]) {


        
        self.qyParm_iconImage.image = [QYCLA_Image qyFunc_imageNamed:kHMD("signin_gain_coin")];

        self.detailLabel.text = [NSString stringWithFormat:@"【积分】获得积分+%@", self.qyParm_signedInModel.score];
        
        self.qyParm_tipsLabel.text = @"提示：可在“我的-任务中心”查看奖励积分";
    } else {
       [self.qyParm_iconImage qyFunc_setImageWithUrl:self.qyParm_signedInModel.special_goods_image];
        
        if ([self.qyParm_signedInModel.special_goods_category isEqualToString:kHMD("avatar_frame")]) {

            self.detailLabel.text = [NSString stringWithFormat:@"【头饰】获得头饰%@", self.qyParm_signedInModel.special_goods_name];
        } else if ([self.qyParm_signedInModel.special_goods_category isEqualToString:kHMD("mount")]) {

            self.detailLabel.text = [NSString stringWithFormat:@"【座驾】获得座驾%@", self.qyParm_signedInModel.special_goods_name];
        } else if ([self.qyParm_signedInModel.special_goods_category isEqualToString:kHMD("bubble")]) {

            self.detailLabel.text = [NSString stringWithFormat:@"【气泡】获得气泡%@", self.qyParm_signedInModel.special_goods_name];
        }
        
        self.detailLabel.text = [NSString stringWithFormat:@"【积分】获得积分+%@", self.qyParm_signedInModel.score];
        
        self.qyParm_tipsLabel.text = @"提示：可在“我的-个性装扮”查看头饰、座驾、气泡";
    }
    
    
}

- (void)qyFunc_showView {
    
    AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
    
    [delegate.window addSubview:self];
    
    
    self.backgroundColor = [UIColor clearColor];
    self.qyParm_containerImage.alpha = 0;
    
    
    
    
    [UIView animateWithDuration:0.3 animations:^{
        self.qyParm_containerImage.alpha = 1;
    }];
    
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.qyParm_containerImage.alpha = 0;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat containerImageW = kScaleWidth(300);
    CGFloat containerImageH = kScaleWidth(311);
    CGFloat containerImageX = (self.width - containerImageW) * 0.5;
    CGFloat containerImageY = (self.height - containerImageH) * 0.5;
    self.qyParm_containerImage.frame = CGRectMake(containerImageX, containerImageY, containerImageW, containerImageH);
    
    
    CGFloat iconImageW = kScaleWidth(110);
    CGFloat iconImageH = kScaleWidth(110);
    CGFloat iconImageX = (containerImageW - iconImageW) * 0.5;
    CGFloat iconImageY = kScaleWidth(84);
    self.qyParm_iconImage.frame = CGRectMake(iconImageX, iconImageY, iconImageW, iconImageH);
    
    CGFloat detailLabelX = 0;
    CGFloat detailLabelY = self.qyParm_iconImage.bottom + kScaleWidth(19);
    CGFloat detailLabelW = containerImageW - detailLabelX * 2;
    CGFloat detailLabelH = kScaleWidth(15);
    self.detailLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);
    
    CGFloat tipsLabelX = 0;
    CGFloat tipsLabelY = self.detailLabel.bottom + kScaleWidth(32);
    CGFloat tipsLabelW = containerImageW - tipsLabelX * 2;
    CGFloat tipsLabelH = kScaleWidth(13);
    self.qyParm_tipsLabel.frame = CGRectMake(tipsLabelX, tipsLabelY, tipsLabelW, tipsLabelH);
}

@end
