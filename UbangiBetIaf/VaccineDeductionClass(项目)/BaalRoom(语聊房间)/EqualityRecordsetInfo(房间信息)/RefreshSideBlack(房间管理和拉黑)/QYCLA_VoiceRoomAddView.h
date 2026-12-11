
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_VoiceRoomAddView;
@protocol YZEVoiceRoomAddViewDelegate <NSObject>

- (void)qyFunc_didTouchToPopWithAddView:(QYCLA_VoiceRoomAddView *)qyParm_addView;

- (void)qyFunc_addViewTextDidChangeWithString:(NSString *)string;

@end

@interface QYCLA_VoiceRoomAddView : UIView

@property (nonatomic, weak) id<YZEVoiceRoomAddViewDelegate> delegate;

@end

NS_ASSUME_NONNULL_END
