
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceCardRecordModel, QYCLA_VoiceCardRecordTopicView;

@protocol YZEVoiceCardRecordTopicViewDelegate <NSObject>

- (void)qyFunc_topicViewDidSelectTopicId:(NSString *)qyParm_topic_id;

@end

@interface QYCLA_VoiceCardRecordTopicView : UIView
@property (nonatomic, weak) id<YZEVoiceCardRecordTopicViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceCardRecordModel *)model;

@end

NS_ASSUME_NONNULL_END
