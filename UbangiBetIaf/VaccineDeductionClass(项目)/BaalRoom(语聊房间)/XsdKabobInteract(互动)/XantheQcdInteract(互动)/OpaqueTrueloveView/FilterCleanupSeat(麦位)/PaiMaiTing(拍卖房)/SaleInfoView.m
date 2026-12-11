#define SEATVIEW_WIDTH kScaleWidth(84)
#define SEATVIEW_HEIGHT kScaleWidth(84)

#import "SaleInfoView.h"
#import "SaleSingleSeatView.h"
#import "SaleTopView.h"
#import "QYCLA_PatterRoomSeatModel.h"

@interface SaleInfoView ()<YZESingleSeatBaseViewDelegate>
@property (nonatomic,strong) UILabel *relagationLab;
@property (nonatomic,strong) UILabel *dayLab;
@property (nonatomic,strong) YYLabel *priceLab;

@end

@implementation SaleInfoView

-(void)dealloc{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

-(void)qyFunc_addObservse{
    [super qyFunc_addObservse];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(intimacyInfoNoti:) name:qyParm_MCORefreshIntimacyNotification object:nil];
}
-(void)intimacyInfoNoti:(NSNotification *)noti{
    NSLog(@"room_intimacys == %@",noti.object);
    RoomPattedInfo *room_intimacys = [RoomPattedInfo yy_modelWithDictionary:noti.object];
    self.qyParm_baseModel.room_intimacys = room_intimacys;
    [self qyFunc_setViewDataWithModel:self.qyParm_baseModel];
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    [super qyFunc_setViewDataWithModel:qyParm_baseModel];
        

    if (qyParm_baseModel.room_step == YZEVoiceRoomStepThree){
    
        
        self.relagationLab.text = qyParm_baseModel.biding_set.intimacy_category_name;
        self.dayLab.text = [NSString stringWithFormat:@"%@天",qyParm_baseModel.biding_set.intimacy_days];
        
        NSMutableAttributedString *imgStr = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:@"coin_icon"] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kScaleWidth(18), kScaleWidth(18)) alignToFont:kGlobelMediumFont(13) alignment:YYTextVerticalAlignmentCenter];
        NSMutableAttributedString *text = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@" %@",qyParm_baseModel.biding_set.biding_price]];
        text.yy_font = kGlobelMediumFont(13);
        text.yy_color = kWhiteColor;
        [imgStr appendAttributedString:text];
        self.priceLab.attributedText = imgStr;
    }else{
        self.relagationLab.text = @"未设置";
        self.dayLab.text = @"未设置";
        NSMutableAttributedString *text = [[NSMutableAttributedString alloc] initWithString:@"未设置"];
        text.yy_font = kGlobelMediumFont(13);
        text.yy_color = kWhiteColor;
        self.priceLab.attributedText = text;
    }
   
    
   
    for (NSInteger i = 0; i < self.qyParm_seatArray.count; i++) {
        YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = qyParm_baseModel.room_seat[i+1];
        qyParm_seatModel.room_step = qyParm_baseModel.room_step;
        qyParm_seatModel.is_onHost = qyParm_baseModel.is_onHost;
        qyParm_seatModel.is_onSeat = qyParm_baseModel.is_onSeat;
        qyParm_seatModel.isBossSeat = NO;
        
        
        if (qyParm_baseModel.room_step == YZEVoiceRoomStepThree){
            for (IntimacyInfoModel * model  in qyParm_baseModel.room_intimacys.intimacy_info) {
                if ([model.user_id isEqualToString:qyParm_seatModel.user_id]){
                    qyParm_seatModel.intimacy = model.intimacy;
                    break;
                }
            }
        }else{
            qyParm_seatModel.intimacy = @"0";
        }
        
        SaleSingleSeatView *qyParm_seatView = self.qyParm_seatArray[i];
        qyParm_seatView.qyParm_baseModel = qyParm_baseModel;
        if (qyParm_seatView.tag == 7 && qyParm_baseModel.room_step == YZEVoiceRoomStepThree) {
            qyParm_seatModel.intimacy = qyParm_baseModel.biding_set.intimacy_total;
        }
        [qyParm_seatView qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
    }

    [self setNeedsLayout];
    [self layoutIfNeeded];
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
        if ([self.qyParm_baseModel.room_live_model isEqualToString:kHMD("auth")]) {//排麦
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
                     
                        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) return;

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
                     
                        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) return;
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
                    
                    if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) return;
                    
                    if (![qyParm_seatModel.room_seat_number isEqualToString:@"7"]) {
                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                        return;
                    }
                    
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
                     
                        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) return;
            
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
                      
                        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) return;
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

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    for (NSInteger i = 0; i < 6; i++) {
        SaleSingleSeatView *qyParm_seatView = [[SaleSingleSeatView alloc] init];
        qyParm_seatView.tag = i + 1;
        qyParm_seatView.delegate = self;
        [self addSubview:qyParm_seatView];
        [self.qyParm_seatArray addObject:qyParm_seatView];
    }
    
    CGFloat leftSpace = kScaleWidth(12);
    CGFloat space = (kWidth - SEATVIEW_WIDTH*4 - leftSpace *2)/3;
    
    SaleSingleSeatView *seatView00 = self.qyParm_seatArray[0];
    [seatView00 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(0);
        make.right.offset(-leftSpace);
        make.width.mas_equalTo(SEATVIEW_WIDTH);
        make.height.mas_equalTo(SEATVIEW_HEIGHT);
    }];
    
    SaleSingleSeatView *seatView01 = self.qyParm_seatArray[1];
    [seatView01 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(seatView00.mas_bottom);
        make.centerX.equalTo(seatView00);
        make.width.mas_equalTo(SEATVIEW_WIDTH);
        make.height.mas_equalTo(SEATVIEW_HEIGHT);
    }];
    SaleSingleSeatView *seatView05 = self.qyParm_seatArray[5];
    [seatView05 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(seatView01.mas_bottom);
        make.centerX.equalTo(seatView00);
        make.width.mas_equalTo(SEATVIEW_WIDTH);
        make.height.mas_equalTo(SEATVIEW_HEIGHT);
    }];
    
    //3 4 5 6 麦位
    SaleSingleSeatView *seatView02 = self.qyParm_seatArray[2];
    [seatView02 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(seatView05);
        make.left.offset(leftSpace);
        make.width.mas_equalTo(SEATVIEW_WIDTH);
        make.height.mas_equalTo(SEATVIEW_HEIGHT);
    }];
    
    SaleSingleSeatView *seatView03 = self.qyParm_seatArray[3];
    [seatView03 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(seatView02.mas_right).offset(space);
        make.centerY.equalTo(seatView02);
        make.width.mas_equalTo(SEATVIEW_WIDTH);
        make.height.mas_equalTo(SEATVIEW_HEIGHT);
    }];
    
    SaleSingleSeatView *seatView04 = self.qyParm_seatArray[4];
    [seatView04 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(seatView03.mas_right).offset(space);
        make.centerY.equalTo(seatView02);
        make.width.mas_equalTo(SEATVIEW_WIDTH);
        make.height.mas_equalTo(SEATVIEW_HEIGHT);
    }];
    
    
    UIView * centerView = [[UIView alloc] init];
    centerView.layer.cornerRadius = kScaleWidth(10);
    centerView.layer.masksToBounds = true;
    centerView.backgroundColor = kRGBColor(0x486A7B, 0.4);
    [self addSubview:centerView];
    [centerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(22));
        make.top.equalTo(seatView00);
        make.right.equalTo(seatView00.mas_left).offset(-kScaleWidth(12));
        make.bottom.equalTo(seatView02.mas_top).offset(-kScaleWidth(12));
    }];
    
    
    SaleSingleSeatView *seatView06 = [[SaleSingleSeatView alloc] init];
    seatView06.tag = 7;
    seatView06.delegate = self;
    [self.qyParm_seatArray addObject:seatView06];
    [centerView addSubview:seatView06];
    [seatView06 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(20));
        make.left.offset(kScaleWidth(4));
        make.width.mas_equalTo(SEATVIEW_WIDTH);
        make.height.mas_equalTo(SEATVIEW_HEIGHT);
    }];
    
    
    UILabel *guanxi = [[UILabel alloc] init];
    guanxi.font = kGlobelRegularFont(13);
    guanxi.textColor = kColor(0xFFD1BD);
    guanxi.text = @"关系：";
    guanxi.textAlignment = NSTextAlignmentRight;
    [centerView addSubview:guanxi];
    [guanxi mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.offset(kScaleWidth(6));
        make.top.equalTo(seatView06.mas_top).offset(kScaleWidth(6));
        make.height.offset(kScaleWidth(34));
        make.width.offset(kScaleWidth(64));
    }];
    
    UILabel *day = [[UILabel alloc] init];
    day.font = kGlobelRegularFont(13);
    day.textColor = kColor(0xFFD1BD);
    day.text = @"天数：";
    day.textAlignment = NSTextAlignmentRight;
    [centerView addSubview:day];
    [day mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(guanxi.mas_bottom);
        make.left.equalTo(guanxi);
        make.height.offset(kScaleWidth(34));
        make.width.offset(kScaleWidth(64));
    }];
    
    UILabel *price = [[UILabel alloc] init];
    price.font = kGlobelRegularFont(13);
    price.textColor = kColor(0xFFD1BD);
    price.text = @"起拍价格：";
    price.textAlignment = NSTextAlignmentRight;
    [centerView addSubview:price];
    [price mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(day.mas_bottom);
        make.left.equalTo(day);
        make.height.offset(kScaleWidth(34));
        make.width.offset(kScaleWidth(64));
    }];
    
    [centerView addSubview:self.relagationLab];
    [centerView addSubview:self.dayLab];
    [centerView addSubview:self.priceLab];
    [self.relagationLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(guanxi);
        make.left.equalTo(guanxi.mas_right);
        make.right.offset(-kScaleWidth(10));
    }];
    [self.dayLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(day);
        make.left.equalTo(day.mas_right);
        make.right.offset(-kScaleWidth(10));
    }];
    [self.priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(price);
        make.left.equalTo(price.mas_right);
        make.right.offset(-kScaleWidth(10));
    }];
}

-(UILabel *)relagationLab{
    if (!_relagationLab){
        _relagationLab= [[UILabel alloc] init];
        _relagationLab.font = kGlobelMediumFont(13);
        _relagationLab.textColor = kWhiteColor;
        _relagationLab.text = @"未设置";
    }
    return _relagationLab;
}
-(UILabel *)dayLab{
    if (!_dayLab){
        _dayLab= [[UILabel alloc] init];
        _dayLab.font = kGlobelMediumFont(13);
        _dayLab.textColor = kWhiteColor;
        _dayLab.text = @"未设置";
    }
    return _dayLab;
}
-(YYLabel *)priceLab{
    if (!_priceLab){
        _priceLab= [[YYLabel alloc] init];
        _priceLab.font = kGlobelMediumFont(13);
        _priceLab.textColor = kWhiteColor;
        _priceLab.text = @"未设置";
    }
    return _priceLab;
}

@end
