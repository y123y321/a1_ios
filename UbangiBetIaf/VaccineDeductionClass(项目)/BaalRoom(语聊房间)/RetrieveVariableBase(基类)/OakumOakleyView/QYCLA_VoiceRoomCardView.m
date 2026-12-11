
#define MAX_LINE 4
#define ITEM_WIDTH   kScaleWidth(75)
#define ITEM_HEIGHT   kScaleWidth(85)
#define COLLECTIONVIEW_INSET_WIDTH  kScaleWidth(20)
#define ITEM_SPACE   0
#define LINE_SPACE   0

#define HEADER_HEIGHT   kScaleWidth(250)

#import "QYCLA_VoiceRoomCardView.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_AvatarView.h"
#import "QYCLA_XZLevelLabelView.h"
#import "QYCLA_XZCardSkillCell.h"

#import "QYCLA_GrabSingViewModel.h"

#import "WHC_AutoLayout.h"
#import "QYCLA_SVGPas.h"
#import "WStarsLevView.h"
#import <ZegoExpressEngine/ZegoExpressEngine.h>

@interface YZEVoiceRoomCardCell : UICollectionViewCell
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;

@end

@implementation YZEVoiceRoomCardCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *iconImageView = [[UIImageView alloc] init];
        [self.contentView addSubview:iconImageView];
        self.iconImageView = iconImageView;
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.textAlignment = NSTextAlignmentCenter;
        titleLabel.font = kGlobelRegularFont(12);
        titleLabel.textColor = kTitleColor666;
        [self.contentView addSubview:titleLabel];
        self.titleLabel = titleLabel;
    }
    return self;
    
}

- (void)qyFunc_setCellDataWithModel:(YZEVoiceRoomCardCellModel *)model {
    
    self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:model.imageNamed];
    
    self.titleLabel.text = model.title;
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat titleLabelH = kScaleWidth(12);
    CGFloat iconImageViewH = kScaleWidth(40);
    CGFloat margin = kScaleWidth(9);
    
    
    
    CGFloat iconImageViewW = kScaleWidth(40);
    CGFloat iconImageViewX = (self.width - iconImageViewW) * 0.5;
    CGFloat iconImageViewY = (self.height - titleLabelH - iconImageViewH - margin) * 0.5;
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = self.iconImageView.bottom + margin;
    CGFloat titleLabelW = self.width;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
}

@end


@interface QYCLA_VoiceRoomCardView ()<UICollectionViewDelegate, UICollectionViewDataSource, UIGestureRecognizerDelegate>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) QYCLA_AvatarView *qyParm_avatarView;
@property (nonatomic, weak) YYLabel *qyParm_nicknameLabel;
@property (nonatomic, strong) YYLabel *qyParm_user_numIdLabel;
@property (nonatomic, strong) QYCLA_XZLevelLabelView *qyParm_labelView;


@property (nonatomic, weak) UICollectionView *collectionView;

@property (nonatomic, weak) UIButton *qyParm_reportButton;

@property (nonatomic, weak) UIButton *qyParm_followButton;
@property (nonatomic, weak) UIButton *qyParm_atButton;
@property (nonatomic, weak) UIButton *qyParm_chatButton;
@property (nonatomic, weak) UIButton *qyParm_datingButton;
@property (nonatomic, weak) UIButton *qyParm_userInfoBtn;
@property (nonatomic, weak) UIButton *qyParm_gifsBtn;

@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@property (nonatomic, strong) NSString *user_id;
@property (nonatomic, assign) BOOL qyParm_canSelect;
@property (nonatomic, strong) YZEVoiceRoomCardModel *qyParm_cardModel;
@property (nonatomic, strong) NSMutableArray *dataSoruceArray;

@property (nonatomic, strong) UIView *bottomView;
@property (nonatomic, strong) UIView *qyParm_headerView;




@property (nonatomic, strong) NSArray *qyParm_buttons;
@property (nonatomic, strong) NSMutableArray *qyParm_lineViews;
@property (nonatomic, strong) UICollectionView *qyParm_skillCollectionView;
@property (nonatomic, strong) NSArray *qyParm_skillDataArr;

@property(nonatomic, assign) BOOL needBtn;

@property (nonatomic, strong) SVGAPlayer *qyParm_bgSvg;

@property(nonatomic, strong) WStarsLevView *levView;
@end


static NSString *const reuseId = @"YZEVoiceRoomCardCell";
@implementation QYCLA_VoiceRoomCardView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_setCollectionViewData];
        
        
        [self qyFunc_showView];
        
        [self qyFunc_addGesture];
        
    }
    return self;
}

- (void)qyFunc_addGesture {
    
    kWeakObj(self);
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
    
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        
        return NO;
    }
    
    return YES;
}

- (void)qyFunc_setUpView {
    
    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = [UIColor clearColor];
    [self addSubview:containerView];
    self.containerView = containerView;
    containerView.frame = CGRectMake(0, kHeight, self.width, HEADER_HEIGHT);
    

    UIView *viewbggg = [UIView new];
    viewbggg.backgroundColor = kColor(0xffffff);;
    viewbggg.layer.cornerRadius = 12;
    [self.containerView addSubview:viewbggg];
    
    SVGAPlayer *plae1 = [SVGAPlayer new];
    plae1.userInteractionEnabled = false;
    self.qyParm_bgSvg = plae1;
    [self.containerView addSubview:plae1];

    UIView *qyParm_headerView = [[UIView alloc] init];
    [self.containerView addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    
    viewbggg.whc_SizeEqualView(qyParm_headerView).whc_CenterToView(CGPointZero, qyParm_headerView);

    
    UIButton *qyParm_reportButton = [UIButton newBtnByPram:kTitleColor999 font:kGlobelRegularFont(12) title:@"举报"];
    qyParm_reportButton.hidden = YES;
    [qyParm_reportButton addTarget:self action:@selector(qyFunc_touchReport) forControlEvents:UIControlEventTouchUpInside];
    [self.qyParm_headerView addSubview:qyParm_reportButton];
    self.qyParm_reportButton = qyParm_reportButton;
    
    QYCLA_AvatarView *qyParm_avatarView = [[QYCLA_AvatarView alloc] init];
    [qyParm_avatarView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(xz_PushUserInfo)]];

    [self.containerView addSubview:qyParm_avatarView];
    self.qyParm_avatarView = qyParm_avatarView;
    
    
    plae1.whc_Size(kWidth, kScaleWidth(280)).whc_CenterToView(CGPointZero, qyParm_avatarView);
    
    
    YYLabel *qyParm_nicknameLabel = [[YYLabel alloc] init];
    qyParm_nicknameLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_nicknameLabel.textVerticalAlignment = YYTextVerticalAlignmentCenter;
    [qyParm_headerView  addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    YYLabel *numId = [[YYLabel alloc] init];
    numId.textColor = kTitleColor666;
    numId.font = kGlobelMediumFont(12);
    numId.textAlignment = NSTextAlignmentCenter;
    [qyParm_headerView addSubview:numId];
    self.qyParm_user_numIdLabel = numId;
    
    
    WStarsLevView *levView = [WStarsLevView new];
    [qyParm_headerView addSubview:levView];
    self.levView = levView;
    
//    [view ksetLevel:@"0"];


    
    self.qyParm_labelView = [[QYCLA_XZLevelLabelView alloc] init];
    [qyParm_headerView addSubview:self.qyParm_labelView];
    
    
    UICollectionViewFlowLayout *skillLayout = [[UICollectionViewFlowLayout alloc] init];
    skillLayout.sectionInset = UIEdgeInsetsMake(0, 8, 0, 8);
    skillLayout.itemSize = CGSizeMake(kScaleWidth(132), kScaleWidth(74));
    skillLayout.minimumLineSpacing = 8;
    skillLayout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    
    UICollectionView *qyParm_skillCollectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:skillLayout];
    qyParm_skillCollectionView.dataSource = self;
    qyParm_skillCollectionView.delegate = self;
    qyParm_skillCollectionView.backgroundColor = kColor(0xffffff);
    qyParm_skillCollectionView.showsHorizontalScrollIndicator = false;
    [qyParm_skillCollectionView registerClass:[QYCLA_XZCardSkillCell class] forCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_XZCardSkillCell")];


    
    [qyParm_headerView addSubview:qyParm_skillCollectionView];
    self.qyParm_skillCollectionView = qyParm_skillCollectionView;
    
    

    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.sectionInset = UIEdgeInsetsMake(0, COLLECTIONVIEW_INSET_WIDTH, 0, COLLECTIONVIEW_INSET_WIDTH);
    layout.itemSize = CGSizeMake(ITEM_WIDTH, ITEM_HEIGHT);
    layout.minimumLineSpacing = LINE_SPACE;
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = kColor(0xffffff);
    collectionView.showsHorizontalScrollIndicator = false;
    [collectionView registerClass:[YZEVoiceRoomCardCell class] forCellWithReuseIdentifier:reuseId];
    
    [qyParm_headerView addSubview:collectionView];
    self.collectionView = collectionView;
    
    
    self.bottomView = [[UIView alloc] init];
    self.bottomView.backgroundColor = [UIColor whiteColor];
    [qyParm_headerView addSubview:self.bottomView];
    

    

    
    UIButton *qyParm_atButton = [UIButton newBtnByPram:kTitleColor222 font:kGlobelMediumFont(14) title:kHMD("@Ta")];

    [qyParm_atButton addTarget:self action:@selector(qyFunc_touchAt) forControlEvents:UIControlEventTouchUpInside];
    [self.bottomView addSubview:qyParm_atButton];
    self.qyParm_atButton = qyParm_atButton;
    
    UIButton *qyParm_chatButton = [UIButton newBtnByPram:kTitleColor222 font:kGlobelMediumFont(14) title:@"私信"];
    [qyParm_chatButton addTarget:self action:@selector(qyFunc_touchChat) forControlEvents:UIControlEventTouchUpInside];
    [self.bottomView addSubview:qyParm_chatButton];
    self.qyParm_chatButton = qyParm_chatButton;
    
    
    UIButton *giftsBtn = [UIButton newBtnByPram:kTitleColor222 font:kGlobelMediumFont(14) title:@"送礼"];
    [giftsBtn addTarget:self action:@selector(xz_gifsUserAction) forControlEvents:UIControlEventTouchUpInside];
    [self.bottomView addSubview:giftsBtn];
    self.qyParm_gifsBtn = giftsBtn;
    
    UIButton *qyParm_followButton = [UIButton newBtnByPram:kThemeColor font:kGlobelMediumFont(14) title:@"关注"];
    [qyParm_followButton setTitleColor:kTitleColor999 forState:UIControlStateSelected];
    [qyParm_followButton setTitle:@"已关注" forState:UIControlStateSelected];
    [qyParm_followButton addTarget:self action:@selector(qyFunc_touchFollow) forControlEvents:(UIControlEventTouchUpInside)];
    [self.bottomView addSubview:qyParm_followButton];
    self.qyParm_followButton = qyParm_followButton;

    
    self.qyParm_buttons = @[giftsBtn,qyParm_followButton];
    
    UIButton *qyParm_datingButton = [UIButton newBtnByPram:kWhiteColor font:kGlobelRegularFont(14) title:@"选Ta为本场心动对象"];
    [qyParm_datingButton setBackgroundColor:kThemeColor];
    [qyParm_datingButton addTarget:self action:@selector(qyFunc_datingSelect) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_headerView addSubview:qyParm_datingButton];
    self.qyParm_datingButton = qyParm_datingButton;
    qyParm_datingButton.hidden = true;

    for (int i = 0; i < 4; i++) {
        UIView *qyParm_lineView = [[UIView alloc] init];
        qyParm_lineView.backgroundColor = kColor(0xCCCCCC);
        [self.bottomView addSubview:qyParm_lineView];
        [self.qyParm_lineViews addObject:qyParm_lineView];
    }
    
    
    UIView *butLine = [UIView new];
    butLine.backgroundColor = kColor(0xf3f3f3);
    [qyParm_headerView addSubview:butLine];

    qyParm_reportButton.whc_RightSpace(kScaleWidth(24)).whc_TopSpace(kScaleWidth(25));
    CGFloat avatarImageViewW = kScaleWidth(52) * [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    qyParm_avatarView.whc_SizeWH(avatarImageViewW).whc_CenterX(0).whc_TopSpaceEqualViewOffset(qyParm_headerView, -avatarImageViewW/2);
    qyParm_nicknameLabel.whc_CenterX(0).whc_TopSpace(kScaleWidth(45));
    
    self.qyParm_user_numIdLabel.whc_CenterX(0).whc_TopSpaceToView(8, self.qyParm_nicknameLabel);
    
    self.levView.whc_CenterX(0).whc_TopSpaceToView(5, self.qyParm_user_numIdLabel);
    
    self.qyParm_labelView.whc_CenterX(0).whc_TopSpaceToView(5, self.levView);
    
    qyParm_skillCollectionView.whc_LeftSpace(0).whc_RightSpace(0).whc_Height(0).whc_TopSpaceToView(6, self.qyParm_labelView);
    collectionView.whc_LeftSpace(0).whc_RightSpace(0).whc_Height(0).whc_TopSpaceToView(kScaleWidth(10), self.qyParm_labelView);
    self.bottomView.whc_BottomSpace(12).whc_Height(69).whc_LeftSpace(0).whc_RightSpace(0);
    butLine.whc_Height(2).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpaceToView(0, self.bottomView);
    self.qyParm_headerView.whc_TopSpace(avatarImageViewW/2).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(-12);
    qyParm_datingButton.whc_Size(kScaleWidth(240), kScaleWidth(40)).whc_CenterX(0).whc_BottomSpaceToView(-kScaleWidth(24), butLine);

    [qyParm_datingButton qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(20)];

}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel data:(NSDictionary *)data {
    self.qyParm_baseModel = qyParm_baseModel;
    if ([data objectForKey:kHMD("needBtn")]) {
        if ([[data objectForKey:kHMD("needBtn")] isEqualToString:@"N"]) {
            self.needBtn = true;
        }
    }else{
        self.needBtn = false;
    }
    if ([[NSString stringWithFormat:@"%@",[data valueForKey:@"user_id"]] isEqualToString:@"0"]) {
        [self qyFunc_hideView];
        return;
    }
    self.user_id = [data valueForKey:@"user_id"];

    self.qyParm_canSelect = [qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagFriend] && self.qyParm_baseModel.is_onSeat == YES && qyParm_baseModel.room_step == YZEVoiceRoomStepTwo;
    self.qyParm_reportButton.hidden = [self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id];
    [self qyFunc_getData];
}



- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;

    parameters[kHMD("to_user_id")] = self.user_id;
    if (!self.qyParm_baseModel.room_id.isNotBlank) {
        return;
    }
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/user") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];

        YZEVoiceRoomCardModel *qyParm_cardModel = [YZEVoiceRoomCardModel qyFunc_modelWithJson:data];
        weakSelf.qyParm_cardModel = qyParm_cardModel;
        [weakSelf qyFunc_setData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [weakSelf qyFunc_hideView];
    }];
}

- (void)qyFunc_setData {
    if (self.qyParm_cardModel.is_last_month_super_user.isNotBlank && [self.qyParm_cardModel.is_last_month_super_user isEqualToString:@"Y"]) {
        [KKPSVG parseUrl:KLocalUserDefault.vipModel.profile_svga completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            self.qyParm_bgSvg.videoItem = videoItem;
            [self.qyParm_bgSvg startAnimation];
        }];
    }else if (self.qyParm_cardModel.profile_svga.isNotBlank){
        [KKPSVG parseUrl:self.qyParm_cardModel.profile_svga completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            self.qyParm_bgSvg.videoItem = videoItem;
            [self.qyParm_bgSvg startAnimation];
        }];
    }
    
    
    [self.qyParm_avatarView qyFunc_setViewDataWithAvatarUrl:self.qyParm_cardModel.user_avatar decorationUrl:self.qyParm_cardModel.user_frame_source WithSvgaUrl:self.qyParm_cardModel.user_avatar_frame_svga];
    UIFont *nicknameFont = kGlobelMediumFont(16);
    NSMutableAttributedString *nickname = [[NSMutableAttributedString alloc] init];
    if ([self.qyParm_cardModel.user_show_new isEqualToString:@"Y"]) {
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[NSString qyFunc_backMenxinImg:self.qyParm_cardModel.user_agent_category] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kNEWUSERICONWIDTH, kNEWUSERICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nickname appendAttributedString:attachText];
        NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];
        [nickname appendAttributedString:blank];
    }
    if (self.qyParm_cardModel.user_nickname.isNotBlank) {
        NSMutableAttributedString *nick = [[NSMutableAttributedString alloc] initWithString:self.qyParm_cardModel.user_nickname];
        nick.yy_font = nicknameFont;
        nick.yy_color = kTitleColor222;
        [nickname appendAttributedString:nick];
    }
    
    NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];
    [nickname appendAttributedString:blank];
    NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:[self.qyParm_cardModel.user_gender qyFunc_returnSexImageNamedWithUserGender]] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kSEXICONWIDTH, kSEXICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
    [nickname appendAttributedString:attachText];
    
    YYTextLayout *layout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(self.containerView.width, MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)] text:nickname];
    self.qyParm_nicknameLabel.textLayout = layout;
    
    [self.qyParm_labelView setLevle:self.qyParm_cardModel.user_rich_level qyParm_user_charm_level:self.qyParm_cardModel.user_charm_level KnighthoodUrl:self.qyParm_cardModel.user_nobility_source titleUrl:self.qyParm_cardModel.user_title_source];
    [self.qyParm_labelView setGuildShow:self.qyParm_cardModel.organization_name withImg:self.qyParm_cardModel.organization_level_icon];

    self.qyParm_labelView.whc_Size(self.qyParm_labelView.size.width, self.qyParm_labelView.size.height);

    NSMutableAttributedString *numId = [[NSMutableAttributedString alloc] init];
    if ([self.qyParm_cardModel.user_number qyFunc_isSpecialNumber]) {
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:kHMD("pretty_number_icon")] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kNUMBERICONWIDTH, kNUMBERICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [numId appendAttributedString:attachText];
        [numId appendAttributedString:blank];
    }
    [numId yy_appendString:kstrForMat(kHMD("ID: "), self.qyParm_cardModel.user_number)];

    numId.yy_font = kGlobelRegularFont(12);
    numId.yy_color = kTitleColor666;
    numId.yy_alignment = NSTextAlignmentCenter;
    
    self.qyParm_user_numIdLabel.attributedText = numId;
    self.qyParm_followButton.userInteractionEnabled = ![self.qyParm_cardModel.user_follow_flg isEqualToString:@"Y"];
    self.qyParm_followButton.selected = [self.qyParm_cardModel.user_follow_flg isEqualToString:@"Y"];


    [self.levView ksetLevel:self.qyParm_cardModel.user_stars];
    self.levView.whc_Size(self.levView.width, self.levView.height);
    if (self.levView.height > 0) {
        self.qyParm_user_numIdLabel.whc_TopSpaceToView(3, self.qyParm_nicknameLabel);
        self.levView.whc_TopSpaceToView(3, self.qyParm_user_numIdLabel);
        self.qyParm_labelView.whc_TopSpaceToView(3, self.levView);
    }
    
    self.qyParm_skillDataArr = @[];
    [self.qyParm_skillCollectionView reloadData];
    if (self.needBtn) {
        [self.dataSoruceArray removeAllObjects];
    }else{
        [self qyFunc_setCollectionViewData];
    }
    [self setFrame];
}

- (void)qyFunc_setCollectionViewData {
    
    [self.dataSoruceArray removeAllObjects];
    
    kWeakObj(self);
    YZEVoiceRoomCardCellModel *cancelAdmin = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:@"room_card_cancel_admin" title:@"取消管理员" qyParm_selectHandler:^{
        kStrongObj(self);
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = self.qyParm_baseModel.room_id;

        parameters[kHMD("to_user_id")] = self.qyParm_cardModel.user_id;
        [QYCLA_CommonRequestManager qyFunc_cancelAdminWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            [self qyFunc_hideView];
        }];
    }];
    
    YZEVoiceRoomCardCellModel *setAdmin = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:@"room_card_cancel_admin" title:@"设置管理员" qyParm_selectHandler:^{
        kStrongObj(self);
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = self.qyParm_baseModel.room_id;

        parameters[kHMD("to_user_id")] = self.qyParm_cardModel.user_id;
        [QYCLA_CommonRequestManager qyFunc_setAdminWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            [self qyFunc_hideView];
        }];
    }];
    
    YZEVoiceRoomCardCellModel *banned = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:@"room_card_cancel_banned" title:@"禁言" qyParm_selectHandler:^{
        kStrongObj(self);
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = self.qyParm_baseModel.room_id;

        parameters[kHMD("to_user_id")] = self.qyParm_cardModel.user_id;
        [QYCLA_CommonRequestManager qyFunc_setForbiddenWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            [self qyFunc_hideView];
        }];
    }];
    
    
    YZEVoiceRoomCardCellModel *cancelBanned = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:@"room_card_cancel_banned_n" title:@"取消禁言" qyParm_selectHandler:^{
        kStrongObj(self);
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = self.qyParm_baseModel.room_id;

        parameters[kHMD("to_user_id")] = self.qyParm_cardModel.user_id;
        [QYCLA_CommonRequestManager qyFunc_cancelForbiddenWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            [self qyFunc_hideView];
        }];
    }];
    
    
    YZEVoiceRoomCardCellModel *openBlack = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:@"room_card_cancel_black" title:@"拉黑" qyParm_selectHandler:^{
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确认在此房间将TA拉黑" leftTitle:@"取消"  rightRititle:@"确认" rightAction:^{
            kStrongObj(self);
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[@"room_id"] = self.qyParm_baseModel.room_id;

            parameters[kHMD("to_user_id")] = self.qyParm_cardModel.user_id;
            [QYCLA_CommonRequestManager qyFunc_roomSetBlackWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
                [self qyFunc_hideView];
            }];
        }];
        
    }];
    
    
    YZEVoiceRoomCardCellModel *cancelBlack = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:@"room_card_cancel_black_n" title:@"取消拉黑" qyParm_selectHandler:^{
        kStrongObj(self);
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = self.qyParm_baseModel.room_id;

        parameters[kHMD("to_user_id")] = self.qyParm_cardModel.user_id;
        [QYCLA_CommonRequestManager qyFunc_roomCancelBlackWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            [self qyFunc_hideView];
            NSMutableDictionary *object = [NSMutableDictionary dictionary];
            object[@"user_id"] = self.qyParm_cardModel.user_id;

            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomCancelBlackNotification object:[object copy]];
        }];
    }];
    
    YZEVoiceRoomCardCellModel *letOnSeat = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:@"room_card_let_on_seat" title:@"抱上麦序" qyParm_selectHandler:^{
        kStrongObj(self);
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagRadio]) {
            [self qyFunc_hideView];
            NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
            parametes[@"user_id"] = self.user_id;

            [QYCLA_MGJRouter openURL:qyParm_MCOCardRadioHostInviteUserRouter withUserInfo:parametes completion:^(id result) {
            }];
        } else {
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[@"room_id"] = self.qyParm_baseModel.room_id;

            parameters[@"user_id"] = self.user_id;

            [QYCLA_CommonRequestManager qyFunc_inviteSeatWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
                [self qyFunc_hideView];
            }];
        }
    }];
    
    YZEVoiceRoomCardCellModel *letOffSeat = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:@"room_card_let_off_seat" title:@"抱下麦序" qyParm_selectHandler:^{
        kStrongObj(self);
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = self.qyParm_baseModel.room_id;

        parameters[@"user_id"] = self.user_id;

        [QYCLA_CommonRequestManager qyFunc_letLeaveSeatWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            [self qyFunc_hideView];
        }];
    }];
    
    YZEVoiceRoomCardCellModel *openMic = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:@"room_card_let_open_mic" title:@"开麦" qyParm_selectHandler:^{
        kStrongObj(self);
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = self.qyParm_baseModel.room_id;

        parameters[kHMD("room_seat_number")] = self.qyParm_cardModel.room_seat_number;
        [QYCLA_CommonRequestManager qyFunc_openSeatMicWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            [self qyFunc_hideView];
        }];
    }];
    
    YZEVoiceRoomCardCellModel *closeMic = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:@"room_card_let_close_mic" title:@"闭麦" qyParm_selectHandler:^{
        kStrongObj(self);
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = self.qyParm_baseModel.room_id;

        parameters[kHMD("room_seat_number")] = self.qyParm_cardModel.room_seat_number;
        [QYCLA_CommonRequestManager qyFunc_closeSeatMicWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            [self qyFunc_hideView];
        }];
    }];
    
    
    YZEVoiceRoomCardCellModel *goOut = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:@"icon_kick" title:@"踢出房间" qyParm_selectHandler:^{
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确认将TA踢出此房间" leftTitle:@"取消"  rightRititle:@"确认" rightAction:^{
            kStrongObj(self);
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[@"room_id"] = self.qyParm_baseModel.room_id;

            parameters[kHMD("to_user_id")] = self.qyParm_cardModel.user_id;
            [QYCLA_CommonRequestManager qyFunc_setKickWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
                [Toast showTipsViewWithString:@"踢出房间成功"];
                [self qyFunc_hideView];
            }];
        }];
    }];
    
    
    BOOL qyParm_selfIsHost = self.qyParm_baseModel.is_onHost;
    BOOL qyParm_isBlack = [self.qyParm_cardModel.room_black_flg isEqualToString:@"Y"];

    BOOL qyParm_isBanned = [self.qyParm_cardModel.room_chat_forbidden_flg isEqualToString:@"Y"];

    BOOL qyParm_isOnSeat = [self.qyParm_cardModel.room_seat_flg isEqualToString:@"Y"];

    BOOL qyParm_isOnMic = [self.qyParm_cardModel.room_seat_voice_flg isEqualToString:@"Y"];

    //设置管理员 和取消管理员
    if(![self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]){
        if ((self.qyParm_baseModel.roleType == YZEUserRoleOwner || self.qyParm_baseModel.roleType == YZEUserRoleSuperAdmin)) {
            if(self.qyParm_cardModel.roleType != YZEUserRoleAdmin){
                [self.dataSoruceArray addObject:setAdmin];
            }else{
                [self.dataSoruceArray addObject:cancelAdmin];
            }
        }
    }

    
    if (qyParm_selfIsHost) {
        if (![self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) { //不是自己的资料
            if (qyParm_isOnSeat == YES) {
                if (![self.dataSoruceArray containsObject:letOffSeat]) {
                    [self.dataSoruceArray addObject:letOffSeat];
                }
            } else {
                //判断只有要空位置就 显示抱人上麦序的位置
                for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in self.qyParm_baseModel.room_seat) {
                    if (![qyParm_seatModel.room_seat_number isEqualToString:@"0"]) {
                        if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                            [self.dataSoruceArray addObject:letOnSeat];
                            break;
                        }
                    }
                }
            }
        }
    } else {
        if(self.qyParm_baseModel.roleType != YZEUserRoleNormal){
            if (![self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
                if (qyParm_isOnSeat == NO) {
                    //判断只有要空位置就 显示抱人上麦序的位置
                    for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in self.qyParm_baseModel.room_seat) {
                        if (![qyParm_seatModel.room_seat_number isEqualToString:@"0"]) {
                            if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                                if (![self.dataSoruceArray containsObject:letOnSeat]) {
                                    [self.dataSoruceArray addObject:letOnSeat];
                                }
                                break;
                            }
                        }
                    }
                }else{
                    if (![self.dataSoruceArray containsObject:letOffSeat]) {
                        [self.dataSoruceArray addObject:letOffSeat];
                    }
                }
            }
        }
    }
    
    //闭麦权限放给管理和房主
    if (qyParm_selfIsHost || self.qyParm_baseModel.roleType == YZEUserRoleAdmin || self.qyParm_baseModel.roleType == YZEUserRoleOwner) {
        if (![self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            if (qyParm_isOnSeat == YES) {
                if (qyParm_isOnMic == YES) {
                    [self.dataSoruceArray addObject:closeMic];
                } else {
                    [self.dataSoruceArray addObject:openMic];
                }
            }
        }
    }
    
    
    
    if (qyParm_selfIsHost) {
        if (qyParm_isOnSeat == YES) {
            YZEVoiceRoomCardCellModel *letOffSeat = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:@"room_card_let_off_seat" title:@"下麦" qyParm_selectHandler:^{
                kStrongObj(self);
                [QYCLA_CommonRequestManager qyFunc_leaveSeatWithRoom_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
                    [self qyFunc_hideView];
                }];
            }];
            NSString *countDownString;
            NSString *countDownImageName;
            if (self.qyParm_cardModel.room_seat_count_down_duration > 0) {
                countDownString = @"取消倒计时";
                countDownImageName = kHMD("room_card_countdown_cancel");
            } else {
                countDownString = @"开始倒计时";
                countDownImageName = kHMD("room_card_countdown_start");
            }
            YZEVoiceRoomCardCellModel *countDown = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:countDownImageName title:countDownString qyParm_selectHandler:^{
                kStrongObj(self);
                [self qyFunc_hideView];
                [QYCLA_YZEGlobalTool qyFunc_showCountDownOptionWithArray:self.qyParm_baseModel.count_down_list seat_number:self.qyParm_cardModel.room_seat_number room_id:self.qyParm_baseModel.room_id qyParm_room_seat_count_down_duration:self.qyParm_cardModel.room_seat_count_down_duration];
            }];
            if (![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]){
                if ([self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
                    [self.dataSoruceArray addObject:letOffSeat];
                }
                [self.dataSoruceArray addObject:countDown];
            }
        }
    }else{
        if ([self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            YZEVoiceRoomCardCellModel *letOffSeat = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:@"room_card_let_off_seat" title:@"下麦" qyParm_selectHandler:^{
                kStrongObj(self);
                [QYCLA_CommonRequestManager qyFunc_leaveSeatWithRoom_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
                    [[ZegoExpressEngine sharedEngine] stopPublishingStream];
                    [self qyFunc_hideView];
                }];
            }];
            [self.dataSoruceArray addObject:letOffSeat];
        }
    }
    
    if (self.qyParm_baseModel.roleType == YZEUserRoleAdmin || self.qyParm_baseModel.roleType == YZEUserRoleOwner){
        if ([self.qyParm_baseModel.room_heart_stat_open_flg isEqualToString:@"Y"]) {

            YZEVoiceRoomCardCellModel *honey = [YZEVoiceRoomCardCellModel qyFunc_modelWithImageNamed:@"room_card_honey_clear" title:@"清空甜心值" qyParm_selectHandler:^{
                kStrongObj(self);
                [self qyFunc_hideView];
                
                [QYCLA_YZEGlobalTool qyFunc_clearSeatHoneyWithSeat_number:self.qyParm_cardModel.room_seat_number room_id:self.qyParm_baseModel.room_id];
            }];
            [self.dataSoruceArray addObject:honey];
        }
    }
    
    if (self.qyParm_baseModel.roleType != YZEUserRoleNormal) {
        if (self.qyParm_baseModel.roleType > self.qyParm_cardModel.roleType && self.qyParm_cardModel.roleType < 3) {
            [self.dataSoruceArray addObject:goOut];
        }
    }
    if (self.qyParm_baseModel.roleType > self.qyParm_cardModel.roleType) {
        if (qyParm_isBanned) {
            [self.dataSoruceArray addObject:cancelBanned];
        } else {
            [self.dataSoruceArray addObject:banned];
        }
        if (qyParm_isBlack) {
            [self.dataSoruceArray addObject:cancelBlack];
        } else {
            [self.dataSoruceArray addObject:openBlack];
        }
    }
    [self.collectionView reloadData];
    
    
}



- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    if ([collectionView isEqual:self.qyParm_skillCollectionView]) {
        return self.qyParm_skillDataArr.count;
    } else {
        return self.dataSoruceArray.count;
    }
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    if ([collectionView isEqual:self.qyParm_skillCollectionView]) {
        QYCLA_XZCardSkillCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_XZCardSkillCell") forIndexPath:indexPath];

        
        YZEVoiceRoomCardTechnicianModel *model = self.qyParm_skillDataArr[indexPath.row];
        NSString *coin = [NSString stringWithFormat:@"%@\n%@%@%@",model.skill_name,model.technician_coin,kCoinNameTechnician,model.skill_single_unit];
        [cell setCellViewData:model.technician_screenshot showStr:coin current:[model.current_order_demand_flg isEqualToString:@"Y"]];




        return cell;
    } else {
        
        YZEVoiceRoomCardCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
        
        YZEVoiceRoomCardCellModel *model = self.dataSoruceArray[indexPath.item];
        
        [cell qyFunc_setCellDataWithModel:model];
        
        return cell;
    }
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    if ([collectionView isEqual:self.qyParm_skillCollectionView]) {
        YZEVoiceRoomCardTechnicianModel *model = self.qyParm_skillDataArr[indexPath.row];
        [self qyFunc_hideView];
        NSMutableDictionary *data = [NSMutableDictionary dictionary];
        data[@"user_id"] = self.user_id;



        data[kHMD("technician_id")] = model.technician_id;

        [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchPlaceOrderRouter withUserInfo:[data copy] completion:nil];
        return;
    }
    YZEVoiceRoomCardCellModel *model = self.dataSoruceArray[indexPath.item];
    if (model.qyParm_selectHandler) {
        model.qyParm_selectHandler();
    }
}

- (void)qyFunc_touchReport {
    
    [self qyFunc_hideView];
    
    NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
    userInfo[@"user_id"] = self.user_id;



    userInfo[@"user_nickname"] = self.qyParm_cardModel.user_nickname;


    
    [QYCLA_MGJRouter openURL:qyParm_MCORoomPushToReportRouter withUserInfo:[userInfo copy] completion:^(id result) {
        kLog(@"---%@", result);
    }];
    
    
}
- (void)qyFunc_touchFollow {
    
    [QYCLA_CommonRequestManager qyFunc_followUserWithUser_id:self.user_id qySucHandler:^(id  _Nonnull responseObject) {
        self.qyParm_followButton.userInteractionEnabled = NO;
        self.qyParm_followButton.selected = YES;
    }];
    
    
}


- (void)qyFunc_touchAt {
    [self qyFunc_hideView];
    NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
    userInfo[@"user_id"] = self.user_id;

    userInfo[@"user_nickname"] = self.qyParm_cardModel.user_nickname;

    [QYCLA_MGJRouter openURL:qyParm_MCORoomCardTouchAtRouter withUserInfo:[userInfo copy] completion:^(id result) {
        kLog(@"---%@", result);
    }];
}

- (void)qyFunc_touchChat {
    [self qyFunc_hideView];
    
    kWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/call/strangerMsg" pamameters:@{@"toUserId":self.user_id} qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSString *result = [NSString stringWithFormat:@"%@",data[@"result"]];
        NSString *msg = [NSString stringWithFormat:@"%@",responseObject[@"m"]];

        if ([result isEqualToString:@"1"]) {
            NSDictionary *qyParm_user_bubble_info = [weakSelf.qyParm_cardModel.user_bubble_info yy_modelToJSONObject];
            NSMutableDictionary *data = [NSMutableDictionary dictionary];
            data[@"user_id"] = weakSelf.user_id;
            data[@"user_avatar"] = weakSelf.qyParm_cardModel.user_avatar;
            data[@"user_nickname"] = weakSelf.qyParm_cardModel.user_nickname;
            data[kHMD("user_frame_source")] = weakSelf.qyParm_cardModel.user_frame_source;
            data[kHMD("user_bubble_info")] = qyParm_user_bubble_info;
            [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchPrivateChatRouter withUserInfo:[data copy] completion:nil];
        }else{
            [Toast showTipsViewWithString:msg];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {

    } showLoading:true];
}

- (void)xz_PushUserInfo {
    [self qyFunc_hideView];
    NSMutableDictionary *data = [NSMutableDictionary dictionary];
    data[@"user_id"] = self.user_id;

    [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchHomePageRouter withUserInfo:[data copy] completion:nil];
}

- (void)xz_gifsUserAction {
    [self qyFunc_hideView];
    NSMutableDictionary *data = [NSMutableDictionary dictionary];
    data[@"user_id"] = self.user_id;

    data[@"user_avatar"] = self.qyParm_cardModel.user_avatar;

    data[@"user_nickname"] = self.qyParm_cardModel.user_nickname;

    data[kHMD("is_card")] = @(1);
    data[@"room_id"] = self.qyParm_baseModel.room_id;

    [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchGiftRouter withUserInfo:[data copy] completion:nil];
}

- (void)qyFunc_datingSelect {
    [self qyFunc_hideView];
    [QYCLA_CommonRequestManager qyFunc_chooseCoupleWithSeat_number:self.qyParm_cardModel.room_seat_number room_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
    }];
}

- (void)qyFunc_showView {
    self.backgroundColor = [UIColor clearColor];
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
        self.backgroundColor = kRGBColor(0x000000, 0.3);
    }];
}


- (void)qyFunc_hideView {
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = [UIColor clearColor];
        self.containerView.top = self.height;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}


- (NSMutableArray *)dataSoruceArray {
    
    if (!_dataSoruceArray) {
        _dataSoruceArray = [NSMutableArray array];
    }
    return _dataSoruceArray;
}

- (NSArray *)qyParm_skillDataArr{
    if (!_qyParm_skillDataArr) {
        _qyParm_skillDataArr = @[];
    }
    return _qyParm_skillDataArr;
}


- (void)setFrame {

    CGFloat containerViewH = HEADER_HEIGHT;
    if (self.dataSoruceArray.count == 0) {
        self.collectionView.whc_Height(0);
    }else{
        self.collectionView.whc_Height(ITEM_HEIGHT);
        containerViewH += ITEM_HEIGHT;
    }
    
    
    self.qyParm_datingButton.hidden = YES;
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive] && self.qyParm_baseModel.is_MyLive) {
        self.qyParm_buttons = @[self.qyParm_gifsBtn];
        if (self.user_id.isNotBlank && ![self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            self.qyParm_buttons = @[self.qyParm_atButton,self.qyParm_chatButton,self.qyParm_gifsBtn,self.qyParm_followButton];
            if (self.qyParm_canSelect == YES && ([self.qyParm_cardModel.room_seat_flg isEqualToString:@"Y"] && ![self.qyParm_cardModel.room_seat_number isEqualToString:@"0"])) {

                self.qyParm_datingButton.hidden = NO;
                containerViewH += kScaleWidth(55);
            } else {
                self.qyParm_datingButton.hidden = YES;
            }
        }
    }else{
        self.qyParm_buttons = @[self.qyParm_gifsBtn];
        if (self.user_id.isNotBlank && ![self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            self.qyParm_buttons = @[self.qyParm_atButton,self.qyParm_chatButton,self.qyParm_gifsBtn,self.qyParm_followButton];
            if (self.qyParm_canSelect == YES && ([self.qyParm_cardModel.room_seat_flg isEqualToString:@"Y"] && ![self.qyParm_cardModel.room_seat_number isEqualToString:@"0"])) {

                self.qyParm_datingButton.hidden = NO;
                containerViewH += kScaleWidth(55);
            } else {
                self.qyParm_datingButton.hidden = YES;
            }
        }

    }
    [UIView animateWithDuration:0.2 animations:^{
        self.containerView.height = containerViewH;
        self.containerView.bottom = self.height;
    }];



    
    
    
    
    
    
    
    
    
    [self.qyParm_buttons mas_remakeConstraints:^(MASConstraintMaker *make) {
    }];
    
    if (self.qyParm_buttons.count > 0) {
        if (self.qyParm_buttons.count > 1) {
            [self.qyParm_buttons mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
            
            [self.qyParm_buttons mas_makeConstraints:^(MASConstraintMaker *make) {
                make.height.equalTo(self.bottomView);
                make.centerY.equalTo(self.bottomView);
            }];
        }else{
            [self.qyParm_buttons.firstObject mas_makeConstraints:^(MASConstraintMaker *make) {
                          make.edges.equalTo(self.bottomView);
              }];
            [self.qyParm_lineViews enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
                ((UIView *)obj).hidden = true;
            }];
        }
    }
    
    [self.qyParm_buttons enumerateObjectsUsingBlock:^(UIButton *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (idx == self.qyParm_buttons.count - 1) {
            return;
        }
        UIView *qyParm_lineView = self.qyParm_lineViews[idx];
        [qyParm_lineView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(obj.mas_right);
            make.size.mas_equalTo(CGSizeMake(1, 17));
            make.centerY.equalTo(obj);
        }];
    }];

}

- (void)dealloc {
    kLog(@"---卡片销毁了%@", self);
}

- (NSMutableArray *)qyParm_lineViews {
    if (!_qyParm_lineViews) {
        _qyParm_lineViews = [@[] mutableCopy];
    }
    return _qyParm_lineViews;
}

@end

