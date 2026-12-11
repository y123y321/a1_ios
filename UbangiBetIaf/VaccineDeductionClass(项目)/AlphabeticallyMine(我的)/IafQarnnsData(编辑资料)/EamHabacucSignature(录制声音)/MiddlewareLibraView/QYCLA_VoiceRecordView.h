
typedef NS_ENUM(NSInteger, YZEVoiceRecordStatus) {
    
    YZEVoiceRecordNormal,
    
    YZEVoiceRecordRecording,
    
    YZEVoiceRecordEnd
    
};

#define RECORD_MIN_TIME  6
#define RECORD_MAX_TIME  30

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_VoiceRecordView;
@protocol YZEVoiceRecordViewDelegate <NSObject>

- (void)qyFunc_voiceRecordViewDidEndRecordWithPath:(NSString *)qyParm_recordPath qyParm_recordDuration:(double)qyParm_recordDuration;

@end

@interface QYCLA_VoiceRecordView : UIView

@property (nonatomic, weak) id<YZEVoiceRecordViewDelegate> delegate;

- (void)qyFunc_setRecordStatus:(YZEVoiceRecordStatus)status;

@end

NS_ASSUME_NONNULL_END
