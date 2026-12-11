
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN


@class QYCLA_VoiceCardRecordCompleteView;
@protocol YZEVoiceCardRecordCompleteViewDelegate <NSObject>

- (void)qyFunc_didTouchRetryWithRecordCompleteView:(QYCLA_VoiceCardRecordCompleteView *)recordCompleteView;

- (void)qyFunc_didTouchSubmitWithRecordCompleteView:(QYCLA_VoiceCardRecordCompleteView *)recordCompleteView;

@end

@interface QYCLA_VoiceCardRecordCompleteView : UIView

@property (nonatomic, weak) id<YZEVoiceCardRecordCompleteViewDelegate> delegate;
@property (nonatomic, copy) NSString *qyParm_recordPath;

@end

NS_ASSUME_NONNULL_END
