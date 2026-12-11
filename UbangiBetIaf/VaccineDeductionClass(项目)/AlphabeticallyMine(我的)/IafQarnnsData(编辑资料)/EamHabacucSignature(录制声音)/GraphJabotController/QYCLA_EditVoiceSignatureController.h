
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef enum : NSUInteger {
    YZEEditVoiceSignatureControllerTypeDefault,
    YZEEditVoiceSignatureControllerTypeSkill,
    YZEEditVoiceSignatureControllerTypeSayhi,
    YZEEditVoiceSignatureControllerTypeLsj
} YZEEditVoiceSignatureControllerType;

@interface QYCLA_EditVoiceSignatureController : UIViewController

@property (nonatomic, copy) void (^qyParm_voiceSignatureHandler)(void);

@property (assign, nonatomic) YZEEditVoiceSignatureControllerType type;

@property (nonatomic, copy) void (^qyParm_voiceSkillHandler)(NSString *qyParm_urlString, NSInteger qyParm_recordDuration);

@end

NS_ASSUME_NONNULL_END
