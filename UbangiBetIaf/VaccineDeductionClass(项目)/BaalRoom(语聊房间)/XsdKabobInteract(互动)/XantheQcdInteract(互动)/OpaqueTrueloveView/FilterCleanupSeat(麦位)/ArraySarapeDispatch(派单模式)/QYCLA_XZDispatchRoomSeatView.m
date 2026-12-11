

#import "QYCLA_XZDispatchRoomSeatView.h"

#import "QYCLA_GifFaceTool.h"
#import "QYCLA_XZDispatchNormalSeatView.h"

#import "WHC_AutoLayout.h"

@interface QYCLA_XZDispatchRoomSeatView ()<YZESingleSeatBaseViewDelegate,UICollectionViewDataSource>

@property(nonatomic, weak) UIView *contentView1;
@property (nonatomic, weak) UICollectionView *collectionView;

@property(nonatomic, weak) UIView *contentView2;
@property(nonatomic, strong) NSArray *dataArray;

@end

@implementation QYCLA_XZDispatchRoomSeatView


- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    [self setupSeatView];

    UIView *bgView = [UIView new];
    UIImageView *img1 = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.radius = QQRadiusMakeSame(kScaleWidth(12));
        corner.fillColor = kRGBColor(0xffffff, 0.12);
    } size:CGSizeMake(kScaleWidth(343), kScaleWidth(137))]];
    [bgView addSubview:img1];
    img1.whc_Center(0, 0);
    
    [self addSubview:bgView];
    bgView.whc_Size(kScaleWidth(343), kScaleWidth(137)).whc_CenterX(0).whc_TopSpace(kScaleWidth(6));
    
    UIView *cont1 = [UIView new];
    [bgView addSubview:cont1];
    self.contentView1 = cont1;
    UIView *cont2 = [UIView new];
    [bgView addSubview:cont2];
    self.contentView2 = cont2;
    
    [cont1 whc_AutoSize:0 top:0 right:0 bottom:0];
    [cont2 whc_AutoSize:0 top:0 right:0 bottom:0];
    cont1.hidden = true;
    cont2.hidden = true;
    
    [self setupView1];
    [self setupView2];

    cont2.hidden = false;

}

- (void)setupView1 {
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kScaleWidth(50), kScaleWidth(70));
    layout.minimumInteritemSpacing = kScaleWidth(16);
    layout.minimumLineSpacing = kScaleWidth(16);
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    [collectionView registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:kHMD("cell")];

    collectionView.showsHorizontalScrollIndicator = false;
    collectionView.backgroundColor = [UIColor clearColor];
    [self.contentView1 addSubview:collectionView];
    self.collectionView = collectionView;
    collectionView.contentInset = UIEdgeInsetsMake(kScaleWidth(6), kScaleWidth(16), 0, kScaleWidth(16));
    
    UIButton *cenBt = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(12) title:@"  老板需求"];
    [cenBt setImage:[kIMAGEMake(kHMD("allnotc_coin+")) kkkimageWithTintColor:kWhiteColor] forState:UIControlStateNormal];

    [cenBt setImage:[UIImage new] forState:UIControlStateSelected];
    [cenBt setTitle:@"我要点单" forState:UIControlStateSelected];
    
    [cenBt setBackgroundImage:kIMAGEMake(kHMD("order_room_cbt")) forState:UIControlStateNormal];

    [self.contentView1 addSubview:cenBt];
    cenBt.tag = 888;
    [cenBt addTarget:self action:@selector(touchView1Btn:) forControlEvents:UIControlEventTouchUpInside];
    
    collectionView.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(100));
    cenBt.whc_CenterX(0).whc_Size(kScaleWidth(110), kScaleWidth(31)).whc_TopSpaceToView(0, collectionView);
    
}


- (void)setupView2 {
    NSShadow *shadow = [[NSShadow alloc] init];
    shadow.shadowBlurRadius = 4;
    shadow.shadowColor = [UIColor colorWithRed:85/255.0 green:149/255.0 blue:255/255.0 alpha:0.67];
    shadow.shadowOffset =CGSizeMake(0,0);


    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:@"老板需求"attributes: @{NSFontAttributeName: kGlobelSemiboldFont(14),NSForegroundColorAttributeName: kWhiteColor, NSShadowAttributeName: shadow}];

    UILabel *lab1 = [UILabel new];
    lab1.attributedText = string;
    [self.contentView2 addSubview:lab1];

    UIButton *btn = [UIButton new];
    [btn setImage:kIMAGEMake(kHMD("user_edit_w")) forState:UIControlStateNormal];

    [self.contentView2 addSubview:btn];

    UIButton *btn1 = [UIButton newBtnByPram:kRGBColor(0xffffff, 0.5) font:kGlobelRegularFont(10) title:@" 取消派单"];
    [btn1 setImage:kIMAGEMake(kHMD("order_rm_canc")) forState:UIControlStateNormal];

    [self.contentView2 addSubview:btn1];

    UIButton *btn2 = [UIButton newBtnByPram:kRGBColor(0xffffff, 0.5) font:kGlobelRegularFont(10) title:@" 派单完成"];
    [btn2 setImage:kIMAGEMake(kHMD("order_rm_end")) forState:UIControlStateNormal];

    [self.contentView2 addSubview:btn2];
    
    UITextView *textView = [UITextView new];
    textView.editable = false;
    textView.selectable = false;
    textView.backgroundColor = [UIColor clearColor];
    [self.contentView2 addSubview:textView];
    
    UIButton *btn3 = [UIButton new];
    [btn3 setImage:kIMAGEMake(kHMD("icon_share")) forState:UIControlStateNormal];

    [self.contentView2 addSubview:btn3];

    lab1.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(8));
    
    btn.whc_SizeWH(kScaleWidth(10)).whc_LeftSpaceToView(6, lab1).whc_CenterYToView(0, lab1);
    btn3.whc_RightSpace(kMargin16).whc_CenterYToView(0, lab1);
    btn2.whc_RightSpaceToView(10, btn3).whc_CenterYToView(0, lab1);
    btn1.whc_CenterYToView(0, lab1).whc_RightSpaceToView(12, btn2);
    textView.whc_LeftSpace(kScaleWidth(12)).whc_RightSpace(kMargin16).whc_TopSpace(kScaleWidth(30)).whc_BottomSpace(5);
    
    
    lab1.tag = 666;
    btn.tag = 667;
    btn1.tag = 668;
    btn2.tag = 669;
    btn3.tag = 671;
    textView.tag = 670;
    [btn addTarget:self action:@selector(pushEdit) forControlEvents:UIControlEventTouchUpInside];
    [btn1 addTarget:self action:@selector(changgeState:) forControlEvents:UIControlEventTouchUpInside];
    [btn2 addTarget:self action:@selector(changgeState:) forControlEvents:UIControlEventTouchUpInside];
    [btn3 addTarget:self action:@selector(touchShare) forControlEvents:UIControlEventTouchUpInside];

    
    return;;
    UIButton *but3232 = [UIButton new];
    [self.contentView2 addSubview:but3232];
    but3232.whc_Center(0, 0).whc_Size(50, 50);
    but3232.backgroundColor = kRedColor;
}



- (void)touchShare {
    UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
    
    UITextView *textV = [self.contentView2 viewWithTag:670];
    pasteboard.string = textV.attributedText.string;
    [Toast showTipsViewWithString:@"派单需求已复制"];
    return;;
    [self.contentView2 viewWithTag:667].hidden = [self.contentView2 viewWithTag:668].hidden = [self.contentView2 viewWithTag:669].hidden= [self.contentView2 viewWithTag:671].hidden = true;

    UIImageView *img = [[UIImageView alloc]initWithImage:[self.contentView2 snapshotImageAfterScreenUpdates:true]];
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].view addSubview:img];
    img.whc_Center(0, 0);
    
    self.contentView2.backgroundColor = [UIColor clearColor];
    [self.contentView2 viewWithTag:667].hidden = [self.contentView2 viewWithTag:668].hidden = [self.contentView2 viewWithTag:669].hidden = [self.contentView2 viewWithTag:671].hidden= false;
}


- (void)pushEdit {
    [QYCLA_MGJRouter openURL:kHMD("qyParm_WQWbossDeamand")];

}

- (void)changgeState:(UIButton *)sender {
    MJWeakSelf
    [QYCLA_YZEGlobalTool qyFunc_showTitle:sender.tag == 668?@"确认取消派单？":@"派单确认完成？" content:@"" leftTitle:@"返回" rightRititle:@"确认" rightAction:^{
        [weakSelf cancelReq:sender.tag == 668];
    }];
}
- (void)cancelReq:(BOOL)isCancel {
    NSDictionary *dic = @{@"id":self.qyParm_baseModel.order_demand.orderId,@"room_id":self.qyParm_baseModel.room_id,kHMD("state"):isCancel?kHMD("cancel"):kHMD("over")};

    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/changeorderDemandState") pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        [Toast showTipsViewWithString:isCancel?@"已取消":@"已结束"];
     } qyFiaHandler:^(NSError * _Nonnull error) {
     }];
}

- (NSMutableAttributedString *)backAttr:(NSString *)str1 :(NSString *)str2 {
    NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:str1 color:kRGBColor(0xffffff, 0.6) font:kGlobelRegularFont(12)];
    [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:str2 color:kColor(0xffffff) font:kGlobelRegularFont(12)]];
    return att1;
}

- (void)setupSeatView {
    for (NSInteger i = 0; i < qyParm_MAX_SEAT_COUNT; i++) {
        QYCLA_XZDispatchNormalSeatView *qyParm_seatView;
        qyParm_seatView = [[QYCLA_XZDispatchNormalSeatView alloc] init];
        qyParm_seatView.tag = i + 1;
        qyParm_seatView.delegate = self;
        [self addSubview:qyParm_seatView];
        [self.qyParm_seatArray addObject:qyParm_seatView];
    }
    
    CGFloat w = kScaleWidth(44);
    CGFloat x = kScaleWidth(12);
    for (NSInteger i = 0; i < self.qyParm_seatArray.count; i++) {
        QYCLA_XZDispatchNormalSeatView *qyParm_seatView = self.qyParm_seatArray[i];
        qyParm_seatView.whc_LeftSpace(x).whc_TopSpace(kScaleWidth(12 + 137)).whc_Size(w, kScaleWidth(65));
        x += w;
    }

}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("cell") forIndexPath:indexPath];

    if (![cell.contentView viewWithTag:111]) {
        UIImageView *img1 = [UIImageView new];
        img1.tag = 111;
        [cell.contentView addSubview:img1];
        UILabel *lab1 = [UILabel newLabByColor:kRGBColor(0xffffff, 0.45) font:kGlobelRegularFont(10)];
        lab1.tag = 222;
        lab1.textAlignment = NSTextAlignmentCenter;
        [cell.contentView addSubview:lab1];
        img1.whc_SizeWH(kScaleWidth(48)).whc_CenterX(0).whc_TopSpace(0);
        lab1.whc_TopSpaceToView(0, img1).whc_BottomSpace(0).whc_LeftSpace(3).whc_RightSpace(3);
    }
    UIImageView *img1 = [cell.contentView viewWithTag:111];
    UILabel *lab1 = [cell.contentView viewWithTag:222];
    NSDictionary *dic = self.dataArray[indexPath.row];
    lab1.text = dic[kHMD("skill_name")];

    [img1 qyFunc_setImageWithUrl:dic[kHMD("skill_icon")]];

    return cell;
}


- (void)orderSetData {
    self.contentView1.hidden = false;
    self.contentView2.hidden = true;

    UIButton *bt1 = [self.contentView1 viewWithTag:888];
    bt1.selected = true;

    if (self.qyParm_baseModel.is_onHost) {
        bt1.selected = false;
    }
    if (self.qyParm_baseModel.order_demand.orderId.isNotBlank &&![self.qyParm_baseModel.order_demand.orderId isEqualToString:@"-1"]) {

        self.contentView1.hidden = true;
        self.contentView2.hidden = false;
        
        if (self.qyParm_baseModel.is_onHost) {
            [self.contentView2 viewWithTag:666].whc_LeftSpace(kScaleWidth(16));
        }else{
            [self.contentView2 viewWithTag:666].whc_LeftSpace(kScaleWidth(144));
        }
        [self.contentView2 viewWithTag:667].hidden = [self.contentView2 viewWithTag:668].hidden = [self.contentView2 viewWithTag:669].hidden = [self.contentView2 viewWithTag:671].hidden = !self.qyParm_baseModel.is_onHost;
        
        YZERoomOrderDemandModel *model = self.qyParm_baseModel.order_demand;
        
        NSMutableAttributedString *att1 = [self backAttr:@"项目：" :model.skill_name];
//        [att1 appendAttributedString:[self backAttr:@"\n方式：" :model.accompany_type]];
//        [att1 appendAttributedString:[self backAttr:@"\n时长：" :model.skill_unit]];
        [att1 appendAttributedString:[self backAttr:@"\n性别：" :[model.gender qyFunc_returnSexWithUserGender]]];
        [att1 appendAttributedString:[self backAttr:@"\n单价：" :[NSString stringWithFormat:@"%@-%@",model.min_price,model.max_price]]];
        [att1 appendAttributedString:[self backAttr:@"\n备注：" :model.remark.isNotBlank?model.remark:@"无"]];

        [att1 setYy_lineSpacing:7];
        
        UITextView *textV = [self.contentView2 viewWithTag:670];
        textV.attributedText = att1;
    }
    
    self.dataArray = self.qyParm_baseModel.skill_array;
    [self.collectionView reloadData];
}


- (void)touchView1Btn:(UIButton *)sender {
    if (!sender.selected) {
//        if (![self.qyParm_baseModel.room_seat.lastObject.user_id isEqualToString:@"0"] && self.qyParm_baseModel.room_seat.lastObject.user_id.isNotBlank) {

            [QYCLA_MGJRouter openURL:kHMD("qyParm_WQWbossDeamand")];

//        }else{
//            [Toast showTipsViewWithString:@"还没有老板上麦哦~"];
//        }
    }else{
        [QYCLA_MGJRouter openURL:kHMD("qyParm_WQWbossDiandan")];

    }
}




- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    
    [super qyFunc_setViewDataWithModel:qyParm_baseModel];
    [self orderSetData];
    
    NSArray *seat = qyParm_baseModel.room_seat;

    for (NSInteger i = 0; i < self.qyParm_seatArray.count; i++) {
        
        
            YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = seat[i+1];
            qyParm_seatModel.room_step = qyParm_baseModel.room_step;
            qyParm_seatModel.is_onHost = qyParm_baseModel.is_onHost;
            qyParm_seatModel.is_onSeat = qyParm_baseModel.is_onSeat;
        
            QYCLA_XZDispatchNormalSeatView *qyParm_seatView = self.qyParm_seatArray[i];
            
            qyParm_seatView.qyParm_room_heart_stat_open_flg = qyParm_baseModel.room_heart_stat_open_flg;
            
            [qyParm_seatView qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
        
    }
}



- (void)qyFunc_didTouchSeatWithSingleSeatView:(QYCLA_SingleSeatBaseView *)singleSeatView {
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = self.qyParm_baseModel.room_seat.firstObject;
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = singleSeatView.qyParm_seatModel;
    
    if (![qyParm_seatModel.user_id isEqualToString:@"0"]) {

        if ([qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToLeaveSeatWithSeatView:)]) {
                [self.delegate qyFunc_didTouchToLeaveSeatWithSeatView:self];
            }
        } else {
            
            [self touchCardDelegate:qyParm_seatModel.user_id];
        }
        
        return;
    }
    
    if ([qyParm_hostModel.user_id isEqualToString:@"0"]) {
        if ([self.qyParm_baseModel.room_live_model isEqualToString:kHMD("auth")] ) {
            if (self.qyParm_baseModel.is_onSeat == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                }
            } else {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        
//                        if((self.qyParm_baseModel.roleType == YZEUserRoleAdmin || self.qyParm_baseModel.roleType == YZEUserRoleOwner) || [[QYCLA_UserDefaults qyFunc_getUserModel].technician_flg isEqualToString:@"Y"]){
                            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                                [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                            }
//                        }else{
//                            [Toast showTipsViewWithString:@"主持不在哦~"];
//                        }
                    }
                }
            }
            
        } else {
            if (self.qyParm_baseModel.is_onSeat == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        if (self.delegate && [self.delegate respondsToSelector:@selector(qyParm_seatView:didTouchToChangeSeatWithSeat_number:)]) {
                            [self.delegate qyParm_seatView:self didTouchToChangeSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                        }
                    }
                }
            } else {
                
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                    
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                            [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                        }
                    }
                }
            }
        }
    } else {
        
        if ([self.qyParm_baseModel.room_live_model isEqualToString:kHMD("auth")]) {
            if (self.qyParm_baseModel.is_onSeat == NO && self.qyParm_baseModel.is_onHost == NO) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                        [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:@""];
                    }
                }
            } else if (self.qyParm_baseModel.is_onHost == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToInviteSeatWithSeatView:seat_number:)]) {
                        [self.delegate qyFunc_didTouchToInviteSeatWithSeatView:self seat_number:@(singleSeatView.tag).stringValue];
                    }
                }
            }
        } else {////自由麦
            if (self.qyParm_baseModel.is_onSeat == NO && self.qyParm_baseModel.is_onHost == NO) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                            [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                        }
                    }
                }
            } else if (self.qyParm_baseModel.is_onHost == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToInviteSeatWithSeatView:seat_number:)]) {
                        [self.delegate qyFunc_didTouchToInviteSeatWithSeatView:self seat_number:@(singleSeatView.tag).stringValue];
                    }
                }
            } else if (self.qyParm_baseModel.is_onSeat == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        if (self.delegate && [self.delegate respondsToSelector:@selector(qyParm_seatView:didTouchToChangeSeatWithSeat_number:)]) {
                            [self.delegate qyParm_seatView:self didTouchToChangeSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                        }
                    }
                }
            }
        }
    }
    
}



- (void)layoutSubviews {
    [super layoutSubviews];
}



@end
