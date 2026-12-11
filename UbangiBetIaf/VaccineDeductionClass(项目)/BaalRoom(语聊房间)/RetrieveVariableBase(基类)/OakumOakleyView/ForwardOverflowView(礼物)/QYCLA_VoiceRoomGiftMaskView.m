


#import "QYCLA_VoiceRoomGiftMaskView.h"
#import "QYCLA_VoiceRoomGiftDrawView.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_VoiceRoomBaseController.h"
#import "QYCLA_VoiceRoomSelectUserView.h"
#import "LEEAlert.h"

@interface QYCLA_VoiceRoomGiftMaskView ()<YZEVoiceRoomSendGiftListViewDelegate>

@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;


@property (nonatomic, weak) QYCLA_CustomButton *qyParm_pushDrawButton;

@end


@implementation QYCLA_VoiceRoomGiftMaskView


- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    self.qyParm_select_user_id = @"";


    QYCLA_VoiceRoomSendGiftListView *qyParm_listView = [[QYCLA_VoiceRoomSendGiftListView alloc] init];
    qyParm_listView.backgroundColor = self.containerView.backgroundColor;
    qyParm_listView.delegate = self;
    qyParm_listView.qyParm_isMusicGame = self.qyParm_music_game_room_id;
    [self.containerView addSubview:qyParm_listView];
    
    self.qyParm_listView = qyParm_listView;
    
    QYCLA_CustomButton *but = [QYCLA_CustomButton buttonWithType:UIButtonTypeCustom];
    but.qyParm_customType = YZECustomTypeTitleBottomImageTopCenter;
    but.margin = kScaleWidth(25);
    [but setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_send_gift_draw_start")] forState:UIControlStateNormal];

    [but.titleLabel setFont:kGlobelMediumFont(14)];
    [but setTitle:@"点击屏幕，进入涂鸦模式" forState:UIControlStateNormal];
    [but addTarget:self action:@selector(pushDarwView) forControlEvents:UIControlEventTouchUpInside];
    but.hidden = true;
    [self addSubview:but];
    self.qyParm_pushDrawButton = but;
    but.adjustsImageWhenHighlighted = NO;
    [self sendSubviewToBack:but];
}


- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel user_id:(NSString *)user_id {
    self.qyParm_baseModel = qyParm_baseModel;
    self.user_id = user_id;
    if (user_id.isNotBlank) {
        self.qyParm_listView.hidden = YES;
        self.qyParm_recieveUserView.hidden = NO;
        self.qyParm_public_chat_room_id = qyParm_baseModel.room_id.isNotBlank ? qyParm_baseModel.room_id : @"" ;

    } else {
        self.qyParm_public_chat_room_id = qyParm_baseModel.room_id;
        self.qyParm_recieveUserView.hidden = YES;
        self.qyParm_listView.hidden = NO;
        self.qyParm_listView.qyParm_isMusicGame = self.qyParm_music_game_room_id;
        [self.qyParm_listView qyFunc_setViewDataWithModel:qyParm_baseModel];
    }
}

- (void)qyFunc_sendGift {
    if (self.user_id.isNotBlank) {
        [self qyFunc_sendGiftWithUserIds:self.user_id];
    } else {
        if (self.qyParm_select_user_id.isNotBlank) {
            NSString *selectUserIds;
            if ([self.qyParm_select_user_id isEqualToString:@"0"]) {

                NSMutableArray *temple = [NSMutableArray array];
                for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in self.qyParm_listView.dataSourceArray) {
                    if (![qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && ![qyParm_seatModel.user_id isEqualToString:@"0"]) {

                        [temple addObject:qyParm_seatModel.user_id];
                    }
                }
                selectUserIds = [temple componentsJoinedByString:@","];

            } else {
                selectUserIds = self.qyParm_select_user_id;
            }
            [self qyFunc_sendGiftWithUserIds:selectUserIds];
        } else {
            [Toast showTipsViewWithString:@"请选择您要赠送礼物的用户~"];
        }
    }
}

- (void)qyFunc_sendGiftWithUserIds:(NSString *)userIds {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    if (!self.qyParm_music_game_room_id.isNotBlank) {
        parameters[@"room_id"] = self.qyParm_baseModel.room_id;

    }
    parameters[kHMD("user_ids")] = userIds;
    [self qyFunc_sendGiftWithParameters:parameters];
}

//用户判断礼物宝箱额逻辑
-(void)qyFunc_detailViewDidSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    [super qyFunc_detailViewDidSelectItemAtIndexPath:indexPath];
    
//    if ([self.qyParm_selectNormalDetailModel.goods_category isEqualToString:@"treasure"]) {
//        
//        [self functionViewEnble:false];
//        
//        NSArray *qyParm_selectArray = [self.qyParm_select_user_id componentsSeparatedByString:@","];
//        if (qyParm_selectArray.count >1) {
//            [Toast showTipsViewWithString:@"宝箱礼物只能赠送给一个人"];
//            self.qyParm_select_user_id = @"";
//            [self.qyParm_listView qyFunc_updateSelectUserID:@""];
//            return;
//        }
//    }else{
//        [self functionViewEnble:true];
//    }
}


- (void)qyFunc_listViewDidSelectOneUserWithUser_id:(NSString *)user_id allUser_id:(NSString *)allUser_id isAllBtnClick:(BOOL)isAll{
        
    self.qyParm_select_user_id = allUser_id;
    NSInteger count = 0;
    NSMutableArray *qyParm_selectArray = [NSMutableArray array];
    if ([self.qyParm_select_user_id isEqualToString:@"0"]) {

        for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in self.qyParm_listView.dataSourceArray) {
            if (![qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && ![qyParm_seatModel.user_id isEqualToString:@"0"]) {

                [qyParm_selectArray addObject:qyParm_seatModel.user_id];
            }
        }
        count = qyParm_selectArray.count;
    }else{
        qyParm_selectArray = (NSMutableArray *)[self.qyParm_select_user_id componentsSeparatedByString:@","];

        count = qyParm_selectArray.count;
    }
    
//    if ([self.qyParm_selectNormalDetailModel.goods_category isEqualToString:@"treasure"]) {
//        
//        [self functionViewEnble:false];
//        
//        if (!isAll) {
//            if (user_id.isNotBlank) {
//                self.qyParm_select_user_id = user_id;
//            }else{
//                self.qyParm_select_user_id = qyParm_selectArray.lastObject;
//            }
//            [self.qyParm_listView qyFunc_updateSelectUserID:self.qyParm_select_user_id];
//            
//            self.qyParm_functionView.qyParm_countTextField.text = @"1";
//            self.qyParm_functionView.qyParm_countTextField.userInteractionEnabled = false;
//            self.qyParm_functionView.qyParm_chooseButton.userInteractionEnabled = false;
//        }else{
//            [Toast showTipsViewWithString:@"宝箱礼物只能赠送给一个人"];
//            if (user_id.isNotBlank) {
//                self.qyParm_select_user_id  = user_id;
//                [self.qyParm_listView qyFunc_updateSelectUserID:user_id];
//            }else{
//                self.qyParm_select_user_id  = @"";
//                [self.qyParm_listView qyFunc_updateSelectUserID:@""];
//            }
//            return;
//        }
//    }else{
//        [self functionViewEnble:true];
//    }
    
    [super qyFunc_updateNeedPrice:MAX(count, 1)];
}

-(void)functionViewEnble:(BOOL)enble{
    
    if (enble) {
        self.qyParm_functionView.qyParm_countTextField.userInteractionEnabled = true;
        self.qyParm_functionView.qyParm_chooseButton.userInteractionEnabled = true;
    }else{
        self.qyParm_functionView.qyParm_countTextField.text = @"1";
        self.qyParm_functionView.qyParm_countTextField.userInteractionEnabled = false;
        self.qyParm_functionView.qyParm_chooseButton.userInteractionEnabled = false;
        self.qyParm_select_gift_number  =  @"1";
    }
}

- (void)qyFunc_showDarwView:(BOOL)show{
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    if (![vc isKindOfClass:[QYCLA_VoiceRoomBaseController class]]) {
        return;
    }
    QYCLA_VoiceRoomBaseController *vc1 = (QYCLA_VoiceRoomBaseController *)vc;
    if (vc1.currentPage != 1) {
        return;
    }
    self.qyParm_pushDrawButton.hidden = !show;
    if (show) {
        [UIView animateWithDuration:0.3 animations:^{
            self.backgroundColor = kRGBColor(0x000000, 0.5);
        }];
    }else{
        [UIView animateWithDuration:0.3 animations:^{
            self.backgroundColor = kRGBColor(0x000000, 0.3);
        }];
    }
}

- (void)pushDarwView {
    self.qyParm_pushDrawButton.hidden = true;
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_roomGiftMaskShowDarwViewBySelectGiftId:)]) {
        [self.delegate qyFunc_roomGiftMaskShowDarwViewBySelectGiftId:self.qyParm_select_gift_id];
    }
    [super qyFunc_hideView];
}

- (void)clickBtw{
    if (self.qyParm_listView.hidden) {
        [self showBtw:self.user_id :self.user_avatar];
    }else{
        QYCLA_VoiceRoomSelectUserView *view = [QYCLA_VoiceRoomSelectUserView new];
        [view setSeatArr:self.qyParm_baseModel.room_seat];
        [QYCLA_YZEGlobalTool qyFunc_showSheetCustomView:view];
        MJWeakSelf
        [view setClickUser:^(NSInteger index) {
            [LEEAlert closeWithCompletionBlock:^{
                YZEVoiceRoomBaseRoomSeatModel *model = self.qyParm_baseModel.room_seat[index];
                [weakSelf showBtw:model.user_id :model.user_avatar];
            }];
        }];

    }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat listViewX = 0;
    CGFloat listViewY = 0;
    CGFloat listViewW = self.width - listViewX * 2;
    CGFloat listViewH = LIST_VIEW_HEIGHT;
    self.qyParm_listView.frame = CGRectMake(listViewX, listViewY, listViewW, listViewH);
    self.qyParm_pushDrawButton.frame = CGRectMake(0, kNavigationBarHeight, kWidth, kScaleWidth(355) + kSafeAreaBottomHeight);
}



@end


