
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomFastReplyView;
@protocol YZEVoiceRoomFastReplyViewDelegate <NSObject>

- (void)qyFunc_replyViewDidSendMessage:(NSString *)text;

@end

@interface QYCLA_VoiceRoomFastReplyView : UIView

@property (nonatomic, weak) id<YZEVoiceRoomFastReplyViewDelegate> delegate;

- (void)qyFunc_setViewDataWithArray:(NSArray <NSString *>*)Array;


@end

NS_ASSUME_NONNULL_END
