
typedef NS_ENUM(NSInteger, YZEVoiceCardRecordStatus) {
    
    YZEVoiceCardRecordNormal,
    
    YZEVoiceCardRecordRecording,
    
    YZEVoiceCardRecordEnd
    
};

#define RECORD_MIN_TIME  6
#define RECORD_MAX_TIME  60

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceCardRecordingView;
@protocol YZEVoiceCardRecordingViewDelegate <NSObject>

- (void)qyFunc_didSrartRecordWithVoiceRecordView:(QYCLA_VoiceCardRecordingView *)qyParm_voiceRecordView;


- (void)qyFunc_voiceRecordViewDidEndRecordWithPath:(NSString *)qyParm_recordPath qyParm_recordDuration:(double)qyParm_recordDuration;

@end

@interface QYCLA_VoiceCardRecordingView : UIView

@property (nonatomic, weak) id<YZEVoiceCardRecordingViewDelegate> delegate;

- (void)qyFunc_setRecordStatus:(YZEVoiceCardRecordStatus)status;

@end

NS_ASSUME_NONNULL_END
