
#import <UIKit/UIKit.h>
#import "QYCLA_HNZoneDetailTextView.h"
#import "QYCLA_FaceView.h"
#import "QYCLA_MenuView.h"
NS_ASSUME_NONNULL_BEGIN

@class QYCLA_HNZoneInputController;
@protocol HNZoneInputControllerDelegate <NSObject>
- (void)inputController:(QYCLA_HNZoneInputController *)inputController didChangeHeight:(CGFloat)height;
- (void)inputController:(QYCLA_HNZoneInputController *)inputController didSendMessage:(NSString *)msg;
@end

@interface QYCLA_HNZoneInputController : UIView
@property (nonatomic, strong) QYCLA_HNZoneDetailTextView *textView;
@property (nonatomic, strong) QYCLA_FaceView *qyParm_faceView;
@property (nonatomic, strong) QYCLA_MenuView *qyParm_menuView;
@property (nonatomic, weak) id<HNZoneInputControllerDelegate> delegate;
- (void)reset;
@end

NS_ASSUME_NONNULL_END
