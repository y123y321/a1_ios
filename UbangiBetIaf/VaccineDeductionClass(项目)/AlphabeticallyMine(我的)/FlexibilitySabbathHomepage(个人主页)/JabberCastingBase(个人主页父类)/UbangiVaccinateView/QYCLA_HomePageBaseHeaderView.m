
#import "QYCLA_HomePageBaseHeaderView.h"
#import "QYCLA_OnlineStatusView.h"
#import "QYCLA_HomePageBaseEnterRoomView.h"
#import "QYCLA_YYPhotoGroupView.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_FansListController.h"
#import "QYCLA_FollowListController.h"
#import "SDCycleScrollView.h"
#import "SDCollectionViewCell.h"
#import "QYCLA_AvatarView.h"
@interface QYCLA_HomePageBaseHeaderView ()<SDCycleScrollViewDelegate>
@property (nonatomic, weak) SDCycleScrollView *qyParm_cycleView;
@property (nonatomic, weak) UIView *qyParm_maskView;
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIImageView *cardView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@property (nonatomic, weak) UILabel *qyParm_onlineLabel;
@property (nonatomic, weak) QYCLA_AvatarView *qyParm_avatarView;
@property (nonatomic, weak) UIImageView *arrowImageView;
@property (nonatomic, weak) UIImageView *numberIconImageView;
@property (nonatomic, weak) UILabel *qyParm_idLabel;
@property (nonatomic, weak) UIImageView *qyParm_sexImageView;
@property (nonatomic, weak) UIImageView *qyParm_richImageView;
@property (nonatomic, weak) UIImageView *qyParm_charmImageView;
@property (nonatomic, weak) UILabel *qyParm_tipsLabel;
@property (nonatomic, weak) UIView *qyParm_followShadow;
@property (nonatomic, weak) UIButton *qyParm_followButton;
@property (nonatomic, weak) CALayer *line;
@property (nonatomic, weak) UIView *qyParm_fansShadow;
@property (nonatomic, weak) UIButton *qyParm_fansButton;
@property (nonatomic, weak) UIButton *qyParm_dynamicButton;
@property (nonatomic, weak) UILabel *qyParm_textSignatureLabel;
@property (nonatomic, weak) UIImageView *qyParm_textSignatureContainer;
@property (nonatomic, weak) QYCLA_HomePageBaseEnterRoomView *qyParm_roomView;
@property (nonatomic, strong) QYCLA_HomePageBaseHeaderLayout *layout;
@end



@implementation QYCLA_HomePageBaseHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = kColor(0xffffff);
        
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    

    
    SDCycleScrollView *qyParm_cycleView = [SDCycleScrollView cycleScrollViewWithFrame:CGRectZero delegate:self placeholderImage:[QYCLA_Image qyFunc_imageNamed:kHMD("home_page_cycle_default")]];

    qyParm_cycleView.currentPageDotImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_current_dot")];

    qyParm_cycleView.pageDotImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_other_dot")];

    qyParm_cycleView.pageControlBottomOffset = kScaleWidth(140);
    qyParm_cycleView.autoScroll = NO;
    qyParm_cycleView.bannerImageViewContentMode = UIViewContentModeScaleAspectFill;
    qyParm_cycleView.clipsToBounds = true;
    [self addSubview:qyParm_cycleView];
    self.qyParm_cycleView = qyParm_cycleView;
    
    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self addSubview:containerView];
    self.containerView = containerView;
    
    UIImageView *cardView = [[UIImageView alloc] init];
    cardView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_base_card")];

    cardView.userInteractionEnabled = YES;
    [self addSubview:cardView];
    self.cardView = cardView;
    
    QYCLA_AvatarView *qyParm_avatarView = [[QYCLA_AvatarView alloc] init];
    [cardView addSubview:qyParm_avatarView];
    self.qyParm_avatarView = qyParm_avatarView;
    
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)];
    [tap setDelaysTouchesBegan:YES];
    [qyParm_avatarView addGestureRecognizer:tap];
    
    UITapGestureRecognizer *tap2 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)];
    tap2.numberOfTapsRequired = 2;
    [tap requireGestureRecognizerToFail: tap2];
    [qyParm_avatarView addGestureRecognizer:tap2];
    

    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.textColor = kTitleColor222;
    qyParm_nicknameLabel.font = kGlobelMediumFont(22);
    [cardView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    UILabel *qyParm_onlineLab = [UILabel new];
    [qyParm_onlineLab setText:@"在线"];
    qyParm_onlineLab.textColor = kColor(0xffffff);
    qyParm_onlineLab.font = kGlobelRegularFont(9);
    qyParm_onlineLab.backgroundColor = kGreenColor;
    qyParm_onlineLab.layer.masksToBounds = true;
    qyParm_onlineLab.layer.cornerRadius = kScaleWidth(7.5);
    [cardView addSubview:qyParm_onlineLab];
    self.qyParm_onlineLabel = qyParm_onlineLab;

    UIImageView *numberIconImageView = [[UIImageView alloc] init];
    numberIconImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("pretty_number_icon")];

    [cardView addSubview:numberIconImageView];
    self.numberIconImageView = numberIconImageView;
    
    UILabel *qyParm_idLabel = [[UILabel alloc] init];
    qyParm_idLabel.textColor = kTitleColor666;
    qyParm_idLabel.font = kGlobelRegularFont(14);
    [cardView addSubview:qyParm_idLabel];
    self.qyParm_idLabel = qyParm_idLabel;
  
    
    UIImageView *qyParm_sexImageView = [[UIImageView alloc] init];
    [cardView addSubview:qyParm_sexImageView];
    self.qyParm_sexImageView = qyParm_sexImageView;

    UIImageView *qyParm_richImageView = [[UIImageView alloc] init];
    [cardView addSubview:qyParm_richImageView];
    self.qyParm_richImageView = qyParm_richImageView;
    
    UIImageView *qyParm_charmImageView = [[UIImageView alloc] init];
    [cardView addSubview:qyParm_charmImageView];
    self.qyParm_charmImageView = qyParm_charmImageView;
    
    UILabel *qyParm_tipsLabel = [[UILabel alloc] init];
    qyParm_tipsLabel.textColor = kTitleColor666;
    qyParm_tipsLabel.font = kGlobelRegularFont(12);
    [cardView addSubview:qyParm_tipsLabel];
    self.qyParm_tipsLabel = qyParm_tipsLabel;

    UIButton *qyParm_followButton = [[UIButton alloc] init];
    [qyParm_followButton setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    qyParm_followButton.backgroundColor = kColor(0xffffff);
    qyParm_followButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_followButton addTarget:self action:@selector(qyFunc_touchFollow) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_followButton];
    self.qyParm_followButton = qyParm_followButton;
    

    
    UIButton *qyParm_fansButton = [[UIButton alloc] init];
    [qyParm_fansButton setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    qyParm_fansButton.backgroundColor = kColor(0xffffff);
    qyParm_fansButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_fansButton addTarget:self action:@selector(qyFunc_touchFans) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_fansButton];
    self.qyParm_fansButton = qyParm_fansButton;
    
    CALayer *line = [CALayer layer];
    line.backgroundColor = kTitleColor999.CGColor;
    [containerView.layer addSublayer:line];
    self.line = line;
    
    
    UILabel *qyParm_textSignatureLabel = [[UILabel alloc] init];
    qyParm_textSignatureLabel.textColor = kTitleColor666;
    qyParm_textSignatureLabel.font = kGlobelRegularFont(12);
    qyParm_textSignatureLabel.numberOfLines = 0;
    [containerView addSubview:qyParm_textSignatureLabel];
    self.qyParm_textSignatureLabel = qyParm_textSignatureLabel;
    
    
    QYCLA_HomePageBaseEnterRoomView *qyParm_roomView = [[QYCLA_HomePageBaseEnterRoomView alloc] init];
    qyParm_roomView.hidden = YES;
    [cardView addSubview:qyParm_roomView];
    self.qyParm_roomView = qyParm_roomView;
    
}

- (void)qyFunc_setViewDataWithLayout:(QYCLA_HomePageBaseHeaderLayout *)layout {
    self.layout = layout;
    
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
    [self.qyParm_avatarView qyFunc_setViewDataWithAvatarUrl:self.layout.qyParm_baseModel.user_avatar decorationUrl:self.layout.qyParm_baseModel.user_frame_source WithSvgaUrl:self.layout.qyParm_baseModel.user_avatar_frame_svga];
    
    self.qyParm_nicknameLabel.text = self.layout.nickname;
    
    if ([layout.qyParm_baseModel.user_written_off_flg isEqualToString:@"Y"]) {




        self.qyParm_cycleView.placeholderImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_cycle_ logout_default")];

        self.qyParm_cycleView.imageURLStringsGroup = @[@""];




        self.qyParm_sexImageView.hidden = YES;
        self.qyParm_onlineLabel.hidden = YES;
        self.numberIconImageView.hidden = YES;
        self.qyParm_richImageView.hidden = YES;
        self.qyParm_charmImageView.hidden = YES;
        self.qyParm_roomView.hidden = YES;
        self.qyParm_followButton.hidden = YES;
        self.qyParm_fansButton.hidden = YES;
        self.qyParm_textSignatureLabel.hidden = YES;
        self.line.hidden = YES;
        self.qyParm_tipsLabel.hidden = NO;
        
        
        self.qyParm_tipsLabel.text = @"该用户已经主动注销帐号";
        
        return;
    } else if ([layout.qyParm_baseModel.user_login_forbid_flg isEqualToString:@"Y"]) {




        self.qyParm_cycleView.placeholderImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_cycle_forbbiden_default")];

        self.qyParm_cycleView.imageURLStringsGroup = @[@""];




        
        self.qyParm_sexImageView.hidden = YES;
        self.qyParm_onlineLabel.hidden = YES;
        self.numberIconImageView.hidden = YES;
        self.qyParm_richImageView.hidden = YES;
        self.qyParm_charmImageView.hidden = YES;
        self.qyParm_roomView.hidden = YES;
        self.qyParm_followButton.hidden = YES;
        self.qyParm_fansButton.hidden = YES;
        self.qyParm_textSignatureLabel.hidden = YES;
        self.line.hidden = YES;
        self.qyParm_tipsLabel.hidden = NO;
        
       
        self.qyParm_tipsLabel.text = @"该用户已被关进小黑屋";
        
        return;
    }
    
    self.qyParm_tipsLabel.hidden = YES;;
    
    NSArray *imageArray = layout.qyParm_baseModel.user_image;
    
    
    
    if (imageArray.count > 0) {
        NSMutableArray *array = [NSMutableArray array];
        for (QYCLA_EditAlbumModel *model in imageArray) {
            [array addObject:model.user_image_url];
        }
        self.qyParm_cycleView.imageURLStringsGroup = array;

    
    } else {

        self.qyParm_cycleView.imageURLStringsGroup = @[@""];




        

    
    }
    
    
 
   
    self.qyParm_nicknameLabel.text = self.layout.nickname;
    

    self.qyParm_onlineLabel.hidden = YES;

    self.qyParm_idLabel.text = self.layout.qyParm_idString;
    
    self.numberIconImageView.hidden = ![self.layout.qyParm_baseModel.user_number qyFunc_isSpecialNumber];
   
    self.qyParm_sexImageView.image = [QYCLA_Image qyFunc_imageNamed:self.layout.qyParm_sex];
    
    self.qyParm_richImageView.image = [QYCLA_Image qyFunc_imageNamed:self.layout.qyParm_rich];
    
    self.qyParm_charmImageView.image = [QYCLA_Image qyFunc_imageNamed:self.layout.qyParm_charm];
    
    
    [self qyFunc_setButtonArributedWithButton:self.qyParm_followButton totalString:self.layout.qyParm_follow rangeString:@"关注"];
    
    [self qyFunc_setButtonArributedWithButton:self.qyParm_fansButton totalString:self.layout.qyParm_fans rangeString:@"粉丝"];
 
    self.qyParm_textSignatureLabel.text = layout.qyParm_textSignature;
    
    if (layout.qyParm_baseModel.user_enter_room.room_id.isNotBlank && ![layout.qyParm_baseModel.user_enter_room.room_id isEqualToString:@"0"]) {




        self.qyParm_roomView.hidden = NO;
        [self.qyParm_roomView qyFunc_setViewDataWithModel:layout.qyParm_baseModel];
    } else {
        self.qyParm_roomView.hidden = YES;
    }

    
    
}


- (void)qyFunc_tapAvatar {
    NSMutableArray *items = [NSMutableArray new];
    
    YYPhotoGroupItem *item = [YYPhotoGroupItem new];
    UIView *qyParm_fromView = self.qyParm_avatarView.qyParm_avatarImageView;
    item.qyParm_thumbView = self.qyParm_avatarView.qyParm_avatarImageView;
    item.qyParm_largeImageURL = [NSURL URLWithString:self.layout.qyParm_baseModel.user_avatar];
    [items addObject:item];

    QYCLA_YYPhotoGroupView *view = [[QYCLA_YYPhotoGroupView alloc] initWithGroupItems:items];
    [view qyFunc_presentFromImageView:qyParm_fromView toContainer:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController.tabBarController.view animated:YES completion:nil];
    
}

- (void)qyFunc_touchFollow {
    
    QYCLA_FollowListController *qyParm_follow = [[QYCLA_FollowListController alloc] init];
    qyParm_follow.user_id = self.layout.qyParm_baseModel.user_id;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_follow animated:YES];
    
}

- (void)qyFunc_touchFans {
    
    QYCLA_FansListController *qyParm_fans = [[QYCLA_FansListController alloc] init];
    qyParm_fans.user_id = self.layout.qyParm_baseModel.user_id;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_fans animated:YES];
    
}

- (void)qyFunc_touchDynamic {
    
    
    
}


- (void)qyFunc_deallocView {
    [self.qyParm_roomView qyFunc_deallocView];
}



- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index{
    
    
    
    NSArray *imageArray = self.layout.qyParm_baseModel.user_image;
    
    if (imageArray.count <= 0) {
        return;
    }
    
    UIView *qyParm_fromView = nil;
    
    NSMutableArray *items = [NSMutableArray new];
    
 
    
    for (NSInteger i = 0; i < imageArray.count; i++) {
        QYCLA_EditAlbumModel *model = imageArray[i];
        

        
        SDCollectionViewCell * cell = (SDCollectionViewCell *)[cycleScrollView.mainView cellForItemAtIndexPath:[NSIndexPath indexPathForItem:i inSection:0]];

        UIImageView *imageView = cell.imageView;
        
        YYPhotoGroupItem *item = [YYPhotoGroupItem new];
        item.qyParm_thumbView = imageView;
        item.qyParm_largeImageURL = [NSURL URLWithString:model.user_image_url];
        item.qyParm_largeImageSize = CGSizeMake(kWidth, kHeight);
        [items addObject:item];
        if (i == index) {
            qyParm_fromView = imageView;
        }
        
    }
    
    QYCLA_YYPhotoGroupView *v = [[QYCLA_YYPhotoGroupView alloc] initWithGroupItems:items];
    [v qyFunc_presentFromImageView:qyParm_fromView toContainer:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].view animated:NO completion:nil qyFunc_dismissAnimated:NO];
    kWeakObj(self);
    v.scrollHandler = ^(NSInteger index) {
        kStrongObj(self);
        [self.qyParm_cycleView makeScrollViewScrollToIndex:index];
    };
}


- (void)qyFunc_setButtonArributedWithButton:(UIButton *)button totalString:(NSString *)totalString rangeString:(NSString *)rangeString {
    
    NSMutableAttributedString *qyParm_str = [[NSMutableAttributedString alloc] initWithString:totalString];
    [qyParm_str addAttribute:NSFontAttributeName value:kGlobelMediumFont(14) range:[totalString rangeOfString:rangeString]];
    [qyParm_str addAttribute:NSForegroundColorAttributeName value:kTitleColor666 range:[totalString rangeOfString:rangeString]];
    [button setAttributedTitle:qyParm_str forState:UIControlStateNormal];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_cycleView.frame = self.layout.qyParm_cycleLayout;
    self.qyParm_cycleView.width = floor(self.qyParm_cycleView.width);
    self.qyParm_maskView.frame = self.layout.qyParm_cycleLayout;
    self.cardView.frame = self.layout.qyParm_cardLayout;
 
    self.containerView.frame = self.layout.qyParm_containerLayout;
    
    self.qyParm_nicknameLabel.frame = self.layout.qyParm_nicknameLayout;
    self.qyParm_onlineLabel.frame = self.layout.qyParm_onlineLayout;
    
     CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    CGFloat avatarViewW = self.layout.qyParm_avatarLayout.size.width * scale;
    CGFloat avatarViewH = self.layout.qyParm_avatarLayout.size.height * scale;
    CGFloat avatarViewX = self.layout.qyParm_avatarLayout.origin.x + (self.layout.qyParm_avatarLayout.size.width - avatarViewW) * 0.5;
    CGFloat avatarViewY = self.layout.qyParm_avatarLayout.origin.y + (self.layout.qyParm_avatarLayout.size.height - avatarViewH) * 0.5;
    self.qyParm_avatarView.frame = CGRectMake(avatarViewX, avatarViewY, avatarViewW, avatarViewH);
    
  
    self.qyParm_idLabel.frame = self.layout.qyParm_idLayout;
    self.numberIconImageView.frame = self.layout.numberIconLayout;
    self.qyParm_sexImageView.frame = self.layout.qyParm_sexLayout;
    self.qyParm_richImageView.frame = self.layout.qyParm_richLayout;
    self.qyParm_charmImageView.frame = self.layout.qyParm_charmLayout;
    self.qyParm_tipsLabel.frame = self.layout.qyParm_tipsLayout;
    self.qyParm_followShadow.frame = self.layout.qyParm_followLayout;
    self.qyParm_followButton.frame = self.layout.qyParm_followLayout;
    [self.qyParm_followButton qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
    self.qyParm_fansShadow.frame = self.layout.qyParm_fansLayout;
    self.qyParm_fansButton.frame = self.layout.qyParm_fansLayout;
    [self.qyParm_fansButton qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];

    
    CGFloat lineW = 0.5;
    CGFloat lineH = kScaleWidth(12);
    CGFloat lineX = self.qyParm_followButton.right - lineW * 0.5;
    CGFloat lineY = self.qyParm_followButton.top + (self.qyParm_followButton.height - lineH) * 0.5;
    self.line.frame = CGRectMake(lineX, lineY, lineW, lineH);
    
 
    self.qyParm_textSignatureLabel.frame = self.layout.qyParm_textSignatureLayout;
    self.qyParm_roomView.frame = self.layout.qyParm_enterRoomLayout;
}

@end
