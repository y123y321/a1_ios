
#import <UIKit/UIKit.h>
#import "QYCLA_EditVoiceSignatureController.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_NewAddVoiceController : UIViewController
@property (assign, nonatomic) YZEEditVoiceSignatureControllerType type;
@property (nonatomic, copy) void (^qyParm_voiceSkillHandler)(NSString *qyParm_urlString, NSInteger qyParm_recordDuration);

@property(nonatomic, copy) BOOL (^canUpload)(void);
@property(nonatomic, copy) void (^qyParm_voiceDeleteBlock)(void);
@property (nonatomic, copy) void (^qyParm_voiceStart)(BOOL isStart);


@property(nonatomic, copy) NSString *voiceurl;
@property(nonatomic, copy) NSString *voicedur;
@end

NS_ASSUME_NONNULL_END
