
#import "WHomePageHeaderNewView.h"
#import "WHC_AutoLayout.h"
#import "SDCycleScrollView.h"
#import "SDCollectionViewCell.h"

#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"

#import "QYCLA_AvatarView.h"
#import "QYCLA_XZLevelLabelView.h"
#import "QYCLA_HomePageBaseEnterRoomView.h"
#import "QYCLA_YZESkillSharingVoiceView.h"
#import "QYCLA_YYPhotoGroupView.h"
#import "QYCLA_NewAddVoiceController.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_XZMainFansListVC.h"
#import "QYCLA_HomepageFasnRankVC.h"
#import "WHomePageBtwView.h"
#import "WStarsLevView.h"


@interface WHomePageHeaderNewView()<SDCycleScrollViewDelegate>
@property (nonatomic, strong) SDCycleScrollView *qyParm_cycleView;


@property (nonatomic, strong) QYCLA_AvatarView *qyParm_avatarView;
@property (strong, nonatomic)  UILabel *qyParm_nameLab;
@property (strong, nonatomic)  UIImageView *qyParm_userNewImg;

@property (nonatomic, strong) QYCLA_XZLevelLabelView *qyParm_userLevelView;
@property (strong, nonatomic)  UIButton *qyParm_fansBtn;

@property (nonatomic, strong) QYCLA_YZESkillSharingVoiceView *qyParm_voiceView;

@property (nonatomic, strong) QYCLA_GradientButton *room_btn;

@property (strong, nonatomic)  UILabel *qyParm_tipsLabel;

@property (strong, nonatomic)  UIView *qyParm_bodyView;

@property (strong, nonatomic)  UIImageView *qyParm_sexImg;
@property (strong, nonatomic)  YYLabel *qyParm_idLabel;
@property(nonatomic, strong) WStarsLevView *levView;

@property (nonatomic, strong) UIImage *defalutRoomImg;
@end

@implementation WHomePageHeaderNewView

- (instancetype)init
{
    self = [super init];
    if (self) {
        NSInteger rand = arc4random() %5 +1;
        self.defalutRoomImg = kIMAGEMake(kstrForMat(kHMD("mine_head_bg"), @(rand).stringValue));
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    SDCycleScrollView *qyParm_cycleView = [SDCycleScrollView cycleScrollViewWithFrame:CGRectZero delegate:self placeholderImage:self.defalutRoomImg];
    qyParm_cycleView.bannerImageViewContentMode = UIViewContentModeScaleAspectFill ;
    qyParm_cycleView.currentPageDotImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_current_dot")];
    qyParm_cycleView.pageDotImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_other_dot")];
    qyParm_cycleView.pageControlBottomOffset = kScaleWidth(52);
    qyParm_cycleView.clipsToBounds = true;
    [self addSubview:qyParm_cycleView];
    self.qyParm_cycleView = qyParm_cycleView;
    qyParm_cycleView.needEffect = true;
    
    qyParm_cycleView.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(280) + kNavigationBarHeight);

    UILabel *idleftLabel = [[UILabel alloc] init];
    idleftLabel.text = @"ID";
    idleftLabel.textAlignment = NSTextAlignmentCenter;
    idleftLabel.font = kGlobelSemiboldFont(12);
    idleftLabel.textColor = kWhiteColor;
    [self addSubview:idleftLabel];
    [idleftLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(18));
        make.bottom.equalTo(qyParm_cycleView.mas_bottom).offset(-kScaleWidth(32));
    }];
    
    YYLabel *qyParm_idLabel = [[YYLabel alloc] init];
    qyParm_idLabel.textColor = kWhiteColor;
    qyParm_idLabel.font = kGlobelRegularFont(12);
    [self addSubview:qyParm_idLabel];
    self.qyParm_idLabel = qyParm_idLabel;
    [self.qyParm_idLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(idleftLabel);
        make.left.equalTo(idleftLabel.mas_right).offset(kScaleWidth(8));
        make.height.mas_equalTo(kScaleWidth(18.5));
    }];
    
    
    UIButton *copybut = [UIButton new];
    [copybut addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        UIPasteboard * pastboard = [UIPasteboard generalPasteboard];
        pastboard.string = qyParm_idLabel.text;
        [Toast showTipsViewWithString:[NSString stringWithFormat:@"复制了%@ID",kPRODUCTNAME]];
    }];
    [copybut setImage:kIMAGEMake(kHMD("icon_copy_white")) forState:UIControlStateNormal];
    [self addSubview:copybut];
    [copybut mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_idLabel.mas_right).offset(kScaleWidth(4));
        make.centerY.equalTo(qyParm_idLabel);
    }];
    [copybut setEnlargeEdgeWithTop:10 right:10 bottom:10 left:10];

    
    
    UIView *whciView = [UIView new];
    whciView.backgroundColor = kWhiteColor;
    [self addSubview:whciView];
    whciView.layer.cornerRadius = kScaleWidth(32);
    
    QYCLA_AvatarView *qyParm_avatarView = [[QYCLA_AvatarView alloc] init];
    [self addSubview:qyParm_avatarView];
    self.qyParm_avatarView = qyParm_avatarView;
    qyParm_avatarView.userInteractionEnabled = true;
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)];
    [qyParm_avatarView addGestureRecognizer:tap];
    
    whciView.whc_SizeWH(kScaleWidth(64)).whc_CenterToView(CGPointZero, qyParm_avatarView);
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    CGFloat spac = kScaleWidth(60 - 60/scale)/2;
    
    
    qyParm_avatarView.whc_Size(kScaleWidth(60)*scale, kScaleWidth(60)*scale).whc_LeftSpace(kScaleWidth(18)-spac).whc_BottomSpaceToView(-kScaleWidth(4), idleftLabel);
    
    
    self.room_btn = [[QYCLA_GradientButton alloc] init];
    self.room_btn.qyParm_gradientType = YZEGradientTypeLeftToRight;
    self.room_btn.qyParm_gradientColorArrays = @[kColor(0xFF546B),kColor(0xF269E4)];
    self.room_btn.titleLabel.font = kGlobelRegularFont(9);
    [self.room_btn setImage:[UIImage imageNamed:@"home_page_play"] forState:UIControlStateNormal];
    [self.room_btn setTitle:@"正在房间" forState:UIControlStateNormal];
    [self.room_btn setTitleColor:kWhiteColor forState:UIControlStateNormal];
    [self.room_btn addTarget:self action:@selector(pushToRoom) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:self.room_btn];
    self.room_btn.whc_BottomSpaceEqualViewOffset(qyParm_avatarView, kScaleWidth(7)).whc_CenterXToView(0, qyParm_avatarView).whc_Size(kScaleWidth(64), kScaleWidth(14));
    kCornerViewBorderRadius(self.room_btn, kScaleWidth(7), 0, UIColor.clearColor);
    
    
    
    UIButton *fansbtn = [[UIButton alloc] init];
    [fansbtn setTitle:@"粉丝团" forState:UIControlStateNormal];
    [fansbtn setTitleColor:kWhiteColor forState:UIControlStateNormal];
    fansbtn.titleLabel.font = kGlobelMediumFont(14);
    fansbtn.backgroundColor = [UIColor ls_colorWithHexString:@"#000000" alpha:0.5];
    [self addSubview:fansbtn];
    self.qyParm_fansBtn = fansbtn;
    fansbtn.hidden = true;
    
    kCornerViewBorderRadius(fansbtn, kScaleWidth(19), kScaleWidth(1), kWhiteColor);
    [fansbtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(kScaleWidth(16));
        make.bottom.equalTo(qyParm_avatarView.mas_top).offset(kScaleWidth(19));
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(100), kScaleWidth(38)));
    }];
    
    MJWeakSelf
    [fansbtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        QYCLA_HomepageFasnRankVC *qyParm_follow = [[QYCLA_HomepageFasnRankVC alloc] init];
        qyParm_follow.user_id = weakSelf.qyParm_baseModel.user_id;
        qyParm_follow.avatar = weakSelf.qyParm_baseModel.user_avatar;
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_follow animated:YES];
    }];

    QYCLA_GradientView * colorView = [[QYCLA_GradientView alloc] initWithFrame:CGRectZero];
    colorView.qyParm_gradientType = YZEGradientTypeTopToBottom;
    colorView.qyParm_gradientColorArrays = @[kColor(0xEBFFC9),kColor(0xF6F8FA)];
    colorView.size = CGSizeMake(kWidth, kScaleWidth(150));
    [colorView qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:kScaleWidth(12)];
    [self addSubview:colorView];
    
    [colorView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(qyParm_cycleView.mas_bottom).offset(-kScaleWidth(20));
        make.left.right.offset(0);
        make.height.offset(kScaleWidth(150));
    }];
    
    [self bodyaddsubView:colorView];
}

- (void)bodyaddsubView:(UIView *)bodyView {
    
    MJWeakSelf
    self.qyParm_nameLab = [UILabel newLabByColor:kColor(0x181818) font:kGlobelMediumFont(20)];
    [bodyView addSubview:self.qyParm_nameLab];
    self.qyParm_nameLab.whc_LeftSpace(kScaleWidth(16)).whc_TopSpace(kScaleWidth(20)).whc_Width(kScaleWidth(150)).whc_LessOrEqual();
    
    WStarsLevView *levView = [WStarsLevView new];
    [bodyView addSubview:levView];
    self.levView = levView;
    self.levView.whc_LeftSpaceEqualView(self.qyParm_nameLab).whc_TopSpaceToView(kScaleWidth(10),self.qyParm_nameLab);
    
    self.qyParm_sexImg = [UIImageView new];
    [bodyView addSubview:self.qyParm_sexImg];
    self.qyParm_sexImg.whc_LeftSpaceEqualView(self.qyParm_nameLab).whc_TopSpaceToView(kScaleWidth(10), levView).whc_SizeWH(kScaleWidth(14));

    
    self.qyParm_userLevelView = [QYCLA_XZLevelLabelView new];
    self.qyParm_userLevelView.frame = CGRectMake(0, 0, 0, 0);
    [bodyView addSubview:self.qyParm_userLevelView];
    self.qyParm_userLevelView.whc_LeftSpaceToView(kScaleWidth(3), self.qyParm_sexImg).whc_CenterYToView(0, self.qyParm_sexImg);


    UIImageView *qyParm_userNewImg = [UIImageView new];
    qyParm_userNewImg.contentMode = UIViewContentModeScaleAspectFit;
    self.qyParm_userNewImg = qyParm_userNewImg;
    [bodyView addSubview:qyParm_userNewImg];
    qyParm_userNewImg.whc_LeftSpaceToView(kScaleWidth(3), self.qyParm_userLevelView).whc_CenterYToView(0, self.qyParm_userLevelView).whc_Size(kNEWUSERICONWIDTH, kNEWUSERICONHEIGHT);
    
    
    QYCLA_YZESkillSharingVoiceView *qyParm_voiceView = [[QYCLA_YZESkillSharingVoiceView alloc] initWithFrame4:CGRectMake(kWidth - kScaleWidth(100) - kScaleWidth(16),  kScaleWidth(20), kScaleWidth(100), kScaleWidth(32))];
    self.qyParm_voiceView = qyParm_voiceView;
    [bodyView addSubview:qyParm_voiceView];
    
    qyParm_voiceView.qyParm_playHandler = ^{
        if (!weakSelf.qyParm_voiceView.isPlaying) {
            [QYCLA_MGJRouter openURL:kHMD("voice_stop3")];

            [QYCLA_MGJRouter openURL:kHMD("voice_stop2")];

            if (!weakSelf.qyParm_voiceView.isMy) {
                [[RequestManager shareInstance]qyFunc_requestWithPath:qyParm_W_VISITSTAT pamameters:@{kHMD("to_user_id"):weakSelf.qyParm_baseModel.user_id,@"type":kHMD("user_visit_listen_voice")} qySucHandler:^(id  _Nonnull responseObject) {

                } qyFiaHandler:^(NSError * _Nonnull error) {
                }];
            }
        }
        if (weakSelf.qyParm_baseModel.user_voice_intro.isNotBlank && weakSelf.qyParm_baseModel.user_voice_intro_duration.isNotBlank) {

        }else{
            if (weakSelf.qyParm_voiceView.isMy) {
                QYCLA_NewAddVoiceController *orderVC = [[QYCLA_NewAddVoiceController alloc] init];
                [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:orderVC animated:true];
                orderVC.qyParm_voiceSkillHandler = ^(NSString * _Nonnull qyParm_urlString, NSInteger qyParm_recordDuration) {
                    
                    weakSelf.qyParm_baseModel.user_voice_intro = qyParm_urlString;
                    weakSelf.qyParm_baseModel.user_voice_intro_duration = @(qyParm_recordDuration).stringValue;
                    
                    [weakSelf.qyParm_voiceView qyFunc_setViewDataWithVoiceUrl:qyParm_urlString voiceDuration:@(qyParm_recordDuration).stringValue isPlaying:false];
                };
                
            }else{
                [Toast showTipsViewWithString:@"他没有录制语音介绍哦~"];
            }
        }
    };
    [QYCLA_MGJRouter registerURLPattern:kHMD("voice_stop1") toHandler:^(NSDictionary *routerParameters) {
        [weakSelf.qyParm_voiceView qyFunc_showVoicePlayingStatus:false];
    }];
    
}

- (void)setQyParm_baseModel:(QYCLA_HomePageBaseModel *)qyParm_baseModel{
    _qyParm_baseModel = qyParm_baseModel;
    if (qyParm_baseModel == nil) {
        return;;
    }

    UIFont *numIdFont = kGlobelRegularFont(12);
    NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];
    NSMutableAttributedString *numId = [[NSMutableAttributedString alloc] init];
    if ([qyParm_baseModel.user_number qyFunc_isSpecialNumber]) {
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:kHMD("pretty_number_icon")] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kNUMBERICONWIDTH, kNUMBERICONHEIGHT) alignToFont:numIdFont alignment:YYTextVerticalAlignmentCenter];
        [numId appendAttributedString:attachText];
        [numId appendAttributedString:blank];
    }
    
    [numId yy_appendString:kstrForMat(kHMD(""), qyParm_baseModel.user_number)];
    numId.yy_color = kWhiteColor;
    numId.yy_font = numIdFont;
    self.qyParm_idLabel.attributedText = numId;
    
    self.qyParm_nameLab.text = qyParm_baseModel.user_nickname;

    
    if ([qyParm_baseModel.user_written_off_flg isEqualToString:@"Y"] || [qyParm_baseModel.user_login_forbid_flg isEqualToString:@"Y"]) {

        self.qyParm_tipsLabel.hidden = false;
        self.qyParm_tipsLabel.text = [qyParm_baseModel.user_login_forbid_flg isEqualToString:@"Y"]?@"该用户已被关进小黑屋":@"该用户已经主动注销帐号";
        self.qyParm_cycleView.localizationImageNamesGroup = @[[QYCLA_Image qyFunc_imageNamed:[qyParm_baseModel.user_login_forbid_flg isEqualToString:@"Y"]?kHMD("home_page_cycle_forbbiden_default"):kHMD("home_page_cycle_logout_default")]];

        [self.qyParm_avatarView qyFunc_setViewDataWithAvatarUrl:qyParm_baseModel.user_avatar decorationUrl:@""];

        self.qyParm_voiceView.hidden = true;
        self.qyParm_bodyView.hidden = true;
        return;
    }
    
    
    [self.levView ksetLevel:qyParm_baseModel.user_stars];
    self.levView.whc_Size(self.levView.width, self.levView.height);
  
    _qyParm_sexImg.image = kIMAGEMake([qyParm_baseModel.user_gender qyFunc_returnSexImageNamedWithUserGender]);
    
    if ([qyParm_baseModel.user_gender isEqualToString:kFemale]) {
        self.room_btn.qyParm_gradientColorArrays = @[kColor(0xFF546B),kColor(0xF269E4)];
    } else {
        self.room_btn.qyParm_gradientColorArrays = @[kColor(0x5497FF),kColor(0x00DDFF)];
    }
    [self.room_btn setNeedsDisplay];

    NSArray *imageArray = qyParm_baseModel.user_image;
    if (imageArray.count > 0) {
        NSMutableArray *array = [NSMutableArray array];
        for (QYCLA_EditAlbumModel *model in imageArray) {
            [array addObject:model.user_image_url];
        }
        self.qyParm_cycleView.imageURLStringsGroup = array;
    }else{
        self.qyParm_cycleView.localizationImageNamesGroup = @[self.defalutRoomImg];
    }

    [self.qyParm_avatarView qyFunc_setViewDataWithAvatarUrl:qyParm_baseModel.user_avatar decorationUrl:qyParm_baseModel.user_frame_source WithSvgaUrl:qyParm_baseModel.user_avatar_frame_svga];
    
    if ([qyParm_baseModel.user_show_new isEqualToString:@"Y"]) {
        [self.qyParm_userNewImg setImage:[NSString qyFunc_backMenxinImg:qyParm_baseModel.user_agent_category]];
    }else{
        if ([qyParm_baseModel.user_group_flg isEqualToString:@"S"]) {
            [self.qyParm_userNewImg setImage:kIMAGEMake(kHMD("icon_room_official"))];
            self.qyParm_userNewImg.whc_Size(kUSERROLEICONWIDTH, kUSERROLEICONHEIGHT);
        }
    }
    
    [self.qyParm_userLevelView setLevle:qyParm_baseModel.user_rich_level qyParm_user_charm_level:qyParm_baseModel.user_charm_level KnighthoodUrl:qyParm_baseModel.user_nobility_source titleUrl:qyParm_baseModel.user_title_source];
    [self.qyParm_userLevelView setGuildShow:qyParm_baseModel.organization_name withImg:qyParm_baseModel.organization_level_icon];

    self.qyParm_userLevelView.whc_Size(self.qyParm_userLevelView.size.width, self.qyParm_userLevelView.size.height);

    if ([[QYCLA_UserDefaults qyFunc_getUserModel].user_id isEqualToString:qyParm_baseModel.user_id]) {
        self.qyParm_voiceView.isMy = true;
    }

    if (qyParm_baseModel.user_voice_intro.isNotBlank && qyParm_baseModel.user_voice_intro_duration.isNotBlank) {
        [self.qyParm_voiceView qyFunc_setViewDataWithVoiceUrl:qyParm_baseModel.user_voice_intro voiceDuration:qyParm_baseModel.user_voice_intro_duration isPlaying:false];

        if (![[QYCLA_UserDefaults qyFunc_getUserModel].user_id isEqualToString:qyParm_baseModel.user_id]) {
            if (QYCLA_JPSuspensionEntrance.sharedInstance.qyParm_suspensionView != nil &&QYCLA_JPSuspensionEntrance.sharedInstance.qyParm_currentSuspensionId.isNotBlank) {
            }else{
//                [self performSelector:@selector(qyFunc_startVoice) withObject:nil afterDelay:0.5];
            }
        }
    }else{
        if (self.qyParm_voiceView.isMy) {
            [self.qyParm_voiceView qyFunc_setViewDataWithVoiceUrl:kHMD("stop") voiceDuration:@"0" isPlaying:false];

        }else{
            self.qyParm_voiceView.hidden = true;
        }
    }
    
    if ((qyParm_baseModel.user_enter_room.room_id.isNotBlank && ![qyParm_baseModel.user_enter_room.room_id isEqualToString:@"0"]) || [qyParm_baseModel.room_type isEqualToString:kHMD("music_game")] || [qyParm_baseModel.room_type isEqualToString:kHMD("music_team")]) {
        self.room_btn.hidden = NO;
    } else {
        self.room_btn.hidden = YES;
    }
}


- (void)fanstSetArray:(NSArray *)arr withCount:(NSInteger)count{
    self.qyParm_fansBtn.hidden = false;
}

-(void)pushToRoom {
    
    NSString *room_id = self.qyParm_baseModel.user_enter_room.room_id;
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:self.qyParm_baseModel.user_id room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {
    }];
}

- (void)qyFunc_tapAvatar {
    
//    NSMutableArray *items = [NSMutableArray new];
//    
//    YYPhotoGroupItem *item = [YYPhotoGroupItem new];
//    UIView *qyParm_fromView = self.qyParm_avatarView.qyParm_avatarImageView;
//    item.qyParm_thumbView = self.qyParm_avatarView.qyParm_avatarImageView;
//    item.qyParm_largeImageURL = [NSURL URLWithString:self.qyParm_baseModel.user_avatar];
//    [items addObject:item];
//
//    QYCLA_YYPhotoGroupView *view = [[QYCLA_YYPhotoGroupView alloc] initWithGroupItems:items];
//    [view qyFunc_presentFromImageView:qyParm_fromView toContainer:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController.tabBarController.view animated:YES completion:nil];
}


- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index{

//    NSArray *imageArray = self.qyParm_baseModel.user_image;
//    
//    if (imageArray.count <= 0) {
//        return;
//    }
//    
//    UIView *qyParm_fromView = nil;
//    
//    NSMutableArray *items = [NSMutableArray new];
//    
//    for (NSInteger i = 0; i < imageArray.count; i++) {
//        QYCLA_EditAlbumModel *model = imageArray[i];
//        
//        SDCollectionViewCell * cell = (SDCollectionViewCell *)[cycleScrollView.mainView cellForItemAtIndexPath:[NSIndexPath indexPathForItem:i inSection:0]];
//
//        UIImageView *imageView = cell.imageView;
//        
//        YYPhotoGroupItem *item = [YYPhotoGroupItem new];
//        item.qyParm_thumbView = imageView;
//        item.qyParm_largeImageURL = [NSURL URLWithString:model.user_image_url];
//        item.qyParm_largeImageSize = CGSizeMake(kWidth, kHeight);
//        [items addObject:item];
//        if (i == index) {
//            qyParm_fromView = imageView;
//        }
//    }
//    QYCLA_YYPhotoGroupView *v = [[QYCLA_YYPhotoGroupView alloc] initWithGroupItems:items];
//    [v qyFunc_presentFromImageView:qyParm_fromView toContainer:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].view animated:NO completion:nil qyFunc_dismissAnimated:NO];
//    kWeakObj(self);
//    v.scrollHandler = ^(NSInteger index) {
//        kStrongObj(self);
//        [self.qyParm_cycleView makeScrollViewScrollToIndex:index];
//    };


}
- (void)qyFunc_touchFans {
    
    QYCLA_XZMainFansListVC *qyParm_follow = [[QYCLA_XZMainFansListVC alloc] init];
    qyParm_follow.qyParm_vcType = XZMainFansListVCTypeFans;
    qyParm_follow.user_id = self.qyParm_baseModel.user_id;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_follow animated:YES];
}





- (void)qyFunc_pauseVoice {
    [NSObject cancelPreviousPerformRequestsWithTarget:self];
    [self.qyParm_voiceView qyFunc_pauseVoice];
}

- (void)qyFunc_startVoice {
    [self.qyParm_voiceView qyFunc_playVoice];
}

- (void)updateHeaderImageViewFrameWithOffsetY:(CGFloat)offsetY
{
  
   
}




@end

