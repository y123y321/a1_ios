
#import "QYCLA_MyInvitationRecordHeaderView.h"


@interface QYCLA_MyInvitationRecordHeaderView ()
@property (nonatomic, weak) UIImageView *containerView;
@property (nonatomic, weak) UILabel *qyParm_totalCountLabel;
@property (nonatomic, weak) UILabel *qyParm_totalTitleLabel;
@property (nonatomic, weak) UILabel *qyParm_effectiveCountLabel;
@property (nonatomic, weak) UILabel *qyParm_effectiveTitleLabel;
@end

@implementation QYCLA_MyInvitationRecordHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
        
        [self qyFunc_setViewDataWithTotal:@"0" effective:@"0"];




    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *containerView = [[UIImageView alloc] init];
    containerView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("my_invitation_background")];

    [self addSubview:containerView];
    self.containerView = containerView;
    
    
    UILabel *qyParm_totalCountLabel = [[UILabel alloc] init];
    qyParm_totalCountLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_totalCountLabel.textColor = kBackgroundColor;
    qyParm_totalCountLabel.font = kGlobelMediumFont(20);
    [containerView addSubview:qyParm_totalCountLabel];
    self.qyParm_totalCountLabel = qyParm_totalCountLabel;
    
    
    UILabel *qyParm_totalTitleLabel = [[UILabel alloc] init];
    qyParm_totalTitleLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_totalTitleLabel.textColor = kBackgroundColor;
    qyParm_totalTitleLabel.font = kGlobelRegularFont(14);
    qyParm_totalTitleLabel.text = @"已邀请人数";
    [containerView addSubview:qyParm_totalTitleLabel];
    self.qyParm_totalTitleLabel = qyParm_totalTitleLabel;
    
    UILabel *qyParm_effectiveCountLabel = [[UILabel alloc] init];
    qyParm_effectiveCountLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_effectiveCountLabel.textColor = kBackgroundColor;
    qyParm_effectiveCountLabel.font = kGlobelMediumFont(20);
    [containerView addSubview:qyParm_effectiveCountLabel];
    self.qyParm_effectiveCountLabel = qyParm_effectiveCountLabel;
    
    
    UILabel *qyParm_effectiveTitleLabel = [[UILabel alloc] init];
    qyParm_effectiveTitleLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_effectiveTitleLabel.textColor = kBackgroundColor;
    qyParm_effectiveTitleLabel.font = kGlobelRegularFont(14);
    qyParm_effectiveTitleLabel.text = @"有效人数";
    [containerView addSubview:qyParm_effectiveTitleLabel];
    self.qyParm_effectiveTitleLabel = qyParm_effectiveTitleLabel;
    
}

- (void)qyFunc_setViewDataWithTotal:(NSString *)qyParm_total effective:(NSString *)effective {
    
    self.qyParm_totalCountLabel.text = [NSString stringWithFormat:@"%@人", qyParm_total];
    
    self.qyParm_effectiveCountLabel.text = [NSString stringWithFormat:@"%@人", effective];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat containerViewX = kScaleWidth(17);
    CGFloat containerViewY = kScaleWidth(15);
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = self.height - containerViewY * 2;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    
    
    CGFloat detailHeight = kScaleWidth(21);
    CGFloat titleHeight = kScaleWidth(16);
    CGFloat margin = kScaleWidth(14);
    
    CGFloat width = containerViewW * 0.5;
    
    CGFloat totalCountLabelX = 0;
    CGFloat totalCountLabelY = (containerViewH - (detailHeight + titleHeight + margin)) * 0.5;
    CGFloat totalCountLabelW = width;
    CGFloat totalCountLabelH = detailHeight;
    self.qyParm_totalCountLabel.frame = CGRectMake(totalCountLabelX, totalCountLabelY, totalCountLabelW, totalCountLabelH);
    
    CGFloat totalTitleLabelX = totalCountLabelX;
    CGFloat totalTitleLabelY = self.qyParm_totalCountLabel.bottom + margin;
    CGFloat totalTitleLabelW = totalCountLabelW;
    CGFloat totalTitleLabelH = titleHeight;
    self.qyParm_totalTitleLabel.frame = CGRectMake(totalTitleLabelX, totalTitleLabelY, totalTitleLabelW, totalTitleLabelH);
    
    
    CGFloat effectiveCountLabelW = width;
    CGFloat effectiveCountLabelX = containerViewW - effectiveCountLabelW;
    CGFloat effectiveCountLabelY = totalCountLabelY;
    CGFloat effectiveCountLabelH = detailHeight;
    self.qyParm_effectiveCountLabel.frame = CGRectMake(effectiveCountLabelX, effectiveCountLabelY, effectiveCountLabelW, effectiveCountLabelH);
    
    
    CGFloat effectiveTitleLabelX = effectiveCountLabelX;
    CGFloat effectiveTitleLabelY = self.qyParm_effectiveCountLabel.bottom + margin;
    CGFloat effectiveTitleLabelW = effectiveCountLabelW;
    CGFloat effectiveTitleLabelH = titleHeight;
    self.qyParm_effectiveTitleLabel.frame = CGRectMake(effectiveTitleLabelX, effectiveTitleLabelY, effectiveTitleLabelW, effectiveTitleLabelH);
}

@end
