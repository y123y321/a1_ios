
#import "QYCLA_VoiceRoomMessageCommonLayout.h"
#import "QYCLA_VoiceRoomTool.h"

@implementation QYCLA_VoiceRoomMessageCommonLayout

- (void)qyFunc_layoutWithModel:(QYCLA_VoiceRoomMessageCommonModel *)model {
    self.model = model;
}

- (void)qyFunc_showCardUser_id:(NSString *)user_id string:(NSMutableAttributedString *)string {
    
    [string yy_setTextHighlightRange:[string.string rangeOfString:string.string] color:string.yy_color backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"user_id"] = user_id;



        [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
        
        [QYCLA_MGJRouter openURL:@"open://TeamCard" withUserInfo:[parameters copy] completion:nil];




        
    }];
    
}

- (void)qyFunc_enterRoomWithRoom_id:(NSString *)room_id string:(NSMutableAttributedString *)string {
    
    [string yy_setTextHighlightRange:[string.string rangeOfString:string.string] color:string.yy_color backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
        
        if (![JPSEInstance.qyParm_currentSuspensionId isEqualToString:room_id]) {
            [QYCLA_MGJRouter openURL:qyParm_MCORoomShrinkRouter];
            
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




                    
                }];
            });
        }
        
    }];
    
}

- (void)qyFunc_jumpToHomePageWithUser_id:(NSString *)user_id string:(NSMutableAttributedString *)string {
    
    [string yy_setTextHighlightRange:[string.string rangeOfString:string.string] color:string.yy_color backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"user_id"] = user_id;



        [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchHomePageRouter withUserInfo:[parameters copy] completion:nil];
        
    }];
    
}

@end
