
#define MAX_LINE 4
#define ITEM_WIDTH   kScaleWidth(75)
#define ITEM_HEIGHT   kScaleWidth(85)
#define COLLECTIONVIEW_INSET_WIDTH  kScaleWidth(20)
#define ITEM_SPACE   0
#define LINE_SPACE   0

#define HEADER_HEIGHT   kScaleWidth(360)
#define FOOTER_HEIGHT   kScaleWidth(45)

#import "QYCLA_UserPersonalDataCardView.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_AvatarView.h"
#import "QYCLA_XZLevelLabelView.h"
#import "WStarsLevView.h"
#import "WHC_AutoLayout.h"

@interface YZEUserPersonalDataCardCellModel : NSObject

@property (nonatomic, copy) NSString *imageNamed;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) void (^qyParm_selectHandler)(void);

@end

@implementation YZEUserPersonalDataCardCellModel

+ (instancetype)qyFunc_modelWithImageNamed:(NSString *)imageNamed title:(NSString *)title qyParm_selectHandler:(void (^)(void))qyParm_selectHandler {
    
    YZEUserPersonalDataCardCellModel *model = [[YZEUserPersonalDataCardCellModel alloc] init];
    model.imageNamed = imageNamed;
    model.title = title;
    model.qyParm_selectHandler = qyParm_selectHandler;
    
    return model;
}

@end

@interface YZEUserPersonalDataCardCell : UICollectionViewCell
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;

@end

@implementation YZEUserPersonalDataCardCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *iconImageView = [[UIImageView alloc] init];
        [self.contentView addSubview:iconImageView];
        self.iconImageView = iconImageView;
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.textAlignment = NSTextAlignmentCenter;
        titleLabel.font = kGlobelRegularFont(10);
        titleLabel.textColor = kTitleColor222;
        [self.contentView addSubview:titleLabel];
        self.titleLabel = titleLabel;
    }
    return self;
    
}

- (void)qyFunc_setCellDataWithModel:(YZEUserPersonalDataCardCellModel *)model {
    
    self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:model.imageNamed];
    
    self.titleLabel.text = model.title;
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat titleLabelH = kScaleWidth(12);
    CGFloat iconImageViewH = kScaleWidth(35);
    CGFloat margin = kScaleWidth(9);
    
    
    
    CGFloat iconImageViewW = kScaleWidth(35);
    CGFloat iconImageViewX = (self.width - iconImageViewW) * 0.5;
    CGFloat iconImageViewY = (self.height - titleLabelH - iconImageViewH - margin) * 0.5;
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = self.iconImageView.bottom + margin;
    CGFloat titleLabelW = self.width;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
}

@end

@interface QYCLA_UserPersonalDataCardView ()<UICollectionViewDelegate, UICollectionViewDataSource, UIGestureRecognizerDelegate>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_reportButton;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) QYCLA_AvatarView *qyParm_avatarView;
@property (nonatomic, weak) YYLabel *qyParm_nicknameLabel;
@property (nonatomic, weak) UIImageView *numberIconImageView;
@property (nonatomic, weak) UIImageView *qyParm_richImageView;
@property (nonatomic, weak) UIImageView *qyParm_charmImageView;
@property (nonatomic, weak) CALayer *qyParm_firstLine;
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, weak) CALayer *qyParm_secondLine;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_followButton;
@property (nonatomic, weak) CALayer *qyParm_buttonFirstLine;
@property (nonatomic, weak) CALayer *qyParm_buttonsecondLine;
@property (nonatomic, weak) UIButton *qyParm_atButton;
@property (nonatomic, weak) UIButton *qyParm_chatButton;
@property (nonatomic, strong) QYCLA_UserModel *qyParm_userModel;
@property (nonatomic, strong) NSMutableArray *dataSoruceArray;

@property (nonatomic, weak) UIButton *qyParm_userInfoBtn;

@property (nonatomic, weak) UIButton *qyParm_gifsBtn;


@property (nonatomic, assign) BOOL qyParm_canSelect;
@property (nonatomic, strong) UIView *bottomView;

@property (nonatomic, strong) UIView *qyParm_headerView;

@property (nonatomic, strong) UIImageView *qyParm_bgImgView;

@property (nonatomic, strong) UIView *qyParm_cofigView;

@property (nonatomic, strong) YYLabel *qyParm_user_numIdLabel;

@property (nonatomic, strong) QYCLA_XZLevelLabelView *qyParm_labelView;

@property (nonatomic, strong) NSArray *qyParm_buttons;

@property (nonatomic, strong) NSMutableArray *qyParm_lineViews;

@property(nonatomic, strong) WStarsLevView *levView;

@end


static NSString *const reuseId = @"YZEUserPersonalDataCardCell";
@implementation QYCLA_UserPersonalDataCardView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_setCollectionViewData];
        
        [self setFrame];
        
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
    
    UIView *qyParm_headerView = [[UIView alloc] init];
    qyParm_headerView.backgroundColor = kColor(0xffffff);;
    [self.containerView addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    
    UIImageView *qyParm_bgImg = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("gif_bg")]];

    [self.qyParm_headerView addSubview:qyParm_bgImg];
    self.qyParm_bgImgView = qyParm_bgImg;
    
    UIView *qyParm_cofigView = [[UIView alloc] init];
    qyParm_cofigView.backgroundColor = kColor(0xffffff);;
    [self.qyParm_headerView addSubview:qyParm_cofigView];
    self.qyParm_cofigView = qyParm_cofigView;
    
    QYCLA_CustomButton *qyParm_reportButton = [[QYCLA_CustomButton alloc] init];
    qyParm_reportButton.qyParm_customType = YZECustomTypeTitleRightImageLeftLeft;
    qyParm_reportButton.start = 0;
    qyParm_reportButton.margin = kScaleWidth(2);
    [qyParm_reportButton setTitle:@"举报" forState:UIControlStateNormal];
    [qyParm_reportButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_card_report")] forState:UIControlStateNormal];

    [qyParm_reportButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    qyParm_reportButton.hidden = YES;
    [qyParm_reportButton addTarget:self action:@selector(qyFunc_touchReport) forControlEvents:UIControlEventTouchUpInside];
    qyParm_reportButton.titleLabel.font =kGlobelRegularFont(11);
    [self.qyParm_headerView addSubview:qyParm_reportButton];
    self.qyParm_reportButton = qyParm_reportButton;
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("setting-dis")] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    
    QYCLA_AvatarView *qyParm_avatarView = [[QYCLA_AvatarView alloc] init];
    [self.qyParm_headerView addSubview:qyParm_avatarView];
    self.qyParm_avatarView = qyParm_avatarView;
    
    
    YYLabel *qyParm_nicknameLabel = [[YYLabel alloc] init];
    qyParm_nicknameLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_nicknameLabel.textVerticalAlignment = YYTextVerticalAlignmentCenter;
    [qyParm_cofigView  addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    YYLabel *numId = [[YYLabel alloc] init];
    numId.textColor = kTitleColor666;
    numId.font = kGlobelMediumFont(12);
    numId.textAlignment = NSTextAlignmentCenter;
    [qyParm_cofigView addSubview:numId];
    self.qyParm_user_numIdLabel = numId;
    
    WStarsLevView *levView = [WStarsLevView new];
    [qyParm_cofigView addSubview:levView];
    self.levView = levView;


    self.qyParm_labelView = [[QYCLA_XZLevelLabelView alloc] init];
    [qyParm_cofigView addSubview:self.qyParm_labelView];
    
    
    CALayer *qyParm_firstLine = [CALayer layer];
    qyParm_firstLine.backgroundColor = kLineColor.CGColor;
    [qyParm_cofigView.layer addSublayer:qyParm_firstLine];
    self.qyParm_firstLine = qyParm_firstLine;
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.sectionInset = UIEdgeInsetsMake(0, COLLECTIONVIEW_INSET_WIDTH, 0, COLLECTIONVIEW_INSET_WIDTH);
    layout.itemSize = CGSizeMake(ITEM_WIDTH, ITEM_HEIGHT);
    layout.minimumLineSpacing = LINE_SPACE;
    layout.minimumInteritemSpacing = (self.width - layout.sectionInset.left - layout.sectionInset.right - ITEM_WIDTH * MAX_LINE) / (MAX_LINE - 1);
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView registerClass:[YZEUserPersonalDataCardCell class] forCellWithReuseIdentifier:reuseId];
    
    [qyParm_cofigView addSubview:collectionView];
    self.collectionView = collectionView;
    
    
    self.bottomView = [[UIView alloc] init];
    self.bottomView.backgroundColor = [UIColor whiteColor];
    [containerView addSubview:self.bottomView];
    
    
    QYCLA_CustomButton *qyParm_followButton = [[QYCLA_CustomButton alloc] init];
    qyParm_followButton.qyParm_customType = YZECustomTypeTitleRightImageLeftCenter;
    qyParm_followButton.margin = kScaleWidth(6);
    kCornerViewBorderRadius(qyParm_followButton, kScaleWidth(34/2), 1, kRedColor);
    [qyParm_followButton.titleLabel setFont:kGlobelRegularFont(12)];
    [qyParm_followButton setTitleColor:kRedColor forState:UIControlStateNormal];
    [qyParm_followButton setTitleColor:kTitleColor999 forState:UIControlStateSelected];
    [qyParm_followButton setTitle:@"关注" forState:UIControlStateNormal];
    [qyParm_followButton setTitle:@"已关注" forState:UIControlStateSelected];
    [qyParm_followButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("followbtn_yes")] forState:UIControlStateSelected];

    [qyParm_followButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("followbtn_no")] forState:UIControlStateNormal];

    [qyParm_followButton addTarget:self action:@selector(qyFunc_touchFollow) forControlEvents:(UIControlEventTouchUpInside)];
    [qyParm_cofigView addSubview:qyParm_followButton];
    self.qyParm_followButton = qyParm_followButton;
    
    UIButton *qyParm_atButton = [[UIButton alloc] init];
    [qyParm_atButton setTitle:kHMD("@Ta") forState:UIControlStateNormal];


    [qyParm_atButton setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    qyParm_atButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_atButton addTarget:self action:@selector(qyFunc_touchAt) forControlEvents:UIControlEventTouchUpInside];
    [self.bottomView addSubview:qyParm_atButton];
    self.qyParm_atButton = qyParm_atButton;
    
    UIButton *qyParm_chatButton = [[UIButton alloc] init];
    [qyParm_chatButton setTitle:@"私信" forState:UIControlStateNormal];
    [qyParm_chatButton setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    qyParm_chatButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_chatButton addTarget:self action:@selector(qyFunc_touchChat) forControlEvents:UIControlEventTouchUpInside];
    [self.bottomView addSubview:qyParm_chatButton];
    self.qyParm_chatButton = qyParm_chatButton;
    
    UIButton *qyParm_userInfoBtn = [[UIButton alloc] init];
    [qyParm_userInfoBtn setTitle:@"主页" forState:UIControlStateNormal];
    [qyParm_userInfoBtn setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    qyParm_userInfoBtn.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_userInfoBtn addTarget:self action:@selector(xz_PushUserInfo) forControlEvents:UIControlEventTouchUpInside];
    [self.bottomView addSubview:qyParm_userInfoBtn];
    self.qyParm_userInfoBtn = qyParm_userInfoBtn;
    
    UIButton *giftsBtn = [[UIButton alloc] init];
    [giftsBtn setTitle:@"送礼" forState:UIControlStateNormal];
    [giftsBtn setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    giftsBtn.titleLabel.font = kGlobelRegularFont(14);
    [giftsBtn addTarget:self action:@selector(xz_gifsUserAction) forControlEvents:UIControlEventTouchUpInside];
    [self.bottomView addSubview:giftsBtn];
    self.qyParm_gifsBtn = giftsBtn;
    
    self.qyParm_buttons = @[qyParm_userInfoBtn,giftsBtn];
    
    
    for (int i = 0; i < 4; i++) {
        UIView *qyParm_lineView = [[UIView alloc] init];
        qyParm_lineView.backgroundColor = kColor(0xCCCCCC);
        [self.bottomView addSubview:qyParm_lineView];
        [self.qyParm_lineViews addObject:qyParm_lineView];
    }
    
}

- (void)setUser_id:(NSString *)user_id {
    _user_id = user_id;
    
    self.qyParm_reportButton.hidden = [self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id];
    
    [self qyFunc_getData];
    
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = self.user_id;

    
    [QYCLA_CommonRequestManager qyFunc_getUserInfoWithUser_id:self.user_id qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        self.qyParm_userModel = [QYCLA_UserModel qyFunc_modelWithJson:data];
        
        [self qyFunc_setData];
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
    
    
}

- (void)qyFunc_setData {
    
    [self.qyParm_avatarView qyFunc_setViewDataWithAvatarUrl:self.qyParm_userModel.user_avatar decorationUrl:self.qyParm_userModel.user_frame_source WithSvgaUrl:self.qyParm_userModel.user_avatar_frame_svga];
    
    
    UIFont *nicknameFont = kGlobelRegularFont(14);
    
    NSMutableAttributedString *nickname = [[NSMutableAttributedString alloc] init];
    
    if ([self.qyParm_userModel.user_show_new isEqualToString:@"Y"]) {




        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[NSString qyFunc_backMenxinImg:self.qyParm_userModel.user_agent_category] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kNEWUSERICONWIDTH, kNEWUSERICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];

        [nickname appendAttributedString:attachText];
        
        NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];




        
        [nickname appendAttributedString:blank];
        
    }
    if (self.qyParm_userModel.user_nickname.isNotBlank) {
        
        NSMutableAttributedString *nick = [[NSMutableAttributedString alloc] initWithString:self.qyParm_userModel.user_nickname];
        nick.yy_font = nicknameFont;
        nick.yy_color = kTitleColor222;
        
        [nickname appendAttributedString:nick];
        
    }
    
    NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];




    
    [nickname appendAttributedString:blank];
    
    NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:[self.qyParm_userModel.user_gender qyFunc_returnSexImageNamedWithUserGender]] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kSEXICONWIDTH, kSEXICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
    [nickname appendAttributedString:attachText];
    
    
    
    YYTextLayout *layout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(self.containerView.width, MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)] text:nickname];
    
    self.qyParm_nicknameLabel.textLayout = layout;
    
    [self.qyParm_labelView setLevle:self.qyParm_userModel.user_rich_level qyParm_user_charm_level:self.qyParm_userModel.user_charm_level KnighthoodUrl:self.qyParm_userModel.user_nobility_source titleUrl:self.qyParm_userModel.user_title_source];
    
    NSMutableAttributedString *numId = [[NSMutableAttributedString alloc] init];
    
    if ([self.qyParm_userModel.user_number qyFunc_isSpecialNumber]) {
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:kHMD("pretty_number_icon")] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kNUMBERICONWIDTH, kNUMBERICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];

        [numId appendAttributedString:attachText];
        [numId appendAttributedString:blank];
    }
    [numId yy_appendString:kstrForMat(kHMD("ID: "), self.qyParm_userModel.user_number)];


    
    numId.yy_font = kGlobelMediumFont(12);
    numId.yy_color = kTitleColor666;
    numId.yy_alignment = NSTextAlignmentCenter;

    self.qyParm_user_numIdLabel.attributedText = numId;
    
    

    self.qyParm_followButton.userInteractionEnabled = ![self.qyParm_userModel.user_follow_flg isEqualToString:@"Y"];




    self.qyParm_followButton.selected = [self.qyParm_userModel.user_follow_flg isEqualToString:@"Y"];




    if ([self.qyParm_userModel.user_follow_flg isEqualToString:@"Y"]) {




        self.qyParm_followButton.layer.borderColor = kTitleColor999.CGColor;
    } else {
        self.qyParm_followButton.layer.borderColor = kRedColor.CGColor;
    }
    
    
    [self qyFunc_setCollectionViewData];
    
    
    [self.levView ksetLevel:self.qyParm_userModel.user_stars];
    
    [self setFrame];
}

- (void)qyFunc_setCollectionViewData {
    
    [self.dataSoruceArray removeAllObjects];
    
    
    kWeakObj(self);





    
    
    
    [self.collectionView reloadData];
    
    CGFloat containerViewW = self.width - (kScaleWidth(76));
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    
    NSInteger column = (self.dataSoruceArray.count + MAX_LINE - 1) / MAX_LINE;
    
    CGFloat collectionViewH = 0;
    if (column > 0) {
        collectionViewH = column * (ITEM_HEIGHT + LINE_SPACE) - LINE_SPACE;
    }
    
    CGFloat collectionViewY = HEADER_HEIGHT;
    CGFloat collectionViewW = containerViewW;
    CGFloat collectionViewX = (containerViewW - collectionViewW) * 0.5;
    
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
    
    CGFloat containerViewH = HEADER_HEIGHT + self.collectionView.height;
    
    self.qyParm_followButton.hidden = YES;
    
    self.qyParm_buttons = @[self.qyParm_userInfoBtn,self.qyParm_gifsBtn];
    if (self.user_id.isNotBlank && ![self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        
        
        
        self.qyParm_followButton.hidden = NO;
        self.qyParm_buttons = @[self.qyParm_atButton,self.qyParm_chatButton,self.qyParm_userInfoBtn,self.qyParm_gifsBtn];
        containerViewH = HEADER_HEIGHT + FOOTER_HEIGHT + self.collectionView.height;
        
    }
    
    
    
    containerViewH += kSafeAreaBottomHeight;
    
    CGFloat containerViewY = (self.height - containerViewH) * 0.5;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    [self.containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSoruceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    
    YZEUserPersonalDataCardCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    YZEUserPersonalDataCardCellModel *model = self.dataSoruceArray[indexPath.item];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    
    YZEUserPersonalDataCardCellModel *model = self.dataSoruceArray[indexPath.item];
    if (model.qyParm_selectHandler) {
        model.qyParm_selectHandler();
    }
    
}

- (void)qyFunc_touchReport {
    
    [self qyFunc_hideView];
    
    NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
    userInfo[@"user_id"] = self.user_id;



    userInfo[@"user_nickname"] = self.qyParm_userModel.user_nickname;


    [QYCLA_MGJRouter openURL:qyParm_MCOUserPersonalDataCardPushToReportRouter withUserInfo:[userInfo copy] completion:^(id result) {
        kLog(@"---%@", result);
    }];
    
    
}
- (void)qyFunc_touchFollow {
    
    [QYCLA_CommonRequestManager qyFunc_followUserWithUser_id:self.user_id qySucHandler:^(id  _Nonnull responseObject) {
        self.qyParm_followButton.userInteractionEnabled = NO;
        self.qyParm_followButton.selected = YES;
        self.qyParm_followButton.layer.borderColor = kTitleColor999.CGColor;
        
    }];
    
    
}


- (void)xz_PushUserInfo {
    
    [self qyFunc_hideView];
    
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:self.user_id];

  
}

- (void)xz_gifsUserAction {
    
    
    [self qyFunc_hideView];
    
    
    NSMutableDictionary *data = [NSMutableDictionary dictionary];
    data[@"user_id"] = self.user_id;



    data[@"user_avatar"] = self.qyParm_userModel.user_avatar;


    data[@"user_nickname"] = self.qyParm_userModel.user_nickname;


    data[kHMD("is_card")] = @(1);

    
    [QYCLA_MGJRouter openURL:qyParm_MCOUserPersonalDataCardTouchGiftRouter withUserInfo:[data copy] completion:nil];
    
}


- (void)qyFunc_touchAt {
    
    [self qyFunc_hideView];
    
    NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
    userInfo[@"user_id"] = self.user_id;



    userInfo[@"user_nickname"] = self.qyParm_userModel.user_nickname;


    [QYCLA_MGJRouter openURL:qyParm_MCOUserPersonalDataCardTouchAtRouter withUserInfo:[userInfo copy] completion:^(id result) {
        kLog(@"---%@", result);
    }];
    
    
    
}

- (void)qyFunc_touchChat {
    
    [self qyFunc_hideView];
    
    NSDictionary *qyParm_user_bubble_info = [self.qyParm_userModel.user_bubble_info yy_modelToJSONObject];
    
    NSMutableDictionary *data = [NSMutableDictionary dictionary];
    data[@"user_id"] = self.user_id;



    data[@"user_avatar"] = self.qyParm_userModel.user_avatar;


    data[@"user_nickname"] = self.qyParm_userModel.user_nickname;


    data[@"user_nickname"] = self.qyParm_userModel.user_frame_source;


    data[kHMD("user_bubble_info")] = qyParm_user_bubble_info;

    
    
    [QYCLA_MGJRouter openURL:qyParm_MCOUserPersonalDataCardTouchPrivateChatRouter withUserInfo:[data copy] completion:nil];
}



- (void)qyFunc_showView {
    
    
    self.backgroundColor = [UIColor clearColor];
    self.containerView.alpha = 0;
    [UIView animateWithDuration:0.3 animations:^{
        
        self.backgroundColor = kRGBColor(0x000000, 0.3);
        self.containerView.alpha = 1;
    }];
}


- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.backgroundColor = [UIColor clearColor];
        self.containerView.top =self.height;
        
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


- (void)setFrame {

    
    CGFloat headerViewX = 0;
    CGFloat qyParm_headerViewH = kScaleWidth(300) + self.collectionView.height;
    CGFloat headerViewY = 0;
    CGFloat headerViewW = self.containerView.width;
    self.qyParm_headerView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH);
    
    CGFloat defualtH = kScaleWidth(150);
    
    self.qyParm_bgImgView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, defualtH);
    

    
    
    self.qyParm_cofigView.frame = CGRectMake(headerViewX, self.qyParm_bgImgView.bottom - kScaleWidth(10), headerViewW, defualtH + self.collectionView.height + (self.levView.height>0?kScaleWidth(20):0));
    
    CGFloat reportButtonX = kScaleWidth(13);
    CGFloat reportButtonH = kScaleWidth(36);
    CGFloat reportButtonY = 0;
    CGFloat reportButtonW = kScaleWidth(40);
    self.qyParm_reportButton.frame = CGRectMake(reportButtonX, reportButtonY, reportButtonW, reportButtonH);
    
    
    CGFloat closeButtonW = kScaleWidth(36);
    CGFloat closeButtonH = kScaleWidth(36);
    CGFloat closeButtonY = 0;
    CGFloat closeButtonX = self.containerView.width - closeButtonW - kScaleWidth(13);
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    
    
    CGFloat avatarImageViewW = kScaleWidth(52);
    CGFloat avatarImageViewH = kScaleWidth(52);
    CGFloat avatarImageViewX = (self.qyParm_headerView.width - avatarImageViewW) * 0.5;
    CGFloat avatarImageViewY = kScaleWidth(42);
    
    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    
    CGFloat avatarViewW = kScaleWidth(52) * scale;
    CGFloat avatarViewH = kScaleWidth(52) * scale;
    CGFloat avatarViewX = avatarImageViewX + (avatarImageViewW - avatarViewW) * 0.5;
    CGFloat avatarViewY = avatarImageViewY + (avatarImageViewH - avatarViewH) * 0.5;
    self.qyParm_avatarView.frame = CGRectMake(avatarViewX, avatarViewY, avatarViewW, avatarViewH);
    
    
    
    
    CGFloat nicknameLabelW = self.qyParm_nicknameLabel.textLayout.textBoundingSize.width;
    CGFloat nicknameLabelX = (self.qyParm_cofigView.width - nicknameLabelW) * 0.5;
    CGFloat nicknameLabelY =  kScaleWidth(13);
    CGFloat nicknameLabelH = self.qyParm_nicknameLabel.textLayout.textBoundingSize.height;
    self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
    
    
    CGFloat userNumLabelW = self.qyParm_headerView.width;
    CGFloat userNumLabelX = 0;
    CGFloat userNumLabelY = self.qyParm_nicknameLabel.bottom + kScaleWidth(5);
    CGFloat userNumLabelH = self.qyParm_nicknameLabel.textLayout.textBoundingSize.height;
    self.qyParm_user_numIdLabel.frame = CGRectMake(userNumLabelX, userNumLabelY, userNumLabelW, userNumLabelH);
    
    
    CGFloat levelLabelX = (self.qyParm_headerView.width - self.qyParm_labelView.width) * 0.5;
    
    self.qyParm_labelView.frame = CGRectMake(levelLabelX, self.qyParm_user_numIdLabel.bottom + kScaleWidth(5), self.qyParm_labelView.width, kScaleWidth(18));
    
    
    if (self.levView.height > 0) {
        self.levView.mj_y = self.qyParm_labelView.mj_y;
        self.levView.mj_x = (self.qyParm_headerView.width - self.levView.width) * 0.5;

        self.qyParm_labelView.mj_y += kScaleWidth(20);
    }
    
    CGFloat firstLineX = kScaleWidth(48);
    CGFloat firstLineW = self.qyParm_headerView.width - firstLineX * 2;
    CGFloat firstLineH = 1;
    CGFloat firstLineY = self.qyParm_labelView.bottom + kScaleWidth(5);
    self.qyParm_firstLine.frame = CGRectMake(firstLineX, firstLineY, firstLineW, firstLineH);
    
    self.collectionView.mj_y = self.qyParm_firstLine.bottom + kScaleWidth(5);
    
    CGFloat follewLabelW = kScaleWidth(83.5);
    CGFloat follewLabelX = (self.qyParm_cofigView.width - follewLabelW) * 0.5;
    CGFloat follewLabelY = self.collectionView.bottom + kScaleWidth(10);
    CGFloat follewLabelH = kScaleWidth(34);
    self.qyParm_followButton.frame = CGRectMake(follewLabelX, follewLabelY, follewLabelW, follewLabelH);
    
    
    CGFloat followButtonH = FOOTER_HEIGHT;
    
    
    self.bottomView.frame = CGRectMake(0, self.qyParm_headerView.bottom + 10, self.containerView.width, followButtonH);
    
    [self.qyParm_buttons mas_remakeConstraints:^(MASConstraintMaker *make) {
    
    }];
    [self.qyParm_buttons mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
    
    [self.qyParm_buttons mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(self.bottomView);
        make.centerY.equalTo(self.bottomView);
    }];
    
    
    
    
    
    [self.qyParm_headerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(9)];
    [self.bottomView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(9)];
    [self.qyParm_cofigView qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:kScaleWidth(9)];
    
    [self.qyParm_buttons enumerateObjectsUsingBlock:^(UIButton *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        if (idx == self.qyParm_buttons.count - 1) {
            return;
        }
        UIView *qyParm_lineView = self.qyParm_lineViews[idx];
        [qyParm_lineView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(obj.mas_right);
            make.size.mas_equalTo(CGSizeMake(1, 7));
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

