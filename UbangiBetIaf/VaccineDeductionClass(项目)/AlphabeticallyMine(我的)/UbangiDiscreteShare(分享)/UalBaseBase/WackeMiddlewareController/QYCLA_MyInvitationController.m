
#import "QYCLA_MyInvitationController.h"
#import "QYCLA_MyShareModel.h"
#import "QYCLA_GradientLabel.h"
#import "QYCLA_MyShareInvitationButton.h"
#import "QYCLA_MyShareEarningController.h"
#import "QYCLA_MyInvitationRecordController.h"
@interface QYCLA_MyInvitationController ()
@property (nonatomic, strong) QYCLA_MyShareModel *qyParm_shareModel;

@property (nonatomic, weak) UIImageView *qyParm_spreadImageView;
@property (nonatomic, weak) UIImageView *qyParm_dotImageView;
@property (nonatomic, weak) UIImageView *qyParm_waveImageView;
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) QYCLA_GradientLabel *titleLabel;
@property (nonatomic, weak) QYCLA_MyShareInvitationButton *qyParm_earningButton;
@property (nonatomic, weak) QYCLA_MyShareInvitationButton *qyParm_peopelButton;
@end

@implementation QYCLA_MyInvitationController

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_spreadImageView = [[UIImageView alloc] init];
    qyParm_spreadImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("my_share_spread")];

    [self addSubview:qyParm_spreadImageView];
    self.qyParm_spreadImageView = qyParm_spreadImageView;
    
    

    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self addSubview:containerView];
    self.containerView = containerView;
    
    

    
    QYCLA_GradientLabel *titleLabel = [[QYCLA_GradientLabel alloc] init];
    titleLabel.qyParm_gradientType = YZEGradientTypeLeftToRight;
    titleLabel.qyParm_gradientColorArrays = @[kColor(0xDF70FF), kColor(0xFF8BC2)];
    titleLabel.text = @"我的邀请";;
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.font = kGlobelMediumFont(16);
    titleLabel.textColor = kColor(0xffffff);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    QYCLA_MyShareInvitationButton *qyParm_earningButton = [[QYCLA_MyShareInvitationButton alloc] init];
    qyParm_earningButton.detailLabel.text = @"推广收益";
    qyParm_earningButton.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("my_share_share")];

    [qyParm_earningButton qyFunc_setDataWithCount:[QYCLA_UserDefaults qyFunc_getUserModel].user_cash unit:kDotName];
    [qyParm_earningButton addTarget:self action:@selector(qyFunc_touchShareEarning) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_earningButton];
    self.qyParm_earningButton = qyParm_earningButton;
    
    
    QYCLA_MyShareInvitationButton *qyParm_peopelButton = [[QYCLA_MyShareInvitationButton alloc] init];
    qyParm_peopelButton.detailLabel.text = @"已邀请人数";
    qyParm_peopelButton.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("my_share_people")];

    [qyParm_peopelButton qyFunc_setDataWithCount:@"0" unit:@"人"];
    [qyParm_peopelButton addTarget:self action:@selector(qyFunc_touchInvitePeople) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_peopelButton];
    self.qyParm_peopelButton = qyParm_peopelButton;
}

- (void)qyFunc_updateViewWithModel:(QYCLA_MyShareModel *)qyParm_shareModel {
    self.qyParm_shareModel = qyParm_shareModel;
    
    [self.qyParm_earningButton qyFunc_setDataWithCount:self.qyParm_shareModel.user_cash unit:kDotName];
    
    [self.qyParm_peopelButton qyFunc_setDataWithCount:self.qyParm_shareModel.user_invite_total unit:@"人"];
    
}

- (void)qyFunc_touchShareEarning {
    
    QYCLA_MyShareEarningController *share = [[QYCLA_MyShareEarningController alloc] init];
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:share animated:YES];
    kWeakObj(self);
    share.qyParm_updateHandler = ^{
        kStrongObj(self);
        
        self.qyParm_shareModel.user_cash = [QYCLA_UserDefaults qyFunc_getUserModel].user_cash;
        
        [self qyFunc_updateViewWithModel:self.qyParm_shareModel];
    };
    
}

- (void)qyFunc_touchInvitePeople {
    
    QYCLA_MyInvitationRecordController *qyParm_myInvitation = [[QYCLA_MyInvitationRecordController alloc] init];
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_myInvitation animated:YES];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat spreadImageViewW = kScaleWidth(223);
    CGFloat spreadImageViewX = (self.width - spreadImageViewW) * 0.5;
    CGFloat spreadImageViewY = 0;
    CGFloat spreadImageViewH = kScaleWidth(33);
    self.qyParm_spreadImageView.frame = CGRectMake(spreadImageViewX, spreadImageViewY, spreadImageViewW, spreadImageViewH);
    
    
    
    CGFloat containerViewX = kScaleWidth(17);
    CGFloat containerViewY = kScaleWidth(15);
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(126);
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(17)];
    
    CGFloat titleLabelW = kScaleWidth(203);
    CGFloat titleLabelX = (self.width - titleLabelW) * 0.5;
    CGFloat titleLabelY = 0;
    CGFloat titleLabelH = kScaleWidth(33);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    [self.titleLabel qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
    
    CGFloat earningButtonX = 0;
    CGFloat earningButtonY = 0;
    CGFloat earningButtonW = containerViewW * 0.5;
    CGFloat earningButtonH = containerViewH - earningButtonY * 0.5;
    self.qyParm_earningButton.frame = CGRectMake(earningButtonX, earningButtonY, earningButtonW, earningButtonH);
    
    
    CGFloat peopelButtonW = earningButtonW;
    CGFloat peopelButtonX = containerViewW - peopelButtonW;
    CGFloat peopelButtonY = earningButtonY;
    CGFloat peopelButtonH = earningButtonH;
    self.qyParm_peopelButton.frame = CGRectMake(peopelButtonX, peopelButtonY, peopelButtonW, peopelButtonH);
    
}

@end
