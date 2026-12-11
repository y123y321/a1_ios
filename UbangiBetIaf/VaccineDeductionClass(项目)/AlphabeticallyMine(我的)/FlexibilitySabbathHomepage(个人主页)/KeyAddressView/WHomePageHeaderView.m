
#import "WHomePageHeaderView.h"

#import "WHC_AutoLayout.h"
#import "QYCLA_AvatarView.h"
#import "SDCycleScrollView.h"
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_XZMainFansListVC.h"

#import "QYCLA_XZLevelLabelView.h"
#import "QYCLA_PublicLabel.h"
#import "QYCLA_GrabSingViewModel.h"
#import "QYCLA_YZESkillSharingVoiceView.h"


#import "QYCLA_XZLevelLabelView.h"
#import "HWPanModal.h"
#import "QYCLA_HomePageBaseEnterRoomView.h"
#import "QYCLA_HomepageFasnRankVC.h"

#import "WHomePageRoomView.h"
#import "WHomePageSkillView.h"
#import "WHomePagePhotoView.h"
#import "WHomePageFansView.h"
#import "WUserGiftWallVC.h"

#import "WHomePageBtwView.h"

@interface WHomePageHeaderView()<SDCycleScrollViewDelegate>
@property(nonatomic, strong) UIImageView *qyParm_bgImgView;



@property (strong, nonatomic)  UIButton *qyParm_giftBtn;


@property (strong, nonatomic)  UIView *qyParm_bodyView;
@property (strong, nonatomic)  UIImageView *qyParm_sexImg;
@property (strong, nonatomic)  UIImageView *qyParm_lhImg;
@property (strong, nonatomic)  UILabel *qyParm_idLabel;



@property (strong, nonatomic)  UILabel *qyParm_signatureLab;




@property(nonatomic, strong) WHomePagePhotoView *qyParm_photoListView;
@property(nonatomic, strong) WHomePageRoomView *qyParm_roomListView;
@property(nonatomic, strong) WHomePageSkillView *qyParm_skillListView;
@property(nonatomic, strong) WHomePageFansView *qyParm_fansView;
@property(nonatomic, strong) WHomePageBtwView *qyParm_btwView;

@property(nonatomic, assign) BOOL needData;
@end

@implementation WHomePageHeaderView



- (instancetype)initwithImg:(UIImage *)img{
    if (self == [super init]) {
        [self setupUI];
    }
    return self;
}


- (void)setupUI {
    self.backgroundColor = kBackgroundColor;
    UIView *qyParm_bodyView = [UIView new];
    self.qyParm_bodyView = qyParm_bodyView;
    [self addSubview:qyParm_bodyView];
    qyParm_bodyView.hidden = true;

    WHomePageFansView *fansview = [WHomePageFansView new];
    fansview.hidden = true;
    self.qyParm_fansView = fansview;
    [qyParm_bodyView addSubview:fansview];
    fansview.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(0);
    fansview.userInteractionEnabled = true;
    [fansview addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(qyFunc_touchFansteam)]];

    WHomePageSkillView *rskillV = [WHomePageSkillView new];
    [qyParm_bodyView addSubview:rskillV];
    self.qyParm_skillListView = rskillV;
    rskillV.whc_LeftSpace(0).whc_RightSpace(0).whc_Height(0).whc_TopSpaceToView(0, fansview);
    
    WHomePageBtwView *rskillV213 = [WHomePageBtwView new];
    [qyParm_bodyView addSubview:rskillV213];
    self.qyParm_btwView = rskillV213;
    rskillV213.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpaceToView(0, rskillV).whc_Height(0);
    rskillV213.hidden = true;

    WHomePagePhotoView *photView = [WHomePagePhotoView new];
    self.qyParm_photoListView = photView;
    [qyParm_bodyView addSubview:photView];
    
    photView.whc_TopSpaceToView(0, rskillV213).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(0);

    WHomePageRoomView *roomV = [WHomePageRoomView new];
    [qyParm_bodyView addSubview:roomV];
    self.qyParm_roomListView = roomV;
    roomV.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpaceToView(0, photView).whc_Height(1);
    qyParm_bodyView.whc_TopSpace(kScaleWidth(16)).whc_CenterX(0).whc_Width(kWidth).whc_BottomSpaceEqualView(roomV);
}




- (UILabel *)backLab:(UIColor *)textColor :(UIFont *)font {
    UILabel *lab1 = [UILabel new];
    lab1.textColor = textColor;
    lab1.font = font;
    return lab1;
}




- (void)setQyParm_baseModel:(QYCLA_HomePageBaseModel *)qyParm_baseModel{
    _qyParm_baseModel = qyParm_baseModel;

    if (self.needData) {
        self.qyParm_roomListView.user_id = qyParm_baseModel.user_id;
        UILabel *lab1232 = [self.qyParm_bodyView viewWithTag:8888];
        if ([[QYCLA_UserDefaults qyFunc_getUserModel].user_id isEqualToString:qyParm_baseModel.user_id]) {
            self.qyParm_photoListView.qyParm_titleLab.text = @"我的相册";
            self.qyParm_roomListView.qyParm_titleLab.text = @"我的房间";
            self.qyParm_photoListView.qyParm_isMy = true;
            self.qyParm_skillListView.qyParm_isMy = true;
        }else{
            self.qyParm_photoListView.qyParm_titleLab.text = @"Ta的相册";
            self.qyParm_roomListView.qyParm_titleLab.text = @"Ta的房间";
        }


        NSArray *imageArray = qyParm_baseModel.user_image;
        if (imageArray.count > 0) {
            NSMutableArray *array = [NSMutableArray array];
            for (QYCLA_EditAlbumModel *model in imageArray) {
                [array addObject:model.user_image_url];
            }
            [self.qyParm_photoListView setDataArr:array];
            self.qyParm_photoListView.whc_Height(kScaleWidth(124));
            self.qyParm_photoListView.hidden = false;
        }else{
            [self.qyParm_photoListView setDataArr:@[]];
            self.qyParm_photoListView.whc_Height(0);
            self.qyParm_photoListView.hidden = true;
        }

        if ([[QYCLA_UserDefaults qyFunc_getUserModel].user_id isEqualToString:qyParm_baseModel.user_id]) {
            self.qyParm_photoListView.hidden = false;
            self.qyParm_photoListView.whc_Height(kScaleWidth(124));
        }


        [self updateHeight];

        return;
    }
    

    if ([qyParm_baseModel.user_written_off_flg isEqualToString:@"Y"] || [qyParm_baseModel.user_login_forbid_flg isEqualToString:@"Y"]) {








        
        self.qyParm_bodyView.hidden = true;
        self.qyParm_signatureLab.hidden = true;



        return;
    }
    self.qyParm_bodyView.hidden = false;


    
    
    self.qyParm_roomListView.user_id = qyParm_baseModel.user_id;
    UILabel *lab1232 = [self.qyParm_bodyView viewWithTag:8888];
    if ([[QYCLA_UserDefaults qyFunc_getUserModel].user_id isEqualToString:qyParm_baseModel.user_id]) {
        self.qyParm_photoListView.qyParm_titleLab.text = @"我的相册";
//        self.qyParm_roomListView.qyParm_titleLab.text = @"我的房间";
        self.qyParm_photoListView.qyParm_isMy = true;
        self.qyParm_skillListView.qyParm_isMy = true;
    }else{
        self.qyParm_photoListView.qyParm_titleLab.text = @"Ta的相册";
//        self.qyParm_roomListView.qyParm_titleLab.text = @"Ta的房间";
    }


    NSArray *imageArray = qyParm_baseModel.user_image;
        [self.qyParm_photoListView setDataArr:@[]];
        self.qyParm_photoListView.whc_Height(0);
        self.qyParm_photoListView.hidden = true;
    
    [self updateHeight];

}

- (void)setQyParm_roomArray:(NSArray *)qyParm_roomArray{
    _qyParm_roomArray = qyParm_roomArray;
//    if (self.needData) {
//        return;
//    }
    self.qyParm_roomListView.hidden = true;
    self.qyParm_roomListView.whc_Height(1);
    if (qyParm_roomArray.count == 0) {
    }else{
        self.qyParm_roomListView.hidden = false;
        self.qyParm_roomListView.whc_Height(kScaleWidth(140));
    }
    [self.qyParm_roomListView setDataArr:qyParm_roomArray];
    [self updateHeight];
}

- (void)setQyParm_skillArray:(NSArray *)qyParm_skillArray{
    _qyParm_skillArray = qyParm_skillArray;
    if (self.needData) {
        return;
    }

    if (kISTechnician) {
        qyParm_skillArray = @[];
        self.qyParm_skillListView.qyParm_isMy = false;
    }
    if (qyParm_skillArray.count == 0) {
        if (self.qyParm_skillListView.qyParm_isMy) {
            self.qyParm_skillListView.hidden = false;
            self.qyParm_skillListView.whc_Height(kScaleWidth(108));
        }else{
            self.qyParm_skillListView.hidden = true;
            self.qyParm_skillListView.whc_Height(0);
        }
    }else{
        self.qyParm_skillListView.hidden = false;
//        self.qyParm_skillListView.whc_Height(kScaleWidth(268));
    }
    NSMutableArray *arr = [NSMutableArray arrayWithArray:qyParm_skillArray];
    [self.qyParm_skillListView setDataArr:arr];

    if (qyParm_skillArray.count != 0) {
        self.qyParm_skillListView.whc_Height(self.qyParm_skillListView.height);
    }
//    [self.qyParm_skillListView setDataArr:qyParm_skillArray];
    [self updateHeight];
}

- (void)fanstSetArray:(NSArray *)arr withCount:(NSInteger)count{
    self.qyParm_fansView.hidden = false;
    self.qyParm_fansView.whc_Height(kScaleWidth(72));
    [self.qyParm_fansView fanstSetArray:arr withCount:count];
    [self updateHeight];
}

- (void)btwSetArray:(NSArray *)arr{
    self.qyParm_btwView.hidden = false;
    [self.qyParm_btwView btwSetArray:arr user:[QYCLA_UserModel yy_modelWithJSON:[self.qyParm_baseModel yy_modelToJSONString]]];
    [self updateHeight];
}

- (void)updateHeight {
    MJWeakSelf
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (weakSelf.qyParm_changeHeight) {
            weakSelf.qyParm_changeHeight(weakSelf.qyParm_bodyView.whc_maxY);
        }
    });

}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.qyParm_bodyView qyFunc_cornerWithRectCorner:^(YZERectCorner * _Nonnull rectCorner) {
        rectCorner.radius = YZERectCornerRadiusMake(kScaleWidth(12), kScaleWidth(12), 0, 0);
        rectCorner.borderColor = [UIColor clearColor];
        rectCorner.borderWidth = 0.5;
    }];
    
}




- (void)clickRoom{
    NSString *room_id = self.qyParm_baseModel.user_enter_room.room_id;
    
    [QYCLA_BuriedPointTool insertPointRoomType:PointRoomPageEnter];
    if (room_id.isNotBlank && room_id.intValue != 0) {
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:self.qyParm_baseModel.user_id room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




        }];
        return;
    }
    if (self.qyParm_baseModel.room_id.intValue == 0) {
        return;
    }
    if ([self.qyParm_baseModel.room_type isEqualToString:kHMD("music_game")]) {


        [QYCLA_GrabSingViewModel GoGameRoomId:self.qyParm_baseModel.room_id InvitationCode:self.qyParm_baseModel.user_id enter_type:@"" qySucHandler:^(id  _Nonnull model) {




        }];
    }else{
        MJWeakSelf
        [QYCLA_GrabSingViewModel GetCodeTeamId:self.qyParm_baseModel.room_id UserId:self.qyParm_baseModel.user_id invite:nil  qySucHandler:^(NSDictionary * _Nonnull qyParm_dict) {
           NSString *cate = qyParm_dict[@"category"];



           if ([cate isEqualToString:kHMD("game")]) {

               NSString *qyParm_teamId = qyParm_dict[kHMD("game_id")];

               [QYCLA_GrabSingViewModel GoGameRoomId:qyParm_teamId InvitationCode:weakSelf.qyParm_baseModel.user_id enter_type:@"" qySucHandler:^(id  _Nonnull model) {




               }];
           }else{
               [QYCLA_GrabSingViewModel GoTeamRoomWithRoomId:weakSelf.qyParm_baseModel.room_id type:(XZGrabSingTypeProfile) qySucHandler:^(NSArray * _Nonnull arrData) {
               }];
           }
        }];
    }
}

- (void)qyFunc_pauseVoice {
    [self.qyParm_skillListView qyFunc_pauseVoice];
}



- (void)updateHeaderImageViewFrameWithOffsetY:(CGFloat)offsetY
{
    if (offsetY > 0) {
        return;
    }
    CGFloat heig = kScaleWidth(290)+kNavigationBarHeight - offsetY + kScaleWidth(10);
}



- (void)qyFunc_touchFollow {
    QYCLA_XZMainFansListVC *qyParm_follow = [[QYCLA_XZMainFansListVC alloc] init];
    qyParm_follow.qyParm_vcType = XZMainFansListVCTypeConcern;
    qyParm_follow.user_id = self.qyParm_baseModel.user_id;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_follow animated:YES];
}

- (void)qyFunc_touchFans {
    
    QYCLA_XZMainFansListVC *qyParm_follow = [[QYCLA_XZMainFansListVC alloc] init];
    qyParm_follow.qyParm_vcType = XZMainFansListVCTypeFans;
    qyParm_follow.user_id = self.qyParm_baseModel.user_id;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_follow animated:YES];
}

- (void)qyFunc_touchFansteam {
    
    QYCLA_HomepageFasnRankVC *qyParm_follow = [[QYCLA_HomepageFasnRankVC alloc] init];
    qyParm_follow.user_id = self.qyParm_baseModel.user_id;
    qyParm_follow.avatar = self.qyParm_baseModel.user_avatar;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_follow animated:YES];
}


@end
