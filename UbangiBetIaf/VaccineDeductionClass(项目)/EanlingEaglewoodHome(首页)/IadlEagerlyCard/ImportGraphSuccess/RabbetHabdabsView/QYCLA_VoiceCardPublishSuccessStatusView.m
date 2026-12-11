
#import "QYCLA_VoiceCardPublishSuccessStatusView.h"

@interface QYCLA_VoiceCardPublishSuccessStatusView ()

@property (nonatomic, weak) UIImageView *qyParm_successImageView;
@property (nonatomic, weak) UIImageView *qyParm_dotImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIButton *qyParm_moreButton;

@end
static NSString *const DOT_ANIMATION_KEY = @"DOT_ANIMATION_KEY";
@implementation QYCLA_VoiceCardPublishSuccessStatusView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    
    UIImageView *qyParm_successImageView = [[UIImageView alloc] init];
    qyParm_successImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("voice_card_publish_success_status")];

    [self addSubview:qyParm_successImageView];
    self.qyParm_successImageView = qyParm_successImageView;
    
    
    UIImageView *qyParm_dotImageView = [[UIImageView alloc] init];
    qyParm_dotImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("voice_card_publish_success_dot")];

    [self addSubview:qyParm_dotImageView];
    self.qyParm_dotImageView = qyParm_dotImageView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"发布成功";
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.textColor = kColor(0xffffff);
    titleLabel.font = kGlobelMediumFont(22);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UIButton *qyParm_moreButton = [[UIButton alloc] init];
    [qyParm_moreButton setTitle:@"发现更多声音" forState:UIControlStateNormal];
    [qyParm_moreButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_moreButton.titleLabel.font = kGlobelRegularFont(12);
    qyParm_moreButton.backgroundColor = kRGBColor(0xffffff, 0.2);
    [qyParm_moreButton addTarget:self action:@selector(qyFunc_more) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_moreButton];
    self.qyParm_moreButton = qyParm_moreButton;
    
    [self qyFunc_showDotAnimation];
}





- (void)qyFunc_more {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    [vc.navigationController popToRootViewControllerAnimated:NO];
    
}


- (void)qyFunc_showDotAnimation {

    
    
    CAKeyframeAnimation *qyParm_anim = [CAKeyframeAnimation animation];
    qyParm_anim.keyPath = kHMD("opacity");


    qyParm_anim.values = @[@0, @1, @0];
    
    
    CAAnimationGroup *group = [CAAnimationGroup animation];
    group.animations = @[qyParm_anim];
    group.repeatCount = MAXFLOAT;
    group.duration = 1.5;
    group.removedOnCompletion = NO;
    group.fillMode = kCAFillModeForwards;
    [self.qyParm_dotImageView.layer addAnimation:group forKey:DOT_ANIMATION_KEY];
}


- (void)qyFunc_removeDotAnimation {
    [self.qyParm_dotImageView.layer removeAnimationForKey:DOT_ANIMATION_KEY];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat successImageViewH = kScaleWidth(91);
    CGFloat imageAndTitleMargin = kScaleWidth(22);
    CGFloat titleLabelH = kScaleWidth(25);
    CGFloat titleAndMoreMargin = kScaleWidth(15);
    CGFloat moreButtonH = kScaleWidth(28);
    
    
    CGFloat successImageViewY = (self.height - (successImageViewH + imageAndTitleMargin + titleLabelH + titleAndMoreMargin + moreButtonH)) * 0.5;
    CGFloat successImageViewW = kScaleWidth(128);
    CGFloat successImageViewX = (self.width - successImageViewW) * 0.5;
    self.qyParm_successImageView.frame = CGRectMake(successImageViewX, successImageViewY, successImageViewW, successImageViewH);
    
    
    CGFloat dotImageViewW = kScaleWidth(26);
    CGFloat dotImageViewH = kScaleWidth(27);
    CGFloat dotImageViewX = successImageViewX + kScaleWidth(115);
    CGFloat dotImageViewY = successImageViewY;
    self.qyParm_dotImageView.frame = CGRectMake(dotImageViewX, dotImageViewY, dotImageViewW, dotImageViewH);
    
    
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = self.qyParm_successImageView.bottom + imageAndTitleMargin;
    CGFloat titleLabelW = self.width - titleLabelX * 2;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    
    CGFloat moreButtonY = self.titleLabel.bottom + titleAndMoreMargin;
    CGFloat moreButtonW = kScaleWidth(103);
    CGFloat moreButtonX = (self.width - moreButtonW) * 0.5;
    self.qyParm_moreButton.frame = CGRectMake(moreButtonX, moreButtonY, moreButtonW, moreButtonH);
    [self.qyParm_moreButton qyFunc_cornerAllCornersWithCornerRadius:moreButtonH * 0.5];
    
}

- (void)qyFunc_deallocView {
    [self qyFunc_removeDotAnimation];
}
- (void)dealloc {
    kLog(@"---%@销毁了", self);
}
@end
