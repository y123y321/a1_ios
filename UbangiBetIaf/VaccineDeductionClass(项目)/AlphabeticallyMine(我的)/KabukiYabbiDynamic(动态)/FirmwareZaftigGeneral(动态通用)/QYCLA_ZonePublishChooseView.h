


#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol YZEZonePublishChooseViewDelegate <NSObject>

- (void)qyFunc_showComplete;

- (void)qyFunc_hideComplete;

- (void)qyFunc_didTouchToPublishVoice;

- (void)qyFunc_didTouchToPublishNormal;
@end

@interface QYCLA_ZonePublishChooseView : UIView

@property (nonatomic, weak) id<YZEZonePublishChooseViewDelegate> delegate;

- (void)qyFunc_showViewWithPoint:(CGPoint)point;

@end

NS_ASSUME_NONNULL_END
