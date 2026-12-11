
#define AVATAR_WIDTH_HEIGHT kScaleWidth(60)

#import "QYCLA_GuardHeaderView.h"

@interface QYCLA_GuardHeaderView ()
@property (nonatomic, weak) UIImageView *qyParm_backgroundImageView;
@property (nonatomic, weak) UIImageView *cardView;
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_countLable;
@end

@implementation QYCLA_GuardHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_backgroundImageView = [[UIImageView alloc] init];
    qyParm_backgroundImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("guard_rank_header_back")];

    [self addSubview:qyParm_backgroundImageView];
    self.qyParm_backgroundImageView = qyParm_backgroundImageView;
    
    UIImageView *cardView = [[UIImageView alloc] init];
    cardView.image = [kHMD("home_page_base_card") qyFunc_defaultCapInsetsResizableImage];

    cardView.userInteractionEnabled = YES;
    [self addSubview:cardView];
    self.cardView = cardView;
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.userInteractionEnabled = YES;
    qyParm_avatarImageView.layer.masksToBounds = YES;
    qyParm_avatarImageView.layer.borderWidth = 2.5;
    qyParm_avatarImageView.layer.borderColor = kThemeColor.CGColor;
    qyParm_avatarImageView.layer.cornerRadius = AVATAR_WIDTH_HEIGHT * 0.5;
    
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)]];
    [cardView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelRegularFont(16);
    [cardView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UILabel *qyParm_countLable = [[UILabel alloc] init];
    qyParm_countLable.textColor = kThemeColor;
    qyParm_countLable.font = kGlobelRegularFont(14);
    qyParm_countLable.text = @"守护人数：0";
    [cardView addSubview:qyParm_countLable];
    self.qyParm_countLable = qyParm_countLable;
    
}

- (void)setQyParm_total_count:(NSString *)qyParm_total_count {
    _qyParm_total_count = qyParm_total_count;
    
    self.qyParm_countLable.text = [NSString stringWithFormat:@"守护人数：%@", qyParm_total_count];
}

- (void)setQyParm_hostModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_hostModel {
    _qyParm_hostModel = qyParm_hostModel;
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:qyParm_hostModel.user_avatar];
    self.titleLabel.text = [NSString stringWithFormat:@"%@的守护团", qyParm_hostModel.user_nickname];
}




- (void)qyFunc_tapAvatar {
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:self.qyParm_hostModel.user_id];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat backgroundImageViewX = 0;
    CGFloat backgroundImageViewY = 0;
    CGFloat backgroundImageViewW = self.width - backgroundImageViewX * 2;
    CGFloat backgroundImageViewH = kScaleWidth(110);
    self.qyParm_backgroundImageView.frame = CGRectMake(backgroundImageViewX, backgroundImageViewY, backgroundImageViewW, backgroundImageViewH);
    
    
    CGFloat cardViewW = kScaleWidth(356);
    CGFloat cardViewH = kScaleWidth(114);
    CGFloat cardViewX = (self.width - cardViewW) * 0.5;
    CGFloat cardViewY = kScaleWidth(20);
    self.cardView.frame = CGRectMake(cardViewX, cardViewY, cardViewW, cardViewH);
    
    
    
    CGFloat avatarImageViewW = AVATAR_WIDTH_HEIGHT;
    CGFloat avatarImageViewH = AVATAR_WIDTH_HEIGHT;
    CGFloat avatarImageViewX = kScaleWidth(26);
    CGFloat avatarImageViewY = (cardViewH - avatarImageViewH) * 0.5;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    
    
    CGFloat titleLabelH = kScaleWidth(18);
    CGFloat countLableH = kScaleWidth(16);
    CGFloat margin = kScaleWidth(13);
    
    CGFloat titleLabelX = self.qyParm_avatarImageView.right + kScaleWidth(14);
    CGFloat titleLabelY = avatarImageViewY + (avatarImageViewH - titleLabelH - countLableH - margin) * 0.5;
    CGFloat titleLabelW = cardViewW - titleLabelX - avatarImageViewX;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat countLableX = titleLabelX;
    CGFloat countLableY = self.titleLabel.bottom + margin;
    CGFloat countLableW = titleLabelW;
    self.qyParm_countLable.frame = CGRectMake(countLableX, countLableY, countLableW, countLableH);
    
}

@end
