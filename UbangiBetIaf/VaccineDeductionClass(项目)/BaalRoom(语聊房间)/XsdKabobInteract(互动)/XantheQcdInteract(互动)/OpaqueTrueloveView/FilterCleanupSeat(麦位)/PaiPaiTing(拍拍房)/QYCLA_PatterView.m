#define SEATVIEW_WIDTH kScaleWidth(86)
#define SEATVIEW_HEIGHT kScaleWidth(86)

#import "QYCLA_PatterView.h"
#import "QYCLA_PatterSingleSeatView.h"
#import "QYCLA_PatterRoomSeatModel.h"

@interface QYCLA_PatterView ()<YZESingleSeatBaseViewDelegate>
@property (nonatomic,strong) UIImageView *firstImg;
@property (nonatomic,strong) UILabel *firstLab;
@property (nonatomic,strong) UIImageView *centerImg;
@property (nonatomic,strong) UILabel *centerLab;
@property (nonatomic,strong) UIImageView *thirdImg;
@property (nonatomic,strong) UILabel *thirdLab;


@property (nonatomic,strong) UIImageView *leftHeadImg;
@property (nonatomic,strong) UIImageView *rightHeadImg;
@property (nonatomic,strong) UIImageView *centerBgImg;



@end

@implementation QYCLA_PatterView

-(void)dealloc{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

-(void)qyFunc_addObservse{
    [super qyFunc_addObservse];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(intimacyInfoNoti:) name:qyParm_MCORefreshIntimacyNotification object:nil];
}
-(void)intimacyInfoNoti:(NSNotification *)noti{
    NSLog(@"RoomPattedInfo == %@",noti.object);
    RoomPattedInfo *room_patted_info = [RoomPattedInfo yy_modelWithDictionary:noti.object];
    self.qyParm_baseModel.room_patted_info = room_patted_info;
    [self qyFunc_setViewDataWithModel:self.qyParm_baseModel];
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    [super qyFunc_setViewDataWithModel:qyParm_baseModel];
    
    NSArray *seat = qyParm_baseModel.room_seat;

    self.firstImg.hidden = true;
    self.centerImg.hidden = true;
    self.thirdImg.hidden = true;
    self.firstLab.hidden = true;
    self.centerLab.hidden = true;
    self.thirdLab.hidden = true;
    self.leftHeadImg.hidden = true;
    self.rightHeadImg.hidden = true;
    
    if (qyParm_baseModel.room_step == YZEVoiceRoomStepOne) {
        
        self.firstLab.text = @"";
        self.centerLab.text = @"";
        self.thirdLab.text = @"";
        self.qyParm_baseModel.room_patted_info.intimacy_info = [NSArray array];
        //等待缘分
    } else {
        //心动表白
         [self lineForModel:[seat ls_objectAtIndex:1] rightModel:[seat ls_objectAtIndex:2] intimacyInfo:self.qyParm_baseModel.room_patted_info.intimacy_info type:1];
         [self lineForModel:[seat ls_objectAtIndex:3] rightModel:[seat ls_objectAtIndex:4] intimacyInfo:self.qyParm_baseModel.room_patted_info.intimacy_info type:2];
         [self lineForModel:[seat ls_objectAtIndex:5] rightModel:[seat ls_objectAtIndex:6] intimacyInfo:self.qyParm_baseModel.room_patted_info.intimacy_info type:3];
    }
    
    for (NSInteger i = 0; i < self.qyParm_seatArray.count; i++) {
        YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = seat[i+1];
        qyParm_seatModel.room_step = qyParm_baseModel.room_step;
        qyParm_seatModel.is_onHost = qyParm_baseModel.is_onHost;
        qyParm_seatModel.is_onSeat = qyParm_baseModel.is_onSeat;
        qyParm_seatModel.isBossSeat = NO;
        
        QYCLA_PatterSingleSeatView *qyParm_seatView = self.qyParm_seatArray[i];
        qyParm_seatView.qyParm_baseModel = self.qyParm_baseModel;
        [qyParm_seatView qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
    }

    [self setNeedsLayout];
    [self layoutIfNeeded];
}

//判断是否连线
-(void)lineForModel:(YZEVoiceRoomBaseRoomSeatModel *)leftModel rightModel:(YZEVoiceRoomBaseRoomSeatModel *)rightModel intimacyInfo:(NSArray *)array type:(NSInteger )type{
    
    BOOL show = false;
        
    BOOL isLeftUserId = false;
    if (![leftModel.user_id isEqualToString:@"0"] && leftModel.user_id.isNotBlank) {
        isLeftUserId = true;
    }
    
    BOOL isRightUserId = false;
    if (![rightModel.user_id isEqualToString:@"0"] && rightModel.user_id.isNotBlank) {
        isRightUserId = true;
    }
    
    int score = 0;
    if (isLeftUserId && isRightUserId && array.count >0){
            
        for (IntimacyInfoModel * model in array) {
            NSArray * arr = [model.user_id componentsSeparatedByString:@":"];
            if ([arr containsObject:leftModel.user_id] && [arr containsObject:rightModel.user_id]){
                show = true;
                score = model.intimacy.intValue;
                break;
            }
        }
    }
    
    if (show){
        if (type == 1){
            self.firstImg.hidden = false;
            self.firstLab.hidden = false;
            self.firstLab.text = [self numForScore:score];
        }else if (type == 2){
            self.centerImg.hidden = false;
            self.centerLab.hidden = false;
            self.centerLab.text = [self numForScore:score];
            self.leftHeadImg.hidden = false;
            self.rightHeadImg.hidden = false;
        }else{
            self.thirdImg.hidden = false;
            self.thirdLab.hidden = false;
            self.thirdLab.text = [self numForScore:score];
        }
    }
    
}


//分数判断
-(NSString *)numForScore:(int)score{
    NSString *num = [NSString stringWithFormat:@"%d",score];
    if (score >= 1000 && score < 10000000){
        if (score % 1000 == 0){
            num = [NSString stringWithFormat:@"%.dk",score/1000];
        }else{
            double scoreNum = num.doubleValue;
            NSNumber *number = @(scoreNum/1000);
            NSNumberFormatter *formatter = [[NSNumberFormatter alloc] init];
            formatter.roundingMode = NSNumberFormatterRoundFloor;
            formatter.maximumFractionDigits = 1;
            
            NSString * tem = [NSString removeFloatAllZeroByString:[formatter stringFromNumber:number]];
            num = [NSString stringWithFormat:@"%@k",tem];
        }
    }else if (score >= 10000000){
        num = [NSString stringWithFormat:@"%.dk",score/1000];
    }
    return num;
}

- (void)qyFunc_didTouchSeatWithSingleSeatView:(QYCLA_SingleSeatBaseView *)singleSeatView{
    
   
    YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = self.qyParm_baseModel.room_seat.firstObject;
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = singleSeatView.qyParm_seatModel;
    
    if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {
        if ([qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToLeaveSeatWithSeatView:)]) {
                [self.delegate qyFunc_didTouchToLeaveSeatWithSeatView:self];
            }
        } else {
            [self touchCardDelegate:qyParm_seatModel.user_id];
        }
        return;
    }
    
    if ([qyParm_hostModel.user_id isEqualToString:@"0"] || !qyParm_hostModel.user_id.isNotBlank) { //主持不在
        if ([self.qyParm_baseModel.room_live_model isEqualToString:kHMD("auth")]) {
            if (self.qyParm_baseModel.is_onSeat == YES) {
             
            } else {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"] || !qyParm_seatModel.user_id.isNotBlank) {
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        [Toast showTipsViewWithString:@"主持不在哦~"];
                    }
                }
            }
        } else {
            //自由麦
            if (self.qyParm_baseModel.is_onSeat == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"] || !qyParm_seatModel.user_id.isNotBlank) {
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        //心动表白不能点击
                        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo || self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) return;
                        
                        if (self.delegate && [self.delegate respondsToSelector:@selector(qyParm_seatView:didTouchToChangeSeatWithSeat_number:)]) {
                            [self.delegate qyParm_seatView:self didTouchToChangeSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                        }
                    }
                }
            } else {
                
                if ([qyParm_seatModel.user_id isEqualToString:@"0"] || !qyParm_seatModel.user_id.isNotBlank) {
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        //心动表白不能点击
                        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo || self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) return;
                        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                            [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                        }
                    }
                }
            }
        }
    } else {
        //主持在线
        //用户
        if ([self.qyParm_baseModel.room_live_model isEqualToString:kHMD("auth")]) { //排麦
            if (self.qyParm_baseModel.is_onSeat == NO && self.qyParm_baseModel.is_onHost == NO) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"] || !qyParm_seatModel.user_id.isNotBlank) {
                    
                    //心动表白不能点击
                    if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo || self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) return;
                   
                    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                        [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                    }
                }
                
            } else if (self.qyParm_baseModel.is_onHost == YES) {
                //主持弹出锁麦 倒计时弹框
                if ([qyParm_seatModel.user_id isEqualToString:@"0"] || !qyParm_seatModel.user_id.isNotBlank) {
                    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToInviteSeatWithSeatView:seat_number:)]) {
                        [self.delegate qyFunc_didTouchToInviteSeatWithSeatView:self seat_number:@(singleSeatView.tag).stringValue];
                    }
                }
            }
        } else {
            ////自由麦
            if (self.qyParm_baseModel.is_onSeat == NO && self.qyParm_baseModel.is_onHost == NO) {
                
                if ([qyParm_seatModel.user_id isEqualToString:@"0"] || !qyParm_seatModel.user_id.isNotBlank) {
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        
                        //心动表白不能点击
                        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo || self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) return;
                        
                        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                            [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                        }
                    }
                }
                
            } else if (self.qyParm_baseModel.is_onHost == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"] || !qyParm_seatModel.user_id.isNotBlank) {
                    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToInviteSeatWithSeatView:seat_number:)]) {
                        [self.delegate qyFunc_didTouchToInviteSeatWithSeatView:self seat_number:@(singleSeatView.tag).stringValue];
                    }
                }
            } else if (self.qyParm_baseModel.is_onSeat == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"] || !qyParm_seatModel.user_id.isNotBlank) {
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        //心动表白不能点击
                        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo || self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) return;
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

-(UIImageView *)leftHeadImg{
    if (!_leftHeadImg){
        _leftHeadImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"patter_huangguan"]];
        _leftHeadImg.contentMode = UIViewContentModeScaleAspectFill;
        [self addSubview:_leftHeadImg];
    }
    return _leftHeadImg;
}
-(UIImageView *)rightHeadImg{
    if (!_rightHeadImg){
        _rightHeadImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"patter_huangguan"]];
        _rightHeadImg.contentMode = UIViewContentModeScaleAspectFill;
        [self addSubview:_rightHeadImg];
    }
    return _rightHeadImg;
}

-(UIImageView *)centerBgImg{
    if (!_centerBgImg){
        _centerBgImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"patter_bg"]];
        _centerBgImg.contentMode = UIViewContentModeScaleAspectFill;
        [self addSubview:_centerBgImg];
    }
    return _centerBgImg;
}


-(UIImageView *)firstImg{
    if (!_firstImg){
        _firstImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"patter_smart_bg"]];
        _firstImg.contentMode = UIViewContentModeScaleAspectFill;
        [self addSubview:_firstImg];
    }
    return _firstImg;
}
-(UIImageView *)centerImg{
    if (!_centerImg){
        _centerImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"patter_big_bg"]];
        _centerImg.contentMode = UIViewContentModeScaleAspectFill;
        [self addSubview:_centerImg];

    }
    return _centerImg;
}
-(UIImageView *)thirdImg{
    if (!_thirdImg){
        _thirdImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"patter_smart_bg"]];
        _thirdImg.contentMode = UIViewContentModeScaleAspectFill;
        [self addSubview:_thirdImg];

    }
    return _thirdImg;
}
-(UILabel *)firstLab{
    if (!_firstLab){
        _firstLab = [[UILabel alloc] init];
        _firstLab.textColor = [UIColor whiteColor];
        _firstLab.font = kGlobelMediumFont(10);
        _firstLab.textAlignment = NSTextAlignmentCenter;
        [self addSubview:_firstLab];

    }
    return _firstLab;
}

-(UILabel *)centerLab{
    if (!_centerLab){
        _centerLab = [[UILabel alloc] init];
        _centerLab.textColor = [UIColor whiteColor];
        _centerLab.font = kGlobelMediumFont(15);
        _centerLab.textAlignment = NSTextAlignmentCenter;
        [self addSubview:_centerLab];
    }
    return _centerLab;
}

-(UILabel *)thirdLab{
    if (!_thirdLab){
        _thirdLab = [[UILabel alloc] init];
        _thirdLab.textColor = [UIColor whiteColor];
        _thirdLab.font = kGlobelMediumFont(10);
        _thirdLab.textAlignment = NSTextAlignmentCenter;
        [self addSubview:_thirdLab];
    }
    return _thirdLab;
}

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    for (NSInteger i = 0; i < 6; i++) {
        QYCLA_PatterSingleSeatView *qyParm_seatView = [[QYCLA_PatterSingleSeatView alloc] init];
        qyParm_seatView.tag = i + 1;
        qyParm_seatView.delegate = self;
        [self addSubview:qyParm_seatView];
        [self.qyParm_seatArray addObject:qyParm_seatView];
    }
    QYCLA_PatterSingleSeatView *seatView00 = self.qyParm_seatArray[0];
    [seatView00 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self).offset(-kScaleWidth(6));
        make.centerX.equalTo(self).offset(-kScaleWidth(62));
        make.width.mas_equalTo(SEATVIEW_WIDTH);
        make.height.mas_equalTo(SEATVIEW_HEIGHT);
    }];
    
    QYCLA_PatterSingleSeatView *seatView01 = self.qyParm_seatArray[1];
    [seatView01 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self).offset(-kScaleWidth(6));
        make.centerX.equalTo(self).offset(kScaleWidth(62));
        make.width.mas_equalTo(SEATVIEW_WIDTH);
        make.height.mas_equalTo(SEATVIEW_HEIGHT);
    }];
    
    QYCLA_PatterSingleSeatView *seatView02 = self.qyParm_seatArray[2];
    [seatView02 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(seatView00.mas_bottom);
        make.centerX.equalTo(self).offset(-kScaleWidth(120));
        make.width.mas_equalTo(SEATVIEW_WIDTH);
        make.height.mas_equalTo(SEATVIEW_HEIGHT);
    }];
    
    QYCLA_PatterSingleSeatView *seatView03 = self.qyParm_seatArray[3];
    [seatView03 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(seatView00.mas_bottom);
        make.centerX.equalTo(self).offset(kScaleWidth(120));
        make.width.mas_equalTo(SEATVIEW_WIDTH);
        make.height.mas_equalTo(SEATVIEW_HEIGHT);
    }];
    
    QYCLA_PatterSingleSeatView *seatView04 = self.qyParm_seatArray[4];
    [seatView04 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(seatView02.mas_bottom).offset(kScaleWidth(-6));
        make.centerX.equalTo(self).offset(-kScaleWidth(62));
        make.width.mas_equalTo(SEATVIEW_WIDTH);
        make.height.mas_equalTo(SEATVIEW_HEIGHT);
    }];
    
    QYCLA_PatterSingleSeatView *seatView05 = self.qyParm_seatArray[5];
    [seatView05 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(seatView02.mas_bottom).offset(kScaleWidth(-6));
        make.centerX.equalTo(self).offset(kScaleWidth(62));
        make.width.mas_equalTo(SEATVIEW_WIDTH);
        make.height.mas_equalTo(SEATVIEW_HEIGHT);
    }];
    
    [self.firstImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.centerY.equalTo(seatView00.qyParm_seatImageView);
        make.width.mas_equalTo(kScaleWidth(83));
        make.height.mas_equalTo(kScaleWidth(44));
    }];
    
    [self.centerImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.centerY.equalTo(seatView03.qyParm_seatImageView).offset(kScaleWidth(4));
        make.width.mas_equalTo(kScaleWidth(200));
        make.height.mas_equalTo(kScaleWidth(69));
    }];
    
    [self.thirdImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.centerY.equalTo(seatView05.qyParm_seatImageView);
        make.width.mas_equalTo(kScaleWidth(83));
        make.height.mas_equalTo(kScaleWidth(44.5));
    }];
    
    [self.firstLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.centerY.equalTo(self.firstImg).offset(kScaleWidth(-1));
    }];
    
    [self.centerLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.centerY.equalTo(self.centerImg).offset(kScaleWidth(-3));
    }];
    
    [self.thirdLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.centerY.equalTo(self.thirdImg).offset(kScaleWidth(-1));
    }];
    
    [self.leftHeadImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(seatView02);
        make.bottom.equalTo(seatView02.qyParm_seatImageView.mas_top).offset(kScaleWidth(6));
        make.width.mas_equalTo(kScaleWidth(33));
        make.height.mas_equalTo(kScaleWidth(28));
    }];
    
    [self.rightHeadImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(seatView03);
        make.bottom.equalTo(seatView03.qyParm_seatImageView.mas_top).offset(kScaleWidth(6));
        make.width.mas_equalTo(kScaleWidth(33));
        make.height.mas_equalTo(kScaleWidth(28));
    }];
    
    [self.centerBgImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.mas_equalTo(seatView00.mas_top).offset(kScaleWidth(40));
        make.width.mas_equalTo(kScaleWidth(260));
        make.height.mas_equalTo(kScaleWidth(198));
    }];
    
    [self insertSubview:self.centerBgImg belowSubview:seatView00];
    
}

@end
