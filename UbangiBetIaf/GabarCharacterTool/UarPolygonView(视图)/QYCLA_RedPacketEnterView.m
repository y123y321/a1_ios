
#import "QYCLA_RedPacketEnterView.h"
#import "QYCLA_RedPacketModel.h"
#import "QYCLA_VoiceRoomTool.h"
@interface QYCLA_RedPacketEnterView ()
@property (nonatomic, weak) UIImageView *qyParm_decoration;
@property (nonatomic, weak) UIImageView *qyParm_backImage;
@property (nonatomic, weak) UIImageView *qyParm_coverImage;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_subTitleLabel;
@property (nonatomic, weak) UIButton *qyParm_enterButton;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@end

@implementation QYCLA_RedPacketEnterView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_decoration = [[UIImageView alloc] init];
    qyParm_decoration.image = [QYCLA_Image qyFunc_imageNamed:kHMD("red_packet_home_decoration")];

    [self addSubview:qyParm_decoration];
    self.qyParm_decoration = qyParm_decoration;
    
    UIImageView *qyParm_backImage = [[UIImageView alloc] init];
    qyParm_backImage.userInteractionEnabled = YES;
    qyParm_backImage.image = [QYCLA_Image qyFunc_imageNamed:kHMD("red_packet_home_back")];

    [self addSubview:qyParm_backImage];
    self.qyParm_backImage = qyParm_backImage;
    
    
    UIImageView *qyParm_coverImage = [[UIImageView alloc] init];
    qyParm_coverImage.layer.masksToBounds = YES;
    qyParm_coverImage.layer.cornerRadius = kScaleWidth(5);
    qyParm_coverImage.layer.borderWidth = kScaleWidth(2);
    qyParm_coverImage.layer.borderColor = kColor(0xffffff).CGColor;
    qyParm_coverImage.contentMode = UIViewContentModeScaleAspectFill;
    [qyParm_backImage addSubview:qyParm_coverImage];
    self.qyParm_coverImage = qyParm_coverImage;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = kGlobelMediumFont(20);
    titleLabel.textColor = kColor(0xFFFC20);
    [qyParm_backImage addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *qyParm_subTitleLabel = [[UILabel alloc] init];
    qyParm_subTitleLabel.font = kGlobelRegularFont(13);
    qyParm_subTitleLabel.textColor = kColor(0xFFFFFF);
    [qyParm_backImage addSubview:qyParm_subTitleLabel];
    self.qyParm_subTitleLabel = qyParm_subTitleLabel;
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_packet_home_close")] forState:UIControlStateNormal];

    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_packet_home_close")] forState:UIControlStateHighlighted];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    
    UIButton *qyParm_enterButton = [[UIButton alloc] init];
    [qyParm_enterButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_packet_home_enter")] forState:UIControlStateNormal];

    [qyParm_enterButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_packet_home_enter")] forState:UIControlStateHighlighted];

    [qyParm_enterButton addTarget:self action:@selector(jj_enterRoom) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_backImage addSubview:qyParm_enterButton];
    self.qyParm_enterButton = qyParm_enterButton;
    
    
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_RedPacketModel *)model {
    self.model = model;
    
    [self.qyParm_coverImage qyFunc_setImageWithUrl:model.rand_reward_cover];
    
    self.titleLabel.text = model.rand_reward_name;
    
    self.qyParm_subTitleLabel.text = model.rand_reward_title;
    
}

- (void)jj_enterRoom {
    
    NSInteger r = arc4random_uniform((int)self.model.roomIdArray.count);
    
    NSString *room_id = self.model.roomIdArray[r];
    
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel *qyParm_baseModel) {




        [self qyFunc_hideView];
    }];
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.top = kHeight;
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat decorationX = kScaleWidth(16);
    CGFloat decorationY = 0;
    CGFloat decorationW = kScaleWidth(124.5);
    CGFloat decorationH = kScaleWidth(70.5);
    self.qyParm_decoration.frame = CGRectMake(decorationX, decorationY, decorationW, decorationH);
    
    
    CGFloat backImageW = kScaleWidth(347);
    CGFloat backImageH = kScaleWidth(95.5);
    CGFloat backImageX = (self.width - backImageW) * 0.5;
    CGFloat backImageY = self.height - backImageH;
    self.qyParm_backImage.frame = CGRectMake(backImageX, backImageY, backImageW, backImageH);
    
    
    CGFloat coverImageW = kScaleWidth(54);
    CGFloat coverImageH = kScaleWidth(54);
    CGFloat coverImageX = kScaleWidth(33);
    CGFloat coverImageY = (backImageH - coverImageH) * 0.5;
    self.qyParm_coverImage.frame = CGRectMake(coverImageX, coverImageY, coverImageW, coverImageH);

    
    CGFloat enterButtonW = kScaleWidth(65.5);
    CGFloat enterButtonH = kScaleWidth(65.5);
    CGFloat enterButtonX = backImageW - enterButtonW - kScaleWidth(15);
    CGFloat enterButtonY = (backImageH - enterButtonH) * 0.5;
    self.qyParm_enterButton.frame = CGRectMake(enterButtonX, enterButtonY, enterButtonW, enterButtonH);
    
    
    CGFloat subTitleLabelH = kScaleWidth(17);
    CGFloat titleLabelH = kScaleWidth(23);
    CGFloat margin = kScaleWidth(10);
    
    CGFloat titleLabelX = self.qyParm_coverImage.right + kScaleWidth(12);
    CGFloat titleLabelY = (backImageH - subTitleLabelH - titleLabelH - margin) * 0.5;
    CGFloat titleLabelW = enterButtonX - titleLabelX - kScaleWidth(12);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat subTitleLabelX = titleLabelX;
    CGFloat subTitleLabelY = self.titleLabel.bottom + margin;
    CGFloat subTitleLabelW = titleLabelW;
    self.qyParm_subTitleLabel.frame = CGRectMake(subTitleLabelX, subTitleLabelY, subTitleLabelW, subTitleLabelH);
    
    
    CGFloat closeButtonW = kScaleWidth(12);
    CGFloat closeButtonH = kScaleWidth(12);
    CGFloat closeButtonX = self.qyParm_backImage.right - closeButtonW;
    CGFloat closeButtonY = backImageY - closeButtonH;
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    
}

@end
