


#import "QYCLA_VoiceRoomFunctionMoreView.h"
#import "QYCLA_VoiceRoomTotalBaseController.h"
#import "QYCLA_VoiceLiveRoomTotalController.h"
#import "LEEAlert.h"

#import "WHC_AutoLayout.h"
#import "QYCLA_XZSoundListView.h"


#import "QYCLA_WQWPlayMusicView.h"

//#import "KSudGameTool.h"
#import "QYCLA_YZEUIKit.h"

@interface YZEVoiceRoomFunctionMoreModel : NSObject
@property (nonatomic, assign) BOOL isSelect;

@property (nonatomic, copy) NSString *imageNamed;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) void (^qyParm_selectHandler)(void);

@end
static NSString * const NEED_CLOSE_EFFECTS_STATUS = @"NEED_CLOSE_EFFECTS_STATUS";
@implementation YZEVoiceRoomFunctionMoreModel

+ (instancetype)qyFunc_modelWithImageNamed:(NSString *)imageNamed title:(NSString *)title qyParm_selectHandler:(void (^)(void))qyParm_selectHandler {
    
    YZEVoiceRoomFunctionMoreModel *model = [[YZEVoiceRoomFunctionMoreModel alloc] init];
    model.imageNamed = imageNamed;
    model.title = title;
    model.qyParm_selectHandler = qyParm_selectHandler;
    
    return model;
}

@end

@interface YZEVoiceRoomFunctionMoreCell : UICollectionViewCell
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;


@property(nonatomic, weak) UILabel *ingameLab;
@property(nonatomic, copy) NSString *gameID;


@end

@implementation YZEVoiceRoomFunctionMoreCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *iconImageView = [[UIImageView alloc] init];
        [self.contentView addSubview:iconImageView];
        self.iconImageView = iconImageView;
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.textAlignment = NSTextAlignmentCenter;
        titleLabel.font = kGlobelRegularFont(10);
        titleLabel.textColor = kTitleColor666;
        [self.contentView addSubview:titleLabel];
        self.titleLabel = titleLabel;
        
        
        self.iconImageView.whc_SizeWH(kScaleWidth(36)).whc_CenterX(0).whc_CenterY(-kScaleWidth(10));
        self.titleLabel.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(6), self.iconImageView);

        
        UILabel *ingamelab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(8)];
        ingamelab.text = @"游戏中";
        self.ingameLab = ingamelab;
        ingamelab.backgroundColor = kRedColor;
        ingamelab.layer.cornerRadius = kScaleWidth(6);
        ingamelab.layer.borderColor = kWhiteColor.CGColor;
        ingamelab.layer.borderWidth = 0.5;
        ingamelab.layer.masksToBounds = true;
        ingamelab.hidden = true;
        
        [self.contentView addSubview:ingamelab];

        ingamelab.whc_RightSpaceEqualView(iconImageView).whc_TopSpaceEqualView(iconImageView);
    }
    return self;
    
}

//- (void)qyFunc_setCellDataWithModel2:(KSudGameModel *)model {
//    self.iconImageView.whc_SizeWH(kScaleWidth(50));
//    if (!model.game_id.isNotBlank) {
//        self.titleLabel.text = @"关闭游戏";
//        self.iconImageView.image = kIMAGEMake(@"sud_game_close");
//    }else{
//        self.titleLabel.text = model.game_name;
//        [self.iconImageView qyFunc_setImageWithUrl:model.game_icon];
//    }
//
//    self.ingameLab.hidden = true;
//    if (model.game_id.isNotBlank) {
//        if ([self.gameID isEqualToString:model.game_id]) {
//            self.ingameLab.hidden = false;
//        }
//    }
//}


- (void)qyFunc_setCellDataWithModel:(YZEVoiceRoomFunctionMoreModel *)model {
    self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:model.imageNamed];
    self.titleLabel.text = model.title;
}


@end


@interface QYCLA_VoiceRoomFunctionMoreView ()<UICollectionViewDataSource, UICollectionViewDelegate, UIGestureRecognizerDelegate>
@property(nonatomic, copy) NSString *room_id;

@property(nonatomic, assign) BOOL qyParm_inSeat;

@property (nonatomic, strong) QYCLA_XZSoundListView *qyParm_soundListView;
@property (nonatomic, weak) UIView *contentView;


@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) NSMutableArray *dataSourceArray2;
@property (nonatomic, strong) NSMutableArray *dataSourceArray3;

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, weak) UICollectionView *collectionView2;
@property (nonatomic, weak) UICollectionView *collectionView3;

@property(nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_base_model;
@end

static NSString * const reuseId = @"YZEVoiceRoomFunctionMoreCell";
@implementation QYCLA_VoiceRoomFunctionMoreView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
        
    }
    return self;
}

- (void)qyFunc_addGesture {
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

-(BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    if ([touch.view isDescendantOfView:self.contentView]) {
        return NO;
    }
    return YES;
}


- (void)qyFunc_setUpView {
    
    UIView *contView = [UIView new];
    contView.backgroundColor = kColor(0xffffff);
    [self addSubview:contView];
    self.contentView = contView;

    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(65), kScaleWidth(80));
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;

    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(15), 0, kScaleWidth(15));
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.bounces = false;
    [collectionView registerClass:[YZEVoiceRoomFunctionMoreCell class] forCellWithReuseIdentifier:reuseId];
    self.collectionView3 = collectionView;
    
    [contView addSubview:collectionView];
    

    UILabel *lab3 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(14)];
//    lab3.text = @"玩法";
    lab3.backgroundColor = kTitleColor999;
    
    UICollectionViewFlowLayout *layout43 = [[UICollectionViewFlowLayout alloc] init];
    layout43.itemSize = CGSizeMake(kScaleWidth(65), kScaleWidth(80));
    layout43.minimumLineSpacing = 0;
    layout43.minimumInteritemSpacing = kScaleWidth(5);
    layout43.scrollDirection = UICollectionViewScrollDirectionVertical;

    UICollectionView *collectionView2 = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout43];
    collectionView2.contentInset = UIEdgeInsetsMake(0, kScaleWidth(15), 0, kScaleWidth(15));
    collectionView2.dataSource = self;
    collectionView2.delegate = self;
    [collectionView2 registerClass:[YZEVoiceRoomFunctionMoreCell class] forCellWithReuseIdentifier:reuseId];
    self.collectionView2 = collectionView2;
    
    [contView addSubview:collectionView2];

    
    UILabel *lab2 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(14)];
    lab2.text = @"功能";
    

    
    UICollectionViewFlowLayout *layout2 = [[UICollectionViewFlowLayout alloc] init];
    layout2.itemSize = CGSizeMake(kScaleWidth(73), kScaleWidth(90));
    layout2.minimumLineSpacing = 0;
    layout2.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout2.minimumInteritemSpacing = 0;
    
    UICollectionView *collectionView3 = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout2];
    collectionView3.contentInset = UIEdgeInsetsMake(0, kScaleWidth(4), 0, 0);
    collectionView3.dataSource = self;
    collectionView3.delegate = self;
    [collectionView3 registerClass:[YZEVoiceRoomFunctionMoreCell class] forCellWithReuseIdentifier:reuseId];
    self.collectionView = collectionView3;
    [contView addSubview:collectionView3];
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(14)];
    lab1.text = @"娱乐";
    
    
    collectionView.backgroundColor = collectionView2.backgroundColor = collectionView3.backgroundColor = kWhiteColor;
    collectionView.showsHorizontalScrollIndicator = collectionView2.showsHorizontalScrollIndicator = collectionView3.showsHorizontalScrollIndicator = false;

    [contView addSubview:lab3];
    lab3.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_BottomSpaceToView(0, collectionView).whc_Height(0.5);
    [contView addSubview:lab2];
    lab2.whc_LeftSpace(kMargin16).whc_BottomSpaceToView(0, collectionView2);
    [contView addSubview:lab1];
    lab1.whc_LeftSpace(kMargin16).whc_BottomSpaceToView(0, collectionView3);
    lab3.tag = 6565;
    lab3.hidden = true;
    
    
    collectionView.whc_Height(0).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(kSafeAreaBottomHeight);
    collectionView2.whc_Height(kScaleWidth(80 + 90)).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpaceToView(0, collectionView);
    collectionView3.whc_Height(kScaleWidth(90)).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpaceToView(-kScaleWidth(30), collectionView2);
    

    self.contentView.frame = CGRectMake(0, self.height, kWidth, kScaleWidth(200) + kSafeAreaBottomHeight);
    lab2.hidden = true;
    lab1.hidden = true;
}

- (void)set_mic_stop:(BOOL)status{
        return;
    YZEVoiceRoomFunctionMoreModel *qyParm_voice =  [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:status?@"lice_func_icon_guanmai":@"lice_func_icon_close" title:status?@"闭麦中":@"开麦中" qyParm_selectHandler:^{
        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("room_more_function_mic_changge") object:nil];

    }];
    [self.dataSourceArray replaceObjectAtIndex:0 withObject:qyParm_voice];
    [self.collectionView2 reloadData];

}
- (void)set_voice_stop:(BOOL)status{
    YZEVoiceRoomFunctionMoreModel *qyParm_voice =  [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:!status?@"room_more_function_voice_open":@"room_more_function_voice_close" title:@"房间声音" qyParm_selectHandler:^{
        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("room_more_function_voice_changge") object:nil];

    }];
    [self.dataSourceArray replaceObjectAtIndex:self.qyParm_inSeat?1:0 withObject:qyParm_voice];
    [self.collectionView2 reloadData];
}


- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_base_model = qyParm_baseModel;
    self.room_id = qyParm_baseModel.room_id;
    [self.dataSourceArray removeAllObjects];
    
    
    BOOL isHost = qyParm_baseModel.is_onHost;
    [self initDataArr:qyParm_baseModel];
    
    [self.collectionView2 reloadData];
    if (self.dataSourceArray2.count > 0) {
        [self.collectionView3 reloadData];
        self.collectionView3.whc_Height(kScaleWidth(80));
        self.collectionView2.whc_BottomSpaceToView(0, self.collectionView3);

        self.contentView.height += kScaleWidth(80);
        self.contentView.mj_y = self.height;
        [self.contentView viewWithTag:6565].hidden = false;
    }
    
    [self.contentView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(12)];
    [self qyFunc_showView];
    
    if (self.dataSourceArray2.count > 0) {
//        UIView *line1 = [UIView new];
//        [self.contentView addSubview:line1];
//        line1.backgroundColor = kBackgroundColor;
//        line1.whc_BottomSpace(kScaleWidth(235 + 80) + kSafeAreaBottomHeight ).whc_Width(kScaleWidth(340)).whc_CenterX(0).whc_Height(1);

        if (self.qyParm_base_model.is_onSeat || isHost) {
            if (isHost) {
                [self qyParm_soundListView];
                [self getSoundArr];
            }
        }
    }
    

    [self getGamedata];
}

- (void)getGamedata {
    
    MJWeakSelf
//    [KSudGameTool requsetGameConfig:^(id  _Nonnull responseObject) {
//        NSArray *arr = responseObject[@"game_list"];
//        if (arr.count > 0) {
//            [weakSelf.dataSourceArray3 addObjectsFromArray:[NSArray yy_modelArrayWithClass:[KSudGameModel class] json:[arr yy_modelToJSONString]]];
//        }
//        if (weakSelf.qyParm_base_model.isInGame && weakSelf.qyParm_base_model.is_onHost) {
//            KSudGameModel *model = [KSudGameModel new];
//            model.game_id = @"";
//            [weakSelf.dataSourceArray3 insertObject:model atIndex:0];
//        }
//        [weakSelf.collectionView reloadData];
//    }];
}

- (void)initDataArr :(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    MJWeakSelf
    
    BOOL isOwner = qyParm_baseModel.roleType == YZEUserRoleOwner;
    BOOL isAdmin = qyParm_baseModel.roleType == YZEUserRoleAdmin;
    BOOL isSup = qyParm_baseModel.roleType != YZEUserRoleNormal;
    BOOL isHost = qyParm_baseModel.is_onHost;

    
    YZEVoiceRoomFunctionMoreModel *qyParm_voice = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"room_more_function_voice_close" title:@"房间声音" qyParm_selectHandler:^{
        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("room_more_function_voice_changge") object:nil];

    }];
    [self.dataSourceArray addObject:qyParm_voice];

    __block BOOL qyParm_effetsStatus = [QYCLA_UserDefaults qyFunc_needCloseEffects];
    
    NSString *effetsTitle = @"房间特效";

    NSString *effetsImage;
    if (qyParm_effetsStatus == true) {
        effetsImage = kHMD("room_more_function_close_effects");
    } else {
        effetsImage = kHMD("room_more_function_open_effects");

    }
    
    YZEVoiceRoomFunctionMoreModel *closeEffects = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:effetsImage title:effetsTitle qyParm_selectHandler:^{
        
        qyParm_effetsStatus = !qyParm_effetsStatus;
        
        [QYCLA_UserDefaults qyFunc_storeEffectsStatus:qyParm_effetsStatus];
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[kHMD("need_close_effects")] = @(qyParm_effetsStatus);

        
        [QYCLA_MGJRouter openURL:qyParm_MCONeedCloseEffectsRouter withUserInfo:[parameters copy] completion:nil];
        
    }];
    [self.dataSourceArray addObject:closeEffects];
    
    
    
    
    __block BOOL qyParm_effetsStatus2 = [QYCLA_UserDefaults qyFunc_needCloseTitleEffects];
    NSString *effetsTitle2 = @"房间飘屏";

    NSString *effetsImage2;
    if (qyParm_effetsStatus2 == true) {
        effetsImage2 = kHMD("room_more_function_close_effects");
    } else {
        effetsImage2 = kHMD("room_more_function_open_effects");

    }
    
    YZEVoiceRoomFunctionMoreModel *closeEffects2 = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:effetsImage2 title:effetsTitle2 qyParm_selectHandler:^{
        
        qyParm_effetsStatus2 = !qyParm_effetsStatus2;
        
        [QYCLA_UserDefaults qyFunc_storeTitleEffectsStatus:qyParm_effetsStatus2];
        
        
    }];
//    [self.dataSourceArray addObject:closeEffects2];

    
    
    
    
    
    
    YZEVoiceRoomFunctionMoreModel *room_info = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"liveroom_icon_data" title:@"房间信息" qyParm_selectHandler:^{
        
        [QYCLA_MGJRouter openURL:qyParm_MCORoomViewRoomInfoRouter];
        
    }];
    
    if (isSup) {
        [self.dataSourceArray addObject:room_info];
    }
    
    if ([qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive] && qyParm_baseModel.is_MyLive) {
        if (isHost || qyParm_baseModel.is_onSeat ) {
            YZEVoiceRoomFunctionMoreModel *setWelcome = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"liveroom_icon_topic" title:@"话题" qyParm_selectHandler:^{
                [QYCLA_MGJRouter openURL:kHMD("liveroom_more_show_edit_notice")];
            }];
            [self.dataSourceArray addObject:setWelcome];
            YZEVoiceRoomFunctionMoreModel *setWelcome3 = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"liveroom_icon_bg" title:@"背景" qyParm_selectHandler:^{
                [QYCLA_MGJRouter openURL:kHMD("liveroom_more_show_edit_bg")];

            }];
            [self.dataSourceArray addObject:setWelcome3];

            YZEVoiceRoomFunctionMoreModel *setWelcome2 = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"liveroom_icon_notice" title:@"通知粉丝" qyParm_selectHandler:^{
                [weakSelf notictFans];
            }];
            [self.dataSourceArray addObject:setWelcome2];
        }
        
        YZEVoiceRoomFunctionMoreModel *home_honey = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"room_more_function_room_sy" title:@"房间流水" qyParm_selectHandler:^{
            QYCLA_VoiceLiveRoomTotalController *vc = [[QYCLA_VoiceLiveRoomTotalController alloc] init];
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:YES];
        }];
        [self.dataSourceArray addObject:home_honey];
    }else{
        if (isSup) {
            
            YZEVoiceRoomFunctionMoreModel *roomset = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"room_more_set" title:@"房间设置" qyParm_selectHandler:^{
                
                [QYCLA_MGJRouter openURL:qyParm_MCORoomPushToResetRouter];
            }];
            [self.dataSourceArray addObject:roomset];

            YZEVoiceRoomFunctionMoreModel *setWelcome = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"room_more_function_set_welcome" title:@"欢迎语" qyParm_selectHandler:^{
                
                [QYCLA_MGJRouter openURL:qyParm_MCORoomShowSetWelcomeRouter];
            }];
            [self.dataSourceArray addObject:setWelcome];
            if (isOwner || isAdmin) {
                YZEVoiceRoomFunctionMoreModel *home_honey = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"room_more_function_room_sy" title:@"房间流水" qyParm_selectHandler:^{
                    
                    BOOL showGameState = false;
                    if ([qyParm_baseModel.organization_flg isEqualToString:@"Y"] || isOwner) {
                        showGameState = true;
                    }
                    QYCLA_VoiceRoomTotalBaseController *vc = [[QYCLA_VoiceRoomTotalBaseController alloc] init];
                    vc.showGameState = showGameState;
                    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:YES];
                }];
                [self.dataSourceArray addObject:home_honey];
            }
            YZEVoiceRoomFunctionMoreModel *honey = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"room_more_function_honey" title:@"麦位收益" qyParm_selectHandler:^{
                
                [QYCLA_MGJRouter openURL:qyParm_MCORoomSeatHoneyRouter];
                
            }];
            [self.dataSourceArray addObject:honey];
        }
    }
    
    

    if (![qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive] && (isHost || isAdmin ||  isOwner)) {
        YZEVoiceRoomFunctionMoreModel *qyParm_decoration = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"room_more_function_clearhoney" title:@"清空甜心值" qyParm_selectHandler:^{
            
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"提示" content:@"是否清空所有甜心值？" leftTitle:@"取消"  rightRititle:@"清空" rightAction:^{
                [QYCLA_YZEGlobalTool qyFunc_clearSeatHoneyWithSeat_number:@"-1" room_id:weakSelf.room_id];

            }];
        }];
        [self.dataSourceArray addObject:qyParm_decoration];
    }

    
    YZEVoiceRoomFunctionMoreModel *qyParm_decoration = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"room_more_function_decoration" title:@"我的装扮" qyParm_selectHandler:^{
        
        
        [QYCLA_MGJRouter openURL:qyParm_MCORoomChangeDecorationRouter];
        
    }];
    [self.dataSourceArray addObject:qyParm_decoration];
    
    
    YZEVoiceRoomFunctionMoreModel *task = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"room_more_function_task" title:@"任务中心" qyParm_selectHandler:^{
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"category"] = kHMD("score");

        [QYCLA_MGJRouter openURL:qyParm_MCORedPacketRewardCheckDetailRouter withUserInfo:parameters completion:^(id result) {
        }];
    }];
    [self.dataSourceArray addObject:task];
    
    if (self.qyParm_base_model.is_onSeat || isHost) {
        YZEVoiceRoomFunctionMoreModel *task232 = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"room_more_function_voice" title:@"音量调节" qyParm_selectHandler:^{
            WQWRoomVoiceTuningView *view = [WQWRoomVoiceTuningView new];
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].view addSubview:view];
        }];
        [self.dataSourceArray addObject:task232];
    }
    

    if (isOwner || isHost){
        YZEVoiceRoomFunctionMoreModel *clear = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"icon_room_button_clear" title:@"清空公屏" qyParm_selectHandler:^{
            [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:[NSMutableDictionary dictionaryWithDictionary:@{@"data":@{@"room_id":qyParm_baseModel.room_id},@"type":@"room_clear_public"}] groupId:qyParm_baseModel.room_id];
        }];
        [self.dataSourceArray addObject:clear];
    }
    

    if (self.qyParm_base_model.is_onSeat || isHost) {
        if (isHost) {
            YZEVoiceRoomFunctionMoreModel *model1 = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"room_more_yx" title:@"音效" qyParm_selectHandler:^{
            }];
            [self.dataSourceArray2 addObject:model1];
        }
    }
    
    NSInteger line = self.dataSourceArray.count/5;
    if(self.dataSourceArray.count%5){
        line += 1;
    }
    CGFloat collectionView2Height = kScaleWidth(90) * line;
    self.collectionView2.whc_Height(collectionView2Height);
    
    self.contentView.height = self.contentView.height - kScaleWidth(80 + 90) + collectionView2Height;//减去原有高度,加上新高度
    
    if ([qyParm_baseModel.can_pk_flg isEqualToString:@"Y"]) {

        if (isHost || isOwner) {
            if ([self.qyParm_base_model.in_room_pk_flg isEqualToString:@"Y"]) {

                YZEVoiceRoomFunctionMoreModel *qyParm_pkModel = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:@"pk_end" title:@"结束PK" qyParm_selectHandler:^{
                    [QYCLA_MGJRouter openURL:kHMD("xz_/endPK")];
                }];
                [self.dataSourceArray2 addObject:qyParm_pkModel];
            } else {
                YZEVoiceRoomFunctionMoreModel *qyParm_pkModel = [YZEVoiceRoomFunctionMoreModel qyFunc_modelWithImageNamed:kHMD("icon_PK") title:@"连线PK" qyParm_selectHandler:^{

                    [QYCLA_MGJRouter openURL:kHMD("xz_/openPKAction")];
                }];
                [self.dataSourceArray2 addObject:qyParm_pkModel];
            }
        }
    }

}


- (void)notictFans {
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"通知粉丝" content:@"每2个小时可以通知1次粉丝来收听直播，确认通知？" leftTitle:@"取消"  rightRititle:@"立即通知" rightAction:^{
        [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("room/live/notifyFans") pamameters:@{@"room_id":self.room_id} qySucHandler:^(id  _Nonnull responseObject) {

            NSDictionary *data = [responseObject valueForKey:@"d"];

            NSString *qyParm_str = [data objectForKey:kHMD("seconds")];
            if ([qyParm_str integerValue]>0) {
                [QYCLA_YZEGlobalTool qyFunc_showTitle:@"通知粉丝" content:[NSString stringWithFormat:@"暂时不可通知哦\n%@分钟后可再次通知粉丝",@([qyParm_str integerValue]/60).stringValue] leftTitle:@"关闭" rightRititle:@"我知道了" rightAction:^{
                }];

            }else{
                [Toast showTipsViewWithString:@"通知成功"];
            }
        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
    }];

}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    if (collectionView == self.collectionView2) {
        return self.dataSourceArray.count;
    }
    if (collectionView == self.collectionView3) {
        return self.dataSourceArray2.count;
    }
    return self.dataSourceArray3.count;
}


- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEVoiceRoomFunctionMoreCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    YZEVoiceRoomFunctionMoreModel *model = self.dataSourceArray[indexPath.item];
    if (collectionView == self.collectionView3) {
        model = self.dataSourceArray2[indexPath.item];
    }else if(collectionView == self.collectionView){
        
//        KSudGameModel *model222 = self.dataSourceArray3[indexPath.item];
//        cell.gameID = self.qyParm_base_model.room_play_game.game_id;
//        [cell qyFunc_setCellDataWithModel2:model222];
        return cell;
    }
    
    [cell qyFunc_setCellDataWithModel:model];
    return cell;
}


- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    if(collectionView == self.collectionView){
//        KSudGameModel *model222 = self.dataSourceArray3[indexPath.item];
//        if (model222.game_id.isNotBlank) {
//            [self startGame:model222.game_id];
//        }else{
//            [self closeGame];
//        }
        [self qyFunc_hideView];
        return;;
    }
    
    
    YZEVoiceRoomFunctionMoreModel *model = self.dataSourceArray[indexPath.item];
    
    if (collectionView == self.collectionView3) {
        model = self.dataSourceArray2[indexPath.item];
    }
    
    model.isSelect = !model.isSelect;
    
    if (![model.title isEqualToString:@"麦上表情"] &&![model.title isEqualToString:@"音效"] ) {
        [self qyFunc_hideView];
    }
    
    if (model.qyParm_selectHandler) {
        model.qyParm_selectHandler();
    }
    
    if ([model.title isEqualToString:@"音效"]) {
        if (model.isSelect) {
            [self showSoundView];
        }else{
            [self hideSoundView];
        }
    }
}


- (void)startGame:(NSString *)mgID {
//    [KSudGameTool changeRoomGameWithParameters:@{@"room_id":self.qyParm_base_model.room_id,@"switch":@"on",@"game_id":mgID} qySucHandler:^(id  _Nonnull responseObject) {
//    }];
}

- (void)closeGame {
//    [KSudGameTool changeRoomGameWithParameters:@{@"room_id":self.qyParm_base_model.room_id,@"switch":@"off"} qySucHandler:^(id  _Nonnull responseObject) {
//    }];
}


- (void)qyFunc_showView {
    
    self.backgroundColor = [UIColor clearColor];
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = kRGBColor(0x000000, 0.05);
        self.contentView.bottom = self.height;
    }];
    
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = [UIColor clearColor];
        self.contentView.top = self.height;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (void)showSoundView {
    [UIView animateWithDuration:0.3 animations:^{
        self.contentView.height = self.contentView.height + kScaleWidth(44);
        self.contentView.bottom = self.height;
        [self.contentView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(12)];
    }];
    
}
- (void)hideSoundView {
    [UIView animateWithDuration:0.3 animations:^{
        self.contentView.height = self.contentView.height - kScaleWidth(44);
        self.contentView.bottom = self.height;
        [self.contentView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(12)];
    }completion:^(BOOL finished) {
    }];
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
        _dataSourceArray2 = [NSMutableArray array];
        _dataSourceArray3 = [NSMutableArray array];
    }
    return _dataSourceArray;
}




- (QYCLA_XZSoundListView *)qyParm_soundListView {
    if (!_qyParm_soundListView) {
        _qyParm_soundListView = [[QYCLA_XZSoundListView alloc] init];
        [self.contentView addSubview:_qyParm_soundListView];
        _qyParm_soundListView.whc_BottomSpace(kScaleWidth(235 + 110) + kSafeAreaBottomHeight + 1).whc_LeftSpace(0).whc_Height(kScaleWidth(44)).whc_RightSpace(0);
        
    }
    return _qyParm_soundListView;
    
}

- (void)getSoundArr {
        
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/getSoundEffect") pamameters:@{@"room_id":self.qyParm_base_model.room_id} qySucHandler:^(id  _Nonnull responseObject) {



        NSArray *list = responseObject[@"d"][@"list"];



        weakSelf.qyParm_soundListView.titles = [NSArray yy_modelArrayWithClass:[XZSoundModel class] json:list.yy_modelToJSONString];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


@end
