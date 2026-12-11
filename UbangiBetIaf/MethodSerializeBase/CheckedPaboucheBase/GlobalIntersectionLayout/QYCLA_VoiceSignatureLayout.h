
#import "QYCLA_SettingBaseLayout.h"
#import "QYCLA_VoiceSignatureModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceSignatureLayout : QYCLA_SettingBaseLayout

@property (nonatomic, assign, readonly) CGRect qyParm_voiceButtonLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_voiceLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_voiceImageViewLayout;

@property (nonatomic, copy, readonly) NSString *qyParm_voice;
@property (nonatomic, strong, readonly) NSString *qyParm_voiceSignature;
@end

NS_ASSUME_NONNULL_END
