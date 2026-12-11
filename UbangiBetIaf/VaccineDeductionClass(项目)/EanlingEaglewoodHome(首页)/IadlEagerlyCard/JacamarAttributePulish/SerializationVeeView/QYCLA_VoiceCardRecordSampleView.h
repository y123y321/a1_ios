
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceCardRecordModel, QYCLA_VoiceCardRecordSampleView;

@protocol YZEVoiceCardRecordSampleViewDelegate <NSObject>

- (void)qyFunc_sampleViewDidSelectVoiceWordId:(NSString *)qyParm_voice_word_id;

@end

@interface QYCLA_VoiceCardRecordSampleView : UIView

@property (nonatomic, weak) id<YZEVoiceCardRecordSampleViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceCardRecordModel *)model;

- (void)qyFunc_changeButtonShowStatus:(BOOL)status;

@end

NS_ASSUME_NONNULL_END
