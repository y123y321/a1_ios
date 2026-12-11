
#import "QYCLA_MessagePrivateChatDetailController.h"
#import "QYCLA_HNPrivateChatInputController.h"
#import "QYCLA_ReportBaseController.h"
#import "QYCLA_BaseGiftMaskView.h"
#import "QYCLA_Loading.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_HomePageBaseModel.h"
#import "QYCLA_PrivateChatOrderView.h"

#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_PrivateChatDetailManager.h"
#import "QYCLA_XZOrderDetailVC.h"
#import "QYCLA_OrderModel.h"
#import "QYCLA_NewOrderVC.h"
#import "QYCLA_SkillSharingHomeModel.h"
#import "LEEAlert.h"
#import "QYCLA_YZESkillSharingUserDetailController.h"
#import "QYCLA_CZHPopView.h"


#import "QYCLA_NewWalletVC.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_XZCallBaseVC.h"
#import "QYCLA_CallViewModel.h"
#import "QYCLA_GiftClassModel.h"

#import "WHC_AutoLayout.h"
#import "QYCLA_NewOrderVC.h"
#import "HWPanModal.h"

#import "QYCLA_ChatTopGifView.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_EditUserRemarkView.h"

#define  FOOTVIEWHEIGHT  (TTextView_Height + kSafeAreaBottomHeight)
#define  WARNINGHEIGHT  (kScaleWidth(40))


@interface YZEMessagePrivateChatDetailControllerHeadView : UIView

@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_detailImg;
@property (strong, nonatomic) UIImageView *qyParm_sexImg;
@property (strong, nonatomic) UILabel *qyParm_sexLab;

@property (nonatomic, weak) UILabel *qyParm_contnetLab;

@property(nonatomic, strong) QYCLA_HomePageBaseModel *model;

@property (nonatomic, weak) UILabel *botLab1;
@property (nonatomic, weak) UILabel *botLab2;

@property(nonatomic, strong) NSArray *descArray;

@end

@implementation YZEMessagePrivateChatDetailControllerHeadView

- (instancetype)init
{
    self = [super init];
    if (self) {
        QYCLA_BUserImageView *qyParm_img = [[QYCLA_BUserImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("about_us_logo")]];
        qyParm_img.contentMode = UIViewContentModeScaleAspectFill;

        [self addSubview:qyParm_img];
        self.qyParm_detailImg = qyParm_img;
        
        UILabel *lab3 = [UILabel new];
        lab3.font = kGlobelRegularFont(10);
        lab3.textColor = [UIColor whiteColor];
        self.qyParm_sexLab = lab3;

        self.qyParm_sexImg = [UIImageView new];
        [self addSubview:self.qyParm_sexImg];
        [self addSubview:lab3];

        UILabel *lab2 = [UILabel new];
        [lab2 setFont:kGlobelRegularFont(12)];
        [lab2 setTextColor:kTitleColor999];
        [self addSubview:lab2];
        self.qyParm_contnetLab = lab2;

        
        UILabel *lab133 = [UILabel new];
        lab133.textColor = kTitleColor666;
        lab133.font = kGlobelRegularFont(12);
        [self addSubview:lab133];
        self.botLab1 = lab133;
        


        
        QYCLA_CustomButton *rightBtn = [QYCLA_CustomButton new];
        UIImage *flipImage = kIMAGEMake(kHMD("menu_title_normal"));

        [rightBtn setImage:flipImage forState:UIControlStateNormal];
        UIImage *fimg1 = [UIImage imageWithCGImage:flipImage.CGImage scale:flipImage.scale orientation:UIImageOrientationDownMirrored];
        [rightBtn setImage:fimg1 forState:UIControlStateSelected];

        [rightBtn setTitle:@"展开" forState:UIControlStateNormal];
        [rightBtn setTitle:@"收起" forState:UIControlStateSelected];
        [rightBtn setTitleColor:kTitleColor999 forState:UIControlStateNormal];
        [rightBtn.titleLabel setFont:kGlobelRegularFont(10)];
        
        [rightBtn setQyParm_customType:YZECustomTypeTitleLeftImageRightCenter];
        [rightBtn setMargin:kScaleWidth(5)];

        [self addSubview:rightBtn];
        
        
        qyParm_img.whc_Size(kScaleWidth(48), kScaleWidth(48)).whc_LeftSpace(kScaleWidth(16)).whc_TopSpace(kScaleWidth(16));
        self.qyParm_sexImg.whc_TopSpace(kScaleWidth(23)).whc_LeftSpaceToView(kScaleWidth(12), qyParm_img);
        lab3.whc_LeftSpaceToView(2, self.qyParm_sexImg).whc_CenterYToView(0, self.qyParm_sexImg);
        lab2.whc_CenterYToView(0, lab3).whc_LeftSpaceToView(0, lab3);
        
        lab133.whc_TopSpaceToView(9, lab3).whc_LeftSpaceEqualView(self.qyParm_sexImg).whc_Height(kScaleWidth(18));

        rightBtn.whc_RightSpace(kMargin16).whc_TopSpace(kMargin16);
        rightBtn.hidden = true;
        rightBtn.tag = 999;

        
        [rightBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(UIButton*  _Nonnull sender) {
            sender.selected = !sender.selected;
            [UIView animateWithDuration:0.3 animations:^{
                if (sender.selected) {
                   self.height = kScaleWidth(22*self.descArray.count + 8 + 80);
                   [self viewWithTag:8889].alpha = 1;
                }else{
                    [self viewWithTag:8889].alpha = 0;
                     self.height = kScaleWidth(80);
                }
            }];
        }];

        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.02 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            self.layer.borderWidth = 1;
            self.layer.borderColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:250/255.0 alpha:1.0].CGColor;

            self.layer.cornerRadius = 12;
            self.layer.shadowColor = [UIColor colorWithRed:43/255.0 green:39/255.0 blue:58/255.0 alpha:0.02].CGColor;
            self.layer.shadowOffset = CGSizeMake(0,0);
            self.layer.shadowOpacity = 1;
            self.layer.shadowRadius = 4;
        });
        [self.qyParm_detailImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(24)];
    }
    return self;
}

- (void)setModel:(QYCLA_HomePageBaseModel *)model{
    _model = model;
    
    [self.qyParm_detailImg qyFunc_setImageWithUrl:model.user_avatar];
    _qyParm_sexImg.image = kIMAGEMake([model.user_gender qyFunc_returnSexImageNamedWithUserGender]);

    if ([model.user_gender isEqualToString:kMale]) {


        self.qyParm_sexLab.textColor = kColor(0x3EC6FF);
        self.qyParm_contnetLab.textColor = kColor(0x3EC6FF);
        self.botLab1.textColor = kColor(0x3EC6FF);
    }else{
        self.qyParm_sexLab.textColor = kPinkColor;
        self.qyParm_contnetLab.textColor = kPinkColor;
        self.botLab1.textColor = kPinkColor;
    }
    [self.qyParm_sexLab setText:[model.user_birth qyFunc_returnAgeWithUserBirth]];
    self.qyParm_contnetLab.text =  kstrForMat(@"  ", model.user_constellation.isNotBlank ? model.user_constellation : [model.user_birth qyFunc_returnZodicWithBirthDay]);

    NSString *str1 = kstrForMat(@"职位：", model.user_profession.isNotBlank ? model.user_profession:@"保密" );
    NSString *str12 = kstrForMat(@"  城市：", model.user_city.isNotBlank ? model.user_city:@"保密" );
    self.botLab1.text = [str1 stringByAppendingString:str12];

    
}
- (void)setDescArray:(NSArray *)descArray{
    _descArray = descArray;
    if (_descArray.count > 0) {
        [self viewWithTag:999].hidden = false;
        
        
        WHC_StackView *staView = [WHC_StackView new];
        staView.tag = 8889;
        [self addSubview:staView];
        staView.whc_TopSpace(kScaleWidth(78)).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_BottomSpace(kScaleWidth(12));
        staView.whc_Orientation = All;
        staView.whc_Column = 2;

        for (int i = 0; i < _descArray.count; i++) {

            UILabel *lab = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(10)];
            [staView addSubview:lab];
            UILabel *lab2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(10)];
            lab2.textAlignment = NSTextAlignmentRight;
            [staView addSubview:lab2];

            NSDictionary *dic = _descArray[i];
            lab.text = dic[@"desc"];

            if (dic[@"time"]) {

                
            }
            lab2.text = [dic[@"time"] qyFunc_returnChatDateFromTimeStamp];

        }
        [staView whc_StartLayout];
        staView.alpha = 0;
    }
}

@end


@interface QYCLA_MessagePrivateChatDetailController ()<HNPrivateChatInputControllerDelegate>
@property (nonatomic, weak) QYCLA_HNPrivateChatInputController *inputView;

@property (nonatomic, strong) QYCLA_ChatTopGifView *qyParm_gifView;
@property (nonatomic, weak) QYCLA_BaseGiftMaskView *qyParm_giftView;
@property (nonatomic, strong) QYCLA_HomePageBaseModel *qyParm_baseModel;


@property (nonatomic, weak) UIButton *qyParm_followButton;
@property (nonatomic, weak) YYLabel *qyParm_nicknameLabel;
@property (nonatomic, weak) UIView *titleView;
@property (nonatomic, strong) YZEMessagePrivateChatDetailControllerHeadView *qyParm_head_userView;

@property (nonatomic, strong) QYCLA_PrivateChatOrderView *qyParm_orderView;

@property (nonatomic, strong) UIView *qyParm_gitFoodView;


@property (nonatomic, weak) UIView *qyParm_roomTagView;
@property (nonatomic, weak) UIImageView *qyParm_roomTagImage;


@property(nonatomic, strong) NSArray *qyParm_skillArray;
@end


@implementation QYCLA_MessagePrivateChatDetailController



- (void)viewDidLoad {
    
    [super viewDidLoad];
    
    [self qyFunc_getUserInfo];
    
    [self eiliao_setUpNavigationBar];
    
    [self qyFunc_registObserver];
    
    [self xz_sayHiData];
    
    MJWeakSelf;
    self.qyParm_endRefresh = ^{
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            weakSelf.qyParm_gifView.hidden = weakSelf.dataSourceArray.count > 5;
        });
    };
    [self.qyParm_gifView addObserverBlockForKeyPath:kHMD("hidden") block:^(id  _Nonnull obj, id  _Nullable oldVal, id  _Nullable newVal) {

        weakSelf.tableView.tableFooterView = (newVal == @(YES)) ? [UIView new] : weakSelf.qyParm_gitFoodView;
    }];
    
}



- (void)qyFunc_registObserver {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_followUser:) name:qyParm_MCOFollowUserSuccessNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_cancelFollowUser:) name:qyParm_MCOCancelFollowUserNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_noticeGift:) name:qyParm_MCOPrivateChatNoticeGiftNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_playDetail:) name:qyParm_MCOPrivateChatPlayDetailNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_playBalance:) name:qyParm_MCOPrivateChatPlayBalanceNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_getOrderInfo) name:qyParm_MCOPrivateChatOrderRefreshNotification object:nil];

    
    MJWeakSelf;
    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/pushAAAAAAA") toHandler:^(NSDictionary *routerParameters) {



        weakSelf.qyParm_gifView.hidden = true;
    }];
}



- (void)eiliao_setUpNavigationBar {
    
    self.gk_navBackgroundColor = [UIColor clearColor];
    CGRect rectOfNavigationbar = self.navigationController.navigationBar.frame;
    UIView *titleView = [[UIView alloc] init];
    titleView.frame = CGRectMake(0, rectOfNavigationbar.origin.y, kScaleWidth(200), rectOfNavigationbar.size.height);
    self.gk_navTitleView = titleView;
    self.titleView = titleView;
    
    
    YYLabel *qyParm_nicknameLabel = [[YYLabel alloc] init];
    qyParm_nicknameLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_nicknameLabel.textVerticalAlignment = YYTextVerticalAlignmentCenter;
    [titleView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    UIBarButtonItem *reportItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_report) resourceImage:kHMD("private_chat_report")];
    
    UIButton *but = reportItem.customView;
    [but setImage:kIMAGEMake(kHMD("homepage_more_black")) forState:UIControlStateNormal];

    [but setImage:kIMAGEMake(kHMD("homepage_more_black")) forState:UIControlStateHighlighted];

    UIBarButtonItem *more = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_follow) resourceImage:kHMD("dsd")];
    self.qyParm_followButton = more.customView;
    [self.qyParm_followButton setImage:kIMAGEMake(kHMD("homepage_follow_add_black")) forState:UIControlStateNormal];
    UIBarButtonItem *spaceItem = [UIBarButtonItem qyFunc_itemWithMargin1:kScaleWidth(6)];
    self.gk_navRightBarButtonItems = @[reportItem, spaceItem, more];
}

- (void)qyFunc_setNickname {
    
    UIFont *nicknameFont = kGlobelMediumFont(17);
    NSMutableAttributedString *nickname = [[NSMutableAttributedString alloc] init];
    
    if ([self.qyParm_baseModel.user_show_new isEqualToString:@"Y"]) {

        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[NSString qyFunc_backMenxinImg:self.qyParm_baseModel.user_agent_category] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kNEWUSERICONWIDTH, kNEWUSERICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nickname appendAttributedString:attachText];
        NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];

        [nickname appendAttributedString:blank];
    }
    
    if (self.qyParm_baseModel.user_nickname.isNotBlank) {
        NSMutableAttributedString *nick = [[NSMutableAttributedString alloc] initWithString:self.qyParm_baseModel.user_nickname];
        nick.yy_font = nicknameFont;
        nick.yy_color = kTitleColor222;
        MJWeakSelf;
        [nick yy_setTextHighlightRange:nick.yy_rangeOfAll color:nick.yy_color backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
            [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: weakSelf.qyParm_baseModel.user_id];
        }];
        [nickname appendAttributedString:nick];
    }
    
    
    if ([self.qyParm_baseModel.user_group_flg isEqualToString:@"S"]) {
        NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];
        [nickname appendAttributedString:blank];
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:kIMAGEMake(kHMD("icon_room_official"))  contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kUSERROLEICONWIDTH, kUSERROLEICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nickname appendAttributedString:attachText];
    }

    
    
    YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(self.titleView.width, MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)];
    qyParm_container.maximumNumberOfRows = 1;
    YYTextLayout *layout = [YYTextLayout layoutWithContainer:qyParm_container text:nickname];
    self.qyParm_nicknameLabel.textLayout = layout;
    CGFloat nicknameLabelH = self.qyParm_nicknameLabel.textLayout.textBoundingSize.height;
    CGFloat nicknameLabelY =  (self.titleView.height - nicknameLabelH) * 0.5;
    if ([self.qyParm_baseModel.user_online_flg isEqualToString:@"Y"]) {


        YYLabel *qyParm_onlineLabel = [[YYLabel alloc] init];
        qyParm_onlineLabel.textVerticalAlignment = YYTextVerticalAlignmentCenter;
        [self.titleView addSubview:qyParm_onlineLabel];
        
        NSMutableAttributedString *qyParm_online = [[NSMutableAttributedString alloc] initWithString:@"在线"];
        qyParm_online.yy_font = kGlobelRegularFont(11);
        qyParm_online.yy_color = kTitleColor666;
        
        YYTextLayout *layout = [YYTextLayout layoutWithContainer:qyParm_container text:qyParm_online];
        qyParm_onlineLabel.textLayout = layout;
        CGFloat onlineLabelH = layout.textBoundingSize.height;
        CGFloat onlineLabelW = layout.textBoundingSize.width;
        CGFloat onlineLabelX = (self.titleView.width - onlineLabelW) * 0.5;
        CGFloat margin = kScaleWidth(-2);
        nicknameLabelY = (self.titleView.height - onlineLabelH - nicknameLabelH - margin) * 0.5;
        CGFloat onlineLabelY = nicknameLabelY + nicknameLabelH + margin;
        qyParm_onlineLabel.frame = CGRectMake(onlineLabelX, onlineLabelY, onlineLabelW, onlineLabelH);
    }
    
    CGFloat nicknameLabelW = self.qyParm_nicknameLabel.textLayout.textBoundingSize.width;
    CGFloat nicknameLabelX = (self.titleView.width - nicknameLabelW) * 0.5;
    self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
}




- (void)qyFunc_getUserInfo {
//    [self qyFunc_getOrderInfo];
    [QYCLA_MGJRouter openURL:qyParm_MCOPrivateChatPushVCNotification withUserInfo:@{@"user_id":self.user_id} completion:nil];


    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_getUserInfoWithUser_id:self.user_id qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];


        QYCLA_HomePageBaseModel *qyParm_baseModel = [QYCLA_HomePageBaseModel qyFunc_modelWithJson:data];
        weakSelf.qyParm_baseModel = qyParm_baseModel;
        weakSelf.userModel = [QYCLA_UserModel qyFunc_modelWithJson:data];
        
        [weakSelf.qyParm_head_userView setModel:qyParm_baseModel];
        [weakSelf qyFunc_setNickname];
        [weakSelf qyFunc_setFollowButtonStatusWithFollowStatus:weakSelf.qyParm_baseModel.user_follow_flg];
        if (qyParm_baseModel.user_enter_room.room_id.isNotBlank && ![qyParm_baseModel.user_enter_room.room_id isEqualToString:@"0"]) {

            [weakSelf.view addSubview:[self getRoomView]];
            [weakSelf.qyParm_roomTagImage qyFunc_setImageWithUrl:qyParm_baseModel.user_enter_room.room_cover];
        }
    } qyParm_endRefresh:^{
    } showLoading:NO];
}

- (void)qyFunc_pushRoom {
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:self.user_id room_id:self.qyParm_baseModel.user_enter_room.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {

    }];
}

- (UIView *)getRoomView {
    UIView *view = [[UIView alloc]initWithFrame:CGRectMake(kWidth - kScaleWidth(78),  kHeight - kSafeAreaBottomHeight - kScaleWidth(280), kScaleWidth(78), kScaleWidth(34))];
    [view setBackgroundColor:[UIColor whiteColor]];
    UIImageView *imageView = [[UIImageView alloc]initWithFrame:CGRectMake(kScaleWidth(3), kScaleWidth(3), kScaleWidth(28), kScaleWidth(28))];
    imageView.layer.masksToBounds = true;
    imageView.layer.cornerRadius = kScaleWidth(14);
    [view addSubview:imageView];
    self.qyParm_roomTagImage = imageView;

    UILabel *lab = [[UILabel alloc]initWithFrame:CGRectMake(kScaleWidth(34), 0, kScaleWidth(78 - 34), kScaleWidth(34))];
    [lab setText:@"去找Ta"];
    [lab setFont:kGlobelMediumFont(12)];
    [lab setTextColor:kThemeColor];
    [view addSubview:lab];
    [view qyFunc_cornerWithRectCorner:^(YZERectCorner * _Nonnull rectCorner) {
        rectCorner.radius = YZERectCornerRadiusMake(kScaleWidth(17), 0, kScaleWidth(17), 0);
        rectCorner.borderColor = kThemeColor;
        rectCorner.borderWidth = 0.5;
    }];
    [view addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(qyFunc_pushRoom)]];
    return view;
}

- (void)qyFunc_getOrderInfo {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_getTechnicianInfoWithUser_id:self.user_id qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];

        NSArray *listArr = [NSArray yy_modelArrayWithClass:[YZEHomePageBaseSkillListModel class] json:[[data valueForKey:kHMD("skill_list")]yy_modelToJSONString]];

        if (data[kHMD("visit_stat")]) {

            NSArray *listAr2r = data[kHMD("visit_stat")];

            if (!weakSelf.qyParm_head_userView.descArray) {
                [weakSelf.qyParm_head_userView setDescArray:listAr2r];
            }
        }

//        if (!kISTechnician && listArr.count > 0) {
//            weakSelf.qyParm_head_userView.hidden = true;
//            weakSelf.qyParm_orderView.hidden = false;
//            [weakSelf.qyParm_orderView setQyParm_skillArr:listArr];
//        }else{
//            weakSelf.qyParm_head_userView.hidden = false;
            weakSelf.qyParm_orderView.hidden = true;
//        }
        weakSelf.qyParm_skillArray = listArr;

    } qyParm_endRefresh:^{
    } showLoading:NO];
}

- (void)xz_sayHiData {
    NSDictionary *qyParm_dict = @{
        @"to_user_id" : self.user_id
    };
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/message/sayHiList") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {
        self.inputView.qyParm_sayHiView.titles = responseObject[@"d"][@"list"];

        
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:NO];
}


- (void)pushOrderDetailVC:(QYCLA_OrderModel *)model {
    QYCLA_XZOrderDetailVC *vc = [[QYCLA_XZOrderDetailVC alloc] init];
    vc.qyParm_vcType = XZOrderDetailVCTypePayOrder;
    vc.qyParm_orderModel = model;
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)clickSkillView:(NSInteger)row {
    QYCLA_YZESkillSharingUserDetailController *vc = [QYCLA_YZESkillSharingUserDetailController new];
    YZESkillSharingCategoryUserModel *model = [YZESkillSharingCategoryUserModel yy_modelWithJSON:[self.qyParm_skillArray[row] yy_modelToJSONString]];
    vc.model = model;
    [self.navigationController pushViewController:vc animated:true];
}


- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    QYCLA_HNPrivateChatInputController *inputView = [[QYCLA_HNPrivateChatInputController alloc] initWithFrame:CGRectMake(0, kHeight - FOOTVIEWHEIGHT, kWidth, FOOTVIEWHEIGHT)];
    inputView.qyParm_isDefaultVoice = self.qyParm_isDefaultVoice;
    inputView.delegate = self;
    [self.view addSubview:inputView];
    self.inputView = inputView;
    
    self.tableView.top = kNavigationBarHeight + kScaleWidth(80);
    self.tableView.height = kHeight - inputView.height -kNavigationBarHeight - kScaleWidth(80);
    
    UIView *qyParm_headView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(40))];
    qyParm_headView.backgroundColor = [UIColor clearColor];
    [qyParm_headView addSubview:self.qyParm_head_userView];
    [qyParm_headView addSubview:self.qyParm_orderView];
    [self.view addSubview:qyParm_headView];
    self.qyParm_orderView.whc_LeftSpace(kMargin16).whc_RightSpace(0).whc_CenterY(0).whc_Height(kScaleWidth(80));
    qyParm_headView.whc_TopSpace(kNavigationBarHeight).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(80));
    

    
    self.qyParm_head_userView.backgroundColor = kWhiteColor;
}


- (void)qyFunc_tableViewClickEvent {
    [self.inputView reset];
}


- (void)qyFunc_homePageFollowStatus:(NSString *)qyParm_follow {
    
    self.qyParm_baseModel.user_follow_flg = qyParm_follow;
    
    [self qyFunc_setFollowButtonStatusWithFollowStatus:self.qyParm_baseModel.user_follow_flg];
    
}



- (void)hn_updateUnread {
    if (self.qyParm_updateUnread) {
        self.qyParm_updateUnread();
    }
}


- (void)inputController:(QYCLA_HNPrivateChatInputController *)inputController didChangeHeight:(CGFloat)height {
    self.qyParm_gifView.hidden = (self.dataSourceArray.count > 5 || height > 200);
    __weak typeof(self) ws = self;
    [UIView animateWithDuration:0.25 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        CGRect msgFrame = ws.tableView.frame;
        msgFrame.size.height = ws.view.frame.size.height - height - kNavigationBarHeight - kScaleWidth(80);
        ws.tableView.frame = msgFrame;
        CGRect inputFrame = ws.inputView.frame;
        inputFrame.size.height = height;
        inputFrame.origin.y = self.view.height - height;
        ws.inputView.frame = inputFrame;
        [self qyFunc_scrollToBottomWithAnimated:NO];
    } completion:nil];
}


- (void)inputController:(QYCLA_HNPrivateChatInputController *)inputController didSendMessage:(NSString *)msg {
    if (msg.length <= 0 || [msg stringByReplacingOccurrencesOfString:@" " withString:@""].length <= 0) {

        [self.inputView.textView.qyParm_inputTextView becomeFirstResponder];
        return;
    }
    [self qyFunc_sendMessageWithText:msg];
}

- (void)inputController:(QYCLA_HNPrivateChatInputController *)inputController didSendVoice:(NSString *)voicePath {
    [self qyFunc_sendMessageWithVoicePath:voicePath];
}


- (void)qyFunc_inputControllerDidTouchPhoto:(QYCLA_HNPrivateChatInputController *)inputController {
    [inputController.textView.qyParm_inputTextView resignFirstResponder];
    MJWeakSelf;
    [QYCLA_YZEGlobalTool qyFunc_showSheet:@[@"相册",@"视频"] blockArray:@[^{[weakSelf qyFunc_sendMessageWithPhoto];},^{[weakSelf qyFunc_sendMessageWithVideo];}]];
}


- (void)qyFunc_inputControllerDidTouchVideo:(QYCLA_HNPrivateChatInputController *)inputController {
    [self qyFunc_sendMessageWithVideo];
}


- (void)qyFunc_inputControllerDidTouchGift:(QYCLA_HNPrivateChatInputController *)inputController {
    [self.qyParm_giftView qyFunc_showView];
}

- (void)qyFunc_inputControllerDidTouchHi:(QYCLA_HNPrivateChatInputController *)inputController {
    [self qyFunc_sendMessageWithHi];
}

- (void)qyFunc_inputControllerDidTouchHi:(QYCLA_HNPrivateChatInputController *)inputController didSendMessage:(NSString *)msg {
    [self qyFunc_sendMessageWithHiMsg:msg];
}

- (void)qyFunc_inputControllerDidTouchcallAction {
    if (JPSEInstance.qyParm_gameId.isNotBlank || JPSEInstance.qyParm_currentSuspensionId.isNotBlank) {
        [Toast showTipsViewWithString:@"在房间不能拨打电话哦~"];
        return;
    }
    QYCLA_UserModel *otherUserModel = [QYCLA_UserModel yy_modelWithJSON:[self.qyParm_baseModel yy_modelToJSONString]];
    [XZCALLVM xz_CallToUserId:self.user_id qySucHandler:^(id  _Nonnull result) {
    }];
}


- (void)qyFunc_inputControllerDidTouchGiftSendPath:(XZGiftItemBaseModel *)gift {
    [self qyFunc_sendGiftUrlString:gift];
}

- (void)qyFunc_inputControllerDidTouchTaskPhoto {
    [self qyFunc_taskPhoto];
}

- (void)qyFunc_report {
    if ([self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        return;;
    }

    MJWeakSelf
        
    QYCLA_CZHPopView *popView = [QYCLA_CZHPopView czh_popUpWithPoint:CGPointMake( kScaleWidth(287.5), kNavigationBarHeight)];
    
    [popView czh_addItemWithImageName:@"" title:@"备注" qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
        [weakSelf showRemark];
    }];

    if ([self.qyParm_baseModel.user_black_flg isEqualToString:@"Y"]) {

        [popView czh_addItemWithImageName:@"" title:@"取消拉黑" qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
            [QYCLA_CommonRequestManager qyFunc_userCancelBlackWithUser_id:weakSelf.qyParm_baseModel.user_id qySucHandler:^(id  _Nonnull responseObject) {
                weakSelf.qyParm_baseModel.user_black_flg = @"N";

            }];
        }];
    } else {
        [popView czh_addItemWithImageName:@"" title:@"拉黑" qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"确认拉黑对方？" content:@"拉黑后将不会收到对方消息,\n请在“我的-设置-黑名单”中解除" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
                [QYCLA_CommonRequestManager qyFunc_userSetBlackWithUser_id:weakSelf.qyParm_baseModel.user_id qySucHandler:^(id  _Nonnull responseObject) {
                    weakSelf.qyParm_baseModel.user_black_flg = @"Y";

                }];
            }];

        }];
    }
    [popView czh_addItemWithImageName:@"" title:@"举报" qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
        QYCLA_ReportBaseController *report = [[QYCLA_ReportBaseController alloc] init];
        report.nickname = weakSelf.userModel.user_nickname;
        report.user_id = weakSelf.user_id;
        [weakSelf.navigationController pushViewController:report animated:YES];
    }];
    [popView qyFunc_showView];
}

- (void)showRemark {
    QYCLA_EditUserRemarkView *view = [QYCLA_EditUserRemarkView new];
    view.user_id = self.user_id;
    view.user_name = self.userModel.user_nickname;
    
    MJWeakSelf
    [view setQyParm_clickSure:^(NSString * _Nonnull qyParm_str) {
        weakSelf.qyParm_nicknameLabel.text = qyParm_str;
        if (weakSelf.remarkHandler) {
            weakSelf.remarkHandler(qyParm_str);
        }
    }];
    [QYCLA_YZEGlobalTool qyFunc_showSheetCustomView:view];
}

- (void)qyFunc_follow {
    if ([self.qyParm_baseModel.user_follow_flg isEqualToString:@"Y"]) {

        [QYCLA_CommonRequestManager qyFunc_unfollowUserWithUser_id:self.user_id qySucHandler:^(id  _Nonnull responseObject) {
        }];
    } else {
        [QYCLA_CommonRequestManager qyFunc_followUserWithUser_id:self.user_id qySucHandler:^(id  _Nonnull responseObject) {
            self.qyParm_baseModel.user_follow_flg = @"Y";

            [self qyFunc_setFollowButtonStatusWithFollowStatus:self.qyParm_baseModel.user_follow_flg];
            if (self.qyParm_followHandler) {
                self.qyParm_followHandler(@"Y");

            }
        }];
    }
}

- (void)qyFunc_followUser:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    NSString *user_id = [data valueForKey:@"user_id"];

    if ([user_id isEqualToString:self.user_id]) {
        self.qyParm_baseModel.user_follow_flg = @"Y";

        [self qyFunc_setFollowButtonStatusWithFollowStatus:self.qyParm_baseModel.user_follow_flg];
        if (self.qyParm_followHandler) {
            self.qyParm_followHandler(@"Y");

        }
    }
}


- (void)qyFunc_cancelFollowUser:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSString *user_id = [data valueForKey:@"user_id"];

    if ([user_id isEqualToString:self.user_id]) {
        self.qyParm_baseModel.user_follow_flg = @"N";

        [self qyFunc_setFollowButtonStatusWithFollowStatus:self.qyParm_baseModel.user_follow_flg];
        if (self.qyParm_followHandler) {
            self.qyParm_followHandler(@"N");

        }
    }
}


- (void)qyFunc_setFollowButtonStatusWithFollowStatus:(NSString *)qyParm_user_follow_flg  {
    if ([self.qyParm_baseModel.user_follow_flg isEqualToString:@"Y"]) {

        self.qyParm_followButton.hidden = true;
    } else {
        self.qyParm_followButton.hidden = false;
    }
}

- (void)qyFunc_noticeGift:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSString *user_id = [data valueForKey:@"user_id"];

    if ([user_id isEqualToString:self.user_id]) {
        [self.qyParm_giftView qyFunc_showView];
    }
}

- (void)qyFunc_playDetail:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSString *order = [data valueForKey:@"order"];

    if (order && order.isNotBlank) {
        [self pushOrderDetailVC:[QYCLA_OrderModel yy_modelWithJSON:order]];
    }
}

- (void)qyFunc_playBalance:(NSNotification *)noti  {
    QYCLA_NewWalletVC *vc = [QYCLA_NewWalletVC new];
    [self.navigationController pushViewController:vc animated:true];
}


- (void)didMoveToParentViewController:(UIViewController *)parent {
    if (parent == nil) {
        [self.inputView qyFunc_deallocView];
        [self.qyParm_orderView removeFromSuperview];
        self.qyParm_orderView = nil;
    }
}


- (QYCLA_PrivateChatOrderView *)qyParm_orderView{
    if (!_qyParm_orderView) {
        QYCLA_PrivateChatOrderView *qyParm_orderView = [[QYCLA_PrivateChatOrderView alloc] init];
        CGFloat roomY = kNavigationBarHeight;
        qyParm_orderView.frame = CGRectMake(kMargin16, roomY, self.view.width - (kMargin16 *2), kScaleWidth(80));
        qyParm_orderView.hidden = true;

        MJWeakSelf
        [qyParm_orderView setQyParm_detailClickBlock:^(NSInteger row) {
            YZEHomePageBaseSkillListModel *modle = weakSelf.qyParm_skillArray[row];
            if (modle.order_id.isNotBlank && ![modle.order_id isEqualToString:@"0"]) {


                [weakSelf pushOrderDetailVC:[QYCLA_OrderModel yy_modelWithJSON:[modle yy_modelToJSONString]]];
                return;
            }
            [weakSelf clickSkillView:row];
        }];
        [qyParm_orderView setClickBlock:^(UIButton * _Nonnull sender) {
            
            [weakSelf.view endEditing:true];
            
            YZEHomePageBaseSkillListModel *modle = weakSelf.qyParm_skillArray[sender.tag];
            if (modle.order_id.isNotBlank && ![modle.order_id isEqualToString:@"0"]) {


                [weakSelf pushOrderDetailVC:[QYCLA_OrderModel yy_modelWithJSON:[modle yy_modelToJSONString]]];
                return;
            }
            [QYCLA_YZEGlobalTool qyFunc_gotoTaskPlaceOrderByUserid:self.user_id WithSuccessHandler:^{
                YZESkillSharingCategoryUserModel *model = [YZESkillSharingCategoryUserModel yy_modelWithJSON:[weakSelf.qyParm_skillArray[sender.tag] yy_modelToJSONString]];
                QYCLA_NewOrderVC *orderVC = [[QYCLA_NewOrderVC alloc] init];
                orderVC.qyParm_skillModel = model;
                orderVC.qyParm_skillModel.user_id = weakSelf.user_id;
                [weakSelf presentPanModal:orderVC];
                
            }];
        }];
        
        _qyParm_orderView = qyParm_orderView;
    }
    return _qyParm_orderView;
}

- (YZEMessagePrivateChatDetailControllerHeadView *)qyParm_head_userView{
    if (!_qyParm_head_userView) {
        YZEMessagePrivateChatDetailControllerHeadView *view = [YZEMessagePrivateChatDetailControllerHeadView new];
        view.frame = CGRectMake(kMargin16, 0, self.view.width - (kMargin16 *2), kScaleWidth(80));
        view.userInteractionEnabled = true;
        MJWeakSelf
        [view addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: weakSelf.qyParm_baseModel.user_id];

        }]];

        _qyParm_head_userView = view;
    }
    return _qyParm_head_userView;
}


- (QYCLA_BaseGiftMaskView *)qyParm_giftView {
    if (!_qyParm_giftView) {
        QYCLA_BaseGiftMaskView *qyParm_giftView = [[QYCLA_BaseGiftMaskView alloc] initWithFrame:self.view.bounds];
        qyParm_giftView.user_id = self.user_id;
        [qyParm_giftView qyFunc_recieveUserWithUser_avatar:self.userModel.user_avatar user_nickname:self.userModel.user_nickname];
        [self.view addSubview:qyParm_giftView];
        kWeakObj(self);
        qyParm_giftView.qyParm_sendGiftSuccessHandler = ^(QYCLA_BaseGiftDetailModel * _Nonnull qyParm_detailModel) {
            kStrongObj(self);
            
            
            NSMutableDictionary *gift = [NSMutableDictionary dictionary];
            gift[kHMD("charmAddNum")] = qyParm_detailModel.charm_exp;

            gift[@"giftId"] = qyParm_detailModel.gift_id;

            gift[kHMD("giftLogo")] = qyParm_detailModel.gift_logo;

            gift[kHMD("giftName")] = qyParm_detailModel.gift_name;

            gift[kHMD("giftNum")] = qyParm_detailModel.gift_number;

            gift[kHMD("richAddNum")] = qyParm_detailModel.rich_exp;

            
            NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
            dataDic[kHMD("gift")] = gift;

            dataDic[@"msgType"] = kHMD("gift");



            dataDic[@"content"] = [NSString stringWithFormat:@"赠送礼物%@", qyParm_detailModel.gift_name];
            [self qyFunc_sendMessageWithParameters:dataDic];
            
            
        };
        qyParm_giftView.qyParm_hideViewHandler = ^{
            kStrongObj(self);
            [self.inputView reset];
        };
        
        _qyParm_giftView = qyParm_giftView;
    }
    return _qyParm_giftView;
}





- (QYCLA_ChatTopGifView *)qyParm_gifView {
    if (!_qyParm_gifView) {
        MJWeakSelf;
        _qyParm_gifView = [[QYCLA_ChatTopGifView alloc] init];
        _qyParm_gifView.hidden = true;
        _qyParm_gifView.qyParm_cilkGifAction = ^(id  _Nonnull model) {
            [weakSelf qyFunc_sendGiftUrlString:model];
        };
        [self.view addSubview:_qyParm_gifView];
        
        [_qyParm_gifView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.inputView.mas_top);
            make.left.offset(kMargin16);
            make.right.offset(-kMargin16);
            make.height.offset(kScaleWidth(70));
        }];
    }
    return _qyParm_gifView;
}

-(void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary *)change context:(void *)context{
    
    if ([keyPath isEqualToString:kHMD("dataSourceArray")]) {

        if (self.dataSourceArray.count > 0 ) {
        }
    }
    
}

- (UIView *)qyParm_gitFoodView {
    if (!_qyParm_gitFoodView) {
        _qyParm_gitFoodView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(80))];
    }
    return _qyParm_gitFoodView;
}







@end
