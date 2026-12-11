
#import "QYCLA_VoiceRoomSeatContainerView.h"
#import "QYCLA_VoiceRoomBaseModel.h"
#import "QYCLA_VoiceRoomNormalSeatView.h"
#import "QYCLA_VoiceRoomDatingSeatView.h"
#import "QYCLA_VoiceRoomBattleSeatView.h"
#import "QYCLA_VoiceRoomRadioSeatView.h"
#import "QYCLA_XZDispatchRoomSeatView.h"
#import "QYCLA_LiveRoomSeatView.h"
#import "QYCLA_SudGameRoomSeatView.h"
#import "QYCLA_LivePKRoomSeatView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_PatterView.h"
#import "SaleInfoView.h"

@interface QYCLA_VoiceRoomSeatContainerView ()<YZEVoiceRoomSeatBaseViewDelegate>


@property (nonatomic, weak) QYCLA_SudGameRoomSeatView *qyParm_gameSeatView;

@property (nonatomic, weak) QYCLA_XZDispatchRoomSeatView *qyParm_dispatchSeatView;
@property (nonatomic, weak) QYCLA_VoiceRoomNormalSeatView *qyParm_normalSeatView;
@property (nonatomic, weak) QYCLA_VoiceRoomDatingSeatView *qyParm_datingSeatView;
//团战的View
@property (nonatomic, weak) QYCLA_VoiceRoomBattleSeatView *qyParm_battleSeatView;
@property (nonatomic, weak) QYCLA_VoiceRoomRadioSeatView *qyParm_radioSeatView;

@property (nonatomic, weak) QYCLA_LiveRoomSeatView *qyParm_liveSeatView;
@property (nonatomic, weak) QYCLA_LivePKRoomSeatView *qyParm_livePKSeatView;
@property (nonatomic, weak) QYCLA_VoiceRoomNormalSeatView *qyParm_circleSeatView;

@property (nonatomic, strong) QYCLA_PatterView *patterView;

@property (nonatomic, strong) SaleInfoView *saleView;


@end

@implementation QYCLA_VoiceRoomSeatContainerView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
    [self.subviews enumerateObjectsUsingBlock:^(__kindof UIView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        obj.hidden = true;
    }];
    
    QYCLA_VoiceRoomSeatBaseView *view = [self backSeatView];
    view.hidden = false;
    [view qyFunc_setViewDataWithModel:self.qyParm_baseModel];
}

- (QYCLA_VoiceRoomSeatBaseView *)backSeatView {
    if (self.qyParm_baseModel.isInGame) {
        return self.qyParm_gameSeatView;;
    }

    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
        return self.qyParm_dispatchSeatView;
    }else if([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagRadio]) {
        return self.qyParm_radioSeatView;
    } else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagFriend]) {
        return self.qyParm_datingSeatView;
    } else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBattle]) {
        return self.qyParm_battleSeatView;
    } else if([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]){
//        if ([self.qyParm_baseModel.in_room_pk_flg isEqualToString:@"Y"]){
//            return self.qyParm_livePKSeatView;;
//        }
        return self.qyParm_liveSeatView;
    }else if([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagCircle]){
        return self.qyParm_circleSeatView;
    }else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted]){
        return self.patterView;
    }else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding]){
        return self.saleView;
    }else{
        return self.qyParm_normalSeatView;
    }
}


- (void)qyFunc_updateSeatUserInfoWithSeatModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel {
    QYCLA_VoiceRoomSeatBaseView *view = [self backSeatView];
    
    [view qyFunc_updateSeatUserInfoWithSeatModel:qyParm_seatModel];

}

- (void)qyFunc_showEmoticonWithSeatNumber:(NSString *)seatNumber emoticon_id:(NSString *)emoticon_id emoticon_name:(NSString *)emoticon_name emoticon_gift:(NSString *)emoticon_gift {
    
    QYCLA_VoiceRoomSeatBaseView *view = [self backSeatView];
    
    [view qyFunc_showEmoticonWithSeatNumber:seatNumber emoticon_id:emoticon_id emoticon_name:emoticon_name emoticon_gift:emoticon_gift];

}


- (CGRect)qyFunc_getSeatFrameWithSeatNumber:(NSString *)seatNumber{
    QYCLA_VoiceRoomSeatBaseView *view = [self backSeatView];
    return [view qyFunc_getSeatFrameWithSeatNumber:seatNumber];

}

- (UIView *)qyFunc_getSeatViewWithSeatNumber:(NSString *)seatNumber{
    
    QYCLA_VoiceRoomSeatBaseView *view = [self backSeatView];
    return [view qyFunc_getSeatViewWithSeatNumber:seatNumber];


}

- (UIView *)qyFunc_getSeatAvatarWithSeatNumber:(NSString *)seatNumber {
    QYCLA_VoiceRoomSeatBaseView *view = [self backSeatView];
    return [view qyFunc_getSeatAvatarWithSeatNumber:seatNumber];

    
}

- (void)qyFunc_muteStatus:(BOOL)isMuted {
    
    QYCLA_VoiceRoomSeatBaseView *view = [self backSeatView];
    return [view qyFunc_muteStatus:isMuted];

}


- (void)qyFunc_updateQueueCount:(NSString *)count {
    [self.qyParm_datingSeatView qyFunc_updateQueueCount:count];
    [self.qyParm_battleSeatView qyFunc_updateQueueCount:count];
}

- (void)qyFunc_updateChooseCoupleInfoWithSeat_number:(NSString *)seat_number like_seat_number:(NSString *)like_seat_number {
    
    [self.qyParm_datingSeatView qyFunc_updateChooseCoupleInfoWithSeat_number:seat_number like_seat_number:like_seat_number];
}


- (void)qyFunc_updateBattleValue:(YZEVoiceRoomBaseTeamBattleModel *)battleModel {
    
    [self.qyParm_battleSeatView qyFunc_updateBattleValue:battleModel];
    
}


- (void)qyFunc_didTouchToInviteSeatWithSeatView:(QYCLA_VoiceRoomSeatBaseView *)qyParm_seatView seat_number:(nonnull NSString *)seat_number {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToInviteSeatWithSeatView:seat_number:)]) {
        [self.delegate qyFunc_didTouchToInviteSeatWithSeatView:self seat_number:seat_number];
    }
}



- (void)qyFunc_didTouchToCheckQuqueWithSeatView:(QYCLA_VoiceRoomSeatBaseView *)qyParm_seatView {
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToCheckQuqueWithSeatView:)]) {
        [self.delegate qyFunc_didTouchToCheckQuqueWithSeatView:self];
    }
}
- (void)qyFunc_seatViewDidTouchToViewCardWithParameters:(nonnull NSMutableDictionary *)parameters {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToViewCardWithParameters:)]) {
        [self.delegate qyFunc_seatViewDidTouchToViewCardWithParameters:parameters];
    }
}

- (void)qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:(NSString *)seat_number {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
        [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:seat_number];
    }
}

- (void)qyParm_seatView:(QYCLA_VoiceRoomSeatBaseView *)qyParm_seatView didTouchToChangeSeatWithSeat_number:(NSString *)seat_number {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyParm_seatView:didTouchToChangeSeatWithSeat_number:)]) {
        [self.delegate qyParm_seatView:self didTouchToChangeSeatWithSeat_number:seat_number];
    }
}



- (void)qyFunc_didTouchToLeaveSeatWithSeatView:(QYCLA_VoiceRoomSeatBaseView *)qyParm_seatView {
    
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToLeaveSeatWithSeatView:)]) {
        [self.delegate qyFunc_didTouchToLeaveSeatWithSeatView:self];
    }

}

- (void)qyFunc_didTouchToChooseBattleTeamWithSeatView:(QYCLA_VoiceRoomSeatBaseView *)qyParm_seatView {
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToChooseBattleTeamWithSeatView:)]) {
        [self.delegate qyFunc_didTouchToChooseBattleTeamWithSeatView:self];
    }
}


- (void)qyFunc_didTouchToChooseGuardTypeWithSeatView:(QYCLA_VoiceRoomSeatBaseView *)qyParm_seatView {
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToChooseGuardTypeWithSeatView:)]) {
        [self.delegate qyFunc_didTouchToChooseGuardTypeWithSeatView:self];
    }
}


- (void)qyFunc_didTouchToNormalSwitchToHostSeatWithHostView {
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToNormalSwitchToHostSeatWithHostView)]) {
        [self.delegate qyFunc_didTouchToNormalSwitchToHostSeatWithHostView];
    }
}
- (void)qyFunc_didTouchToEnterHostSeatWithHostView {
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToEnterHostSeatWithHostView)]) {
        [self.delegate qyFunc_didTouchToEnterHostSeatWithHostView];
    }
}



- (void)layoutSubviews {
    [super layoutSubviews];
}

- (QYCLA_VoiceRoomNormalSeatView *)qyParm_normalSeatView{
    if (!_qyParm_normalSeatView) {
        QYCLA_VoiceRoomNormalSeatView *qyParm_normalSeatView = [[QYCLA_VoiceRoomNormalSeatView alloc] init];
        qyParm_normalSeatView.delegate = self;
        [self addSubview:qyParm_normalSeatView];
        [qyParm_normalSeatView whc_AutoSize:0 top:0 right:0 bottom:0];
        qyParm_normalSeatView.hidden = true;
        _qyParm_normalSeatView = qyParm_normalSeatView;
    }
    return _qyParm_normalSeatView;;
}
- (QYCLA_VoiceRoomDatingSeatView *)qyParm_datingSeatView{
    if (!_qyParm_datingSeatView) {
        QYCLA_VoiceRoomDatingSeatView *qyParm_normalSeatView = [[QYCLA_VoiceRoomDatingSeatView alloc] init];
        qyParm_normalSeatView.delegate = self;
        [self addSubview:qyParm_normalSeatView];
        [qyParm_normalSeatView whc_AutoSize:0 top:0 right:0 bottom:0];
        qyParm_normalSeatView.hidden = true;
        _qyParm_datingSeatView = qyParm_normalSeatView;
    }
    return _qyParm_datingSeatView;;
}
- (QYCLA_VoiceRoomBattleSeatView *)qyParm_battleSeatView{
    if (!_qyParm_battleSeatView) {
        QYCLA_VoiceRoomBattleSeatView *qyParm_normalSeatView = [[QYCLA_VoiceRoomBattleSeatView alloc] init];
        qyParm_normalSeatView.delegate = self;
        [self addSubview:qyParm_normalSeatView];
        [qyParm_normalSeatView whc_AutoSize:0 top:0 right:0 bottom:0];
        qyParm_normalSeatView.hidden = true;
        _qyParm_battleSeatView = qyParm_normalSeatView;
    }
    return _qyParm_battleSeatView;;
}

- (QYCLA_VoiceRoomRadioSeatView *)qyParm_radioSeatView{
    if (!_qyParm_radioSeatView) {
        QYCLA_VoiceRoomRadioSeatView *qyParm_normalSeatView = [[QYCLA_VoiceRoomRadioSeatView alloc] init];
        qyParm_normalSeatView.delegate = self;
        [self addSubview:qyParm_normalSeatView];
        [qyParm_normalSeatView whc_AutoSize:0 top:0 right:0 bottom:0];
        qyParm_normalSeatView.hidden = true;
        _qyParm_radioSeatView = qyParm_normalSeatView;
    }
    return _qyParm_radioSeatView;;
}

- (QYCLA_XZDispatchRoomSeatView *)qyParm_dispatchSeatView{
    if (!_qyParm_dispatchSeatView) {
        QYCLA_XZDispatchRoomSeatView *qyParm_normalSeatView = [[QYCLA_XZDispatchRoomSeatView alloc] init];
        qyParm_normalSeatView.delegate = self;
        [self addSubview:qyParm_normalSeatView];
        [qyParm_normalSeatView whc_AutoSize:0 top:0 right:0 bottom:0];
        qyParm_normalSeatView.hidden = true;
        _qyParm_dispatchSeatView = qyParm_normalSeatView;
    }
    return _qyParm_dispatchSeatView;;
}

- (QYCLA_LiveRoomSeatView *)qyParm_liveSeatView{
    if (!_qyParm_liveSeatView) {
        QYCLA_LiveRoomSeatView *qyParm_normalSeatView = [[QYCLA_LiveRoomSeatView alloc] init];
        qyParm_normalSeatView.delegate = self;
        [self addSubview:qyParm_normalSeatView];
        [qyParm_normalSeatView whc_AutoSize:0 top:0 right:0 bottom:0];
        qyParm_normalSeatView.hidden = true;
        _qyParm_liveSeatView = qyParm_normalSeatView;
    }
    return _qyParm_liveSeatView;;
}

- (QYCLA_VoiceRoomNormalSeatView *)qyParm_circleSeatView{
    if (!_qyParm_circleSeatView) {
        QYCLA_VoiceRoomNormalSeatView *qyParm_normalSeatView = [[QYCLA_VoiceRoomNormalSeatView alloc] initWithSeatCount:4];
        qyParm_normalSeatView.delegate = self;
        [self addSubview:qyParm_normalSeatView];
        [qyParm_normalSeatView whc_AutoSize:0 top:0 right:0 bottom:0];
        qyParm_normalSeatView.hidden = true;
        _qyParm_circleSeatView = qyParm_normalSeatView;
    }
    return _qyParm_circleSeatView;;
}


- (QYCLA_SudGameRoomSeatView *)qyParm_gameSeatView{
    if (!_qyParm_gameSeatView) {
        CGFloat count = 9;
         if([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]){
             count = 5;
         }
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
            count = 10;
        }

        QYCLA_SudGameRoomSeatView *qyParm_normalSeatView = [[QYCLA_SudGameRoomSeatView alloc] initWithSeatCount:count];
        qyParm_normalSeatView.delegate = self;
        [self addSubview:qyParm_normalSeatView];
        [qyParm_normalSeatView whc_AutoSize:0 top:0 right:0 bottom:0];
        qyParm_normalSeatView.hidden = true;
        _qyParm_gameSeatView = qyParm_normalSeatView;
    }
    return _qyParm_gameSeatView;;
}


- (QYCLA_LivePKRoomSeatView *)qyParm_livePKSeatView{
    if (!_qyParm_livePKSeatView) {
        QYCLA_LivePKRoomSeatView *qyParm_normalSeatView = [[QYCLA_LivePKRoomSeatView alloc] init];
        qyParm_normalSeatView.delegate = self;
        [self addSubview:qyParm_normalSeatView];
        [qyParm_normalSeatView whc_AutoSize:0 top:0 right:0 bottom:0];
        qyParm_normalSeatView.hidden = true;
        _qyParm_livePKSeatView = qyParm_normalSeatView;
    }
    return _qyParm_livePKSeatView;;
}

-(QYCLA_PatterView *)patterView{
    if (!_patterView){
        _patterView = [[QYCLA_PatterView alloc] init];
        _patterView.delegate = self;
        [self addSubview:_patterView];
        [_patterView whc_AutoSize:0 top:0 right:0 bottom:0];
        _patterView.hidden = true;
    }
    return _patterView;
}

-(SaleInfoView *)saleView{
    if (!_saleView){
        _saleView = [[SaleInfoView alloc] init];
        _saleView.delegate = self;
        [self addSubview:_saleView];
        [_saleView whc_AutoSize:0 top:0 right:0 bottom:0];
        _saleView.hidden = true;
    }
    return _saleView;
}


@end
