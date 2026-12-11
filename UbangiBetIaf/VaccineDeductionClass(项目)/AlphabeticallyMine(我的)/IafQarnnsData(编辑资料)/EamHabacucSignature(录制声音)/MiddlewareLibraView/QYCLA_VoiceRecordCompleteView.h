
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_VoiceRecordCompleteView;
@protocol YZEVoiceRecordCompleteViewDelegate <NSObject>

- (void)qyFunc_didTouchRetryWithVoiceCompleteView:(QYCLA_VoiceRecordCompleteView *)qyParm_voiceCompleteView;

- (void)qyFunc_didTouchSubmitWithVoiceCompleteView:(QYCLA_VoiceRecordCompleteView *)qyParm_voiceCompleteView;

@end

@interface QYCLA_VoiceRecordCompleteView : UIView
@property (nonatomic, weak) UIImageView *qyParm_completeImageView;
@property (nonatomic, weak) UILabel *qyParm_completeLabel;

@property (nonatomic, weak) id<YZEVoiceRecordCompleteViewDelegate> delegate;
@property (nonatomic, copy) NSString *qyParm_recordPath;

@end

NS_ASSUME_NONNULL_END
