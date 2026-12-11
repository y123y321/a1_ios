

#import <UIKit/UIKit.h>

typedef NS_ENUM(NSInteger, CZHRecordVoiceHUDType) {
    CZHRecordVoiceHUDTypeBeginRecord,
    CZHRecordVoiceHUDTypeRecording,
    CZHRecordVoiceHUDTypeReleaseToCancle,
    CZHRecordVoiceHUDTypeAudioTooShort,
    CZHRecordVoiceHUDTypeAudioTooLong,
    CZHRecordVoiceHUDTypeEndRecord,
};

@interface QYCLA_CZHRecordVoiceHUD : UIView


+ (instancetype)shareInstance;
- (void)czh_showHUDWithType:(CZHRecordVoiceHUDType)type;
@property (nonatomic, copy) void (^qyParm_longTimeHandler)(void);

@end
