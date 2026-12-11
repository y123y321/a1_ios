
#import "QYCLA_VoiceRoomInputMaskView.h"
#import "QYCLA_VoiceRoomInputView.h"
#import "QYCLA_VoiceRoomFastReplyView.h"
#import "QYCLA_YZEUIKit.h"

#import "WHC_AutoLayout.h"

@interface QYCLA_VoiceRoomInputMaskView ()<YZEVoiceRoomFastReplyViewDelegate, UIGestureRecognizerDelegate>
@property (nonatomic, strong)  QYCLA_VoiceRoomFastReplyView *qyParm_replyView;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;


@property(nonatomic, strong) UIView *qyParm_topView;
@end

@implementation QYCLA_VoiceRoomInputMaskView





- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    
    
    if ([touch.view isDescendantOfView:self.qyParm_replyView] || [touch.view isDescendantOfView:self.qyParm_roomInputView]|| [touch.view isDescendantOfView:self.qyParm_topView]) {
        return NO;
    }
    
    
    return YES;
}


- (void)qyFunc_setUpView {
    
    
}



- (void)qyFunc_setCellDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
    if (!qyParm_baseModel.fast_chat) {
        return;
    }
    
    NSArray *fast = qyParm_baseModel.fast_chat;
    NSMutableArray *temple = [NSMutableArray array];
    for (YZEVoiceRoomBaseFastChatModel *model in fast) {
        [temple addObject:model.fast_chat_content];
    }
    [self.qyParm_replyView qyFunc_setViewDataWithArray:[temple copy]];
    
}



- (void)inputController:(QYCLA_VoiceRoomInputView *)inputController didChangeHeight:(CGFloat)height qyParm_keyboardY:(CGFloat)qyParm_keyboardY isFace:(BOOL)isFace {
    
    kWeakObj(self);
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        kStrongObj(self);
        CGRect inputFrame = self.qyParm_roomInputView.frame;
        CGRect replyFrame = self.qyParm_replyView.frame;
        CGRect topFrame = self.qyParm_topView.frame;

        
        CGFloat y = self.height;
        
        if (isFace == NO && qyParm_keyboardY > kHeight - self.qyParm_replyView.height) {
            self.hidden = YES;
        } else {
            self.hidden = NO;
            y -= height;
        }
        if (self.hidden) {
            replyFrame.origin.y = y;
            topFrame.origin.y = CGRectGetMaxY(replyFrame);
            inputFrame.origin.y = CGRectGetMaxY(topFrame);
        }else{
            inputFrame.origin.y = y;
            topFrame.origin.y = y - topFrame.size.height;
            replyFrame.origin.y = topFrame.origin.y - replyFrame.size.height;
        }

        inputFrame.size.height = height;
        
        self.qyParm_roomInputView.frame = inputFrame;
        self.qyParm_replyView.frame = replyFrame;
        self.qyParm_topView.frame = topFrame;
    } completion:^(BOOL finished) {
        
        
    }];
    
}

- (void)qyFunc_atUserWithUser_id:(NSString *)user_id user_nickname:(NSString *)user_nickname {
    
    self.qyParm_roomInputView.textView.qyParm_inputTextView.text = [NSString stringWithFormat:@"@%@ ", user_nickname];
}


- (void)qyFunc_replyViewDidSendMessage:(NSString *)text {
    
    [self qyFunc_sendMessage:text];
    
}

- (void)qyFunc_sendMessage:(NSString *)text {
    
    [self qyFunc_didTouchToResign];
    
    NSString *url = kHMD("live/room/sendChat");

    
    NSMutableDictionary *parameters= [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    parameters[@"content"] = text;


    parameters[kHMD("content_type")] = @"text";

    

        parameters[@"client_send_flg"] = @"Y";



    
    
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        if (responseObject[@"d"][kPushData]) {

            [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:responseObject[@"d"][kPushData] groupId:weakSelf.qyParm_baseModel.room_id];

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        NSInteger code = [responseObject[@"c"] intValue];

        if (code == 10089) {
            NSDictionary *data = @{@"fuser":[[QYCLA_UserDefaults qyFunc_getUserModel]yy_modelToJSONString],kHMD("user_role_flg"):weakSelf.qyParm_baseModel.user_role_flg,@"room_id":weakSelf.qyParm_baseModel.room_id,@"content":text,kHMD("content_type"):@"text"};


            [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("qyParm_MCORoomPublicMessageWarningNotification") object:data];

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:false];



    
    
    
}

- (void)qyFunc_inputDidSendGifMsg:(NSString *)msg {
    
    [self qyFunc_didTouchToResign];
    
    NSString *url = kHMD("live/room/sendChat");
    NSMutableDictionary *parameters= [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;
    parameters[@"content"] = msg;
    parameters[kHMD("content_type")] = kHMD("expression");
    parameters[@"client_send_flg"] = @"Y";
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        if (responseObject[@"d"][kPushData]) {
            [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:responseObject[@"d"][kPushData] groupId:weakSelf.qyParm_baseModel.room_id];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

-(void)inputController:(QYCLA_VoiceRoomInputView *)inputController type:(NSString *)type didSendMessage:(NSInteger)num{
    [self qyFunc_didTouchToResign];
    
    NSString *url = kHMD("games/expression/start");
    NSMutableDictionary *parameters= [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;
    parameters[@"number"] = @(num).stringValue;
    
    if ([type isEqualToString:@"[恭]"] || [type isEqualToString:@"[喜]"] || [type isEqualToString:@"[发]"] || [type isEqualToString:@"[财]"] || [type isEqualToString:@"[吉]"]) {
        parameters[@"game_type"] = @"draw_lots";
    }else if ([type isEqualToString:@"[骰子]"]){
        parameters[@"game_type"] = @"dice";
    }else if ([type isEqualToString:@"[石头]"]){
        parameters[@"game_type"] = @"rock_paper_scissors";
    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        if (responseObject[@"d"]) {
            
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (QYCLA_VoiceRoomFastReplyView *)qyParm_replyView {
    
    if (!_qyParm_replyView) {
        CGFloat replyViewX = 0;
        CGFloat replyViewW = self.width - replyViewX * 0.5;
        CGFloat replyViewH = kScaleWidth(45);
        CGFloat replyViewY = self.height;
        CGRect replyViewF = CGRectMake(replyViewX, replyViewY, replyViewW, replyViewH);
        _qyParm_replyView = [[QYCLA_VoiceRoomFastReplyView alloc] initWithFrame:replyViewF];
        _qyParm_replyView.delegate = self;
        [self addSubview:_qyParm_replyView];

        [self addSubview:self.qyParm_topView];
        [self bringSubviewToFront:self.qyParm_topView];
    }
    return _qyParm_replyView;
}
- (UIView *)qyParm_topView{
    if (!_qyParm_topView) {
        CGFloat replyViewX = 0;
        CGFloat replyViewW = self.width - replyViewX * 0.5;
        CGFloat replyViewH = 40;
        CGFloat replyViewY = self.height;
        CGRect replyViewF = CGRectMake(replyViewX, replyViewY, replyViewW, replyViewH);

        _qyParm_topView = [[UIView alloc]initWithFrame:replyViewF];

        UIImageView *img = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
            corner.fillColor = kWhiteColor;
            corner.radius = QQRadiusMake(12, 12, 0, 0);
        } size:CGSizeMake(kWidth, 50)]];
        [_qyParm_topView addSubview:img];
        [img whc_AutoSize:0 top:0 right:0 bottom:0];


        UIImageView *bt1 = [UIImageView qyFunc_markImageByName:kHMD("room_msg_le1")];

        [_qyParm_topView addSubview:bt1];
        UIButton *bt21 = [UIButton new];
        [bt21 setImage:kIMAGEMake(kHMD("room_msg_le2")) forState:UIControlStateNormal];

        [_qyParm_topView addSubview:bt21];
        
        MJWeakSelf
        [bt21 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            [weakSelf qyFunc_didTouchToResign];
            [QYCLA_MGJRouter openURL:kHMD("qyParm_MCOOpenNoticePush")];

        }];
        
        bt1.whc_LeftSpace(kMargin16).whc_CenterY(0);
        bt21.whc_LeftSpaceToView(kScaleWidth(24), bt1).whc_CenterY(0);
    }
    return _qyParm_topView;
}


-(NSString *)currentdateInterval
{
    NSDate *datenow = [NSDate date];
    NSString *timeSp = [NSString stringWithFormat:kHMD("%ld"), (long)([datenow timeIntervalSince1970]*1000)];


    return timeSp;
}



@end
