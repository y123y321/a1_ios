
#import "QYCLA_VoiceRoomGiftSpreadView.h"
#import "QYCLA_VoiceRoomBaseModel.h"
#import "QYCLA_XZDispatchRoomHostView.h"
#import "QYCLA_VoiceRoomSeatContainerView.h"
#import "QYCLA_CZHFileTool.h"
#import "QYCLA_VoiceRoomBaseUserModel.h"
#import "QYCLA_GameRoomModel.h"
#import "QYCLA_LiveTopNavView.h"


@interface YZEVoiceRoomGiftSpreadUserModel : NSObject

@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar;
@end



@implementation YZEVoiceRoomGiftSpreadUserModel


@end

@interface YZEVoiceRoomGiftSpreadModel : NSObject

@property (nonatomic, copy) NSString *gift_id;
@property (nonatomic, copy) NSString *gift_name;
@property (nonatomic, copy) NSString *gift_logo;
@property (nonatomic, copy) NSString *gift_number;
@property (nonatomic, strong) NSArray <YZEVoiceRoomGiftSpreadUserModel *>* user_list;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseUserModel *fuser;
@end



@implementation YZEVoiceRoomGiftSpreadModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"user_list" : [YZEVoiceRoomGiftSpreadUserModel class]};


}

@end



@interface QYCLA_VoiceRoomGiftSpreadView ()
@property (nonatomic, strong) NSMutableArray *qyParm_animationArray;
@property (nonatomic, assign) BOOL isAnimating;

@end

@implementation QYCLA_VoiceRoomGiftSpreadView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    
    
}


- (void)qyFunc_showSpreadAnimationWithData:(NSDictionary *)data {
    if (!data) {
        return;
    }
    
    YZEVoiceRoomGiftSpreadModel *model = [YZEVoiceRoomGiftSpreadModel qyFunc_modelWithJson:data];
    
    [self.qyParm_animationArray addObject:model];
    
    [self qyFunc_startAnimation];
}

- (void)qyFunc_startAnimation {
    
    if (self.qyParm_animationArray.count <= 0) {
        return;
    }
    
    if (self.isAnimating == YES) {
        return;
    }
    
    self.isAnimating = YES;
    
    
    YZEVoiceRoomGiftSpreadModel *data = [self.qyParm_animationArray firstObject];
    
    NSString *qyParm_gift_id = data.gift_id;
    NSString *qyParm_gift_logo = data.gift_logo;
    NSString *qyParm_gift_name = data.gift_name;

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.8 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        self.isAnimating = NO;
        
        [self.qyParm_animationArray removeObject:data];
        
        [self qyFunc_startAnimation];
    });
    
    
    NSString*seatNumber;
    for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in self.qyParm_baseModel.room_seat) {
        
        if ([data.fuser.user_id isEqualToString:qyParm_seatModel.user_id]) {
            seatNumber = qyParm_seatModel.room_seat_number;
        }
    }
    
    
    CGRect giftImageF;
    
    CGFloat giftImageViewW = kScaleWidth(50);
    CGFloat giftImageViewH = kScaleWidth(50);
    
    if (seatNumber.isNotBlank) {
        
        CGRect hostF = [self backSeatFrame:seatNumber];

        if ([seatNumber isEqualToString:@"0"]) {
        }else if ([seatNumber isEqualToString:@"9"]) {
        } else {
            if (!self.qyParm_hostView) {
                hostF.origin.y += kStatusBarHeight + kScaleWidth(70 + 60) - 5;
            }
        }
        CGFloat giftImageViewX = hostF.origin.x + (hostF.size.width - giftImageViewW) * 0.5;
        CGFloat giftImageViewY = hostF.origin.y +  (hostF.size.height - giftImageViewH) * 0.5;
        giftImageF = CGRectMake(giftImageViewX, giftImageViewY, giftImageViewW, giftImageViewH);

    } else {
        
        CGFloat giftImageViewX = (kWidth - giftImageViewW) * 0.5;
        CGFloat giftImageViewY = kScaleWidth(400);
        giftImageF = CGRectMake(giftImageViewX, giftImageViewY, giftImageViewW, giftImageViewH);
    }
    
    
    
    for (YZEVoiceRoomGiftSpreadUserModel *qyParm_userModel in data.user_list) {
        
        for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in self.qyParm_baseModel.room_seat) {
            
            if ([qyParm_userModel.user_id isEqualToString:qyParm_seatModel.user_id]) {
                CGRect seatF = [self backSeatFrame:qyParm_seatModel.room_seat_number];
                

                if ([qyParm_seatModel.room_seat_number isEqualToString:@"0"]) {
                }else if ([qyParm_seatModel.room_seat_number isEqualToString:@"9"]) {
                }else {
                    if (!self.qyParm_hostView) {
                        seatF.origin.y += kStatusBarHeight + kScaleWidth(70 + 60) - 5;
                    }
                }
                
                NSString *giftIconDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGiftIcon];
                
                NSString *extention = [qyParm_gift_logo pathExtension];
                
                NSString *pathComnnent = [NSString stringWithFormat:@"%@%@.%@", qyParm_gift_name, qyParm_gift_id, extention];
                
                NSString *imageFilePath = [giftIconDirectory stringByAppendingPathComponent:pathComnnent];
                
                UIImageView *qyParm_giftImageView = [[UIImageView alloc] init];
                qyParm_giftImageView.contentMode = UIViewContentModeScaleAspectFit;
                qyParm_giftImageView.image = [UIImage imageWithContentsOfFile:imageFilePath];
                
                qyParm_giftImageView.frame = giftImageF;
                
                [self addSubview:qyParm_giftImageView];
                
                qyParm_giftImageView.transform = CGAffineTransformMakeScale(0.01, 0.01);
                qyParm_giftImageView.alpha = 0;
                [UIView animateWithDuration:0.5 animations:^{
                    
                    qyParm_giftImageView.transform = CGAffineTransformMakeScale(1.0, 1.0);
                    qyParm_giftImageView.alpha = 1;
                    
                } completion:^(BOOL finished) {
                    [UIView animateWithDuration:2 animations:^{
                        
                        qyParm_giftImageView.center = CGRectGetCenter(seatF);
                        
                        
                    } completion:^(BOOL finished) {
                        
                        
                        [UIView animateWithDuration:0.5 animations:^{
                            qyParm_giftImageView.transform = CGAffineTransformMakeScale(1.3, 1.3);
                            
                        } completion:^(BOOL finished) {
                            
                            [UIView animateWithDuration:0.3 animations:^{
                                qyParm_giftImageView.transform = CGAffineTransformMakeScale(0.01, 0.01);
                            } completion:^(BOOL finished) {
                                [qyParm_giftImageView removeFromSuperview];
                            }];
                        }];
                        
                    }];
                }];
            }
        }
    }
}

- (CGRect)backSeatFrame:(NSString *)seat_num {
    CGRect seatF = CGRectZero;
    
    if (self.qyParm_baseModel.isInGame && ![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        seatF = [self.qyParm_seatView qyFunc_getSeatFrameWithSeatNumber:seat_num];
        return seatF;
    }
    
    if ([seat_num isEqualToString:@"0"]) {
        if (self.qyParm_hostView) {
            seatF = [self.qyParm_hostView qyFunc_getHostSeatFrame];
        }else{
            seatF = [self.qyParm_liveTopNavView qyFunc_getHostSeatFrame];
        }
    }else if ([seat_num isEqualToString:@"9"]) {
        seatF = [self.qyParm_hostView qyFunc_getBossSeatFrame];
    }else {
        seatF = [self.qyParm_seatView qyFunc_getSeatFrameWithSeatNumber:seat_num];
    }
    
    return seatF;
}

- (void)qyFunc_showMusicSpreadAnimationWithData:(NSDictionary *)data {
    
    YZEVoiceRoomGiftSpreadModel *model = [YZEVoiceRoomGiftSpreadModel qyFunc_modelWithJson:data];
    
    [self.qyParm_animationArray addObject:model];
    
    [self qyFunc_MusicStartAnimation];
}

- (void)qyFunc_MusicStartAnimation {
    
}


- (NSMutableArray *)qyParm_animationArray {
    
    if (!_qyParm_animationArray) {
        _qyParm_animationArray = [NSMutableArray array];
    }
    return _qyParm_animationArray;
}


@end
