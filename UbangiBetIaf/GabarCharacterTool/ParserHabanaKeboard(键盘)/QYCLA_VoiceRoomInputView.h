
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomTextView.h"
#import "QYCLA_FaceView.h"
#import "QYCLA_MenuView.h"
#import "QYCLA_XZGiftPackageView.h"
#import "QYCLA_GameView.h"
NS_ASSUME_NONNULL_BEGIN


#define  INPUTVIEW_HEIGHT  (TTextView_Height + kSafeAreaBottomHeight)

@class QYCLA_VoiceRoomInputView;
@protocol YZEVoiceRoomInputViewDelegate <NSObject>
- (void)inputController:(QYCLA_VoiceRoomInputView *)inputController didChangeHeight:(CGFloat)height qyParm_keyboardY:(CGFloat)qyParm_keyboardY isFace:(BOOL)isFace;
- (void)inputController:(QYCLA_VoiceRoomInputView *)inputController didSendMessage:(NSString *)msg;

- (void)inputController:(QYCLA_VoiceRoomInputView *)inputController type:(NSString *)type didSendMessage:(NSInteger)num;

- (void)qyFunc_inputDidSendGifMsg:(NSString *)msg;

@end

@interface QYCLA_VoiceRoomInputView : UIView

@property (nonatomic, strong) QYCLA_VoiceRoomTextView *textView;
@property (nonatomic, strong) QYCLA_FaceView *qyParm_faceView;
@property (nonatomic, strong) UIScrollView *qyParm_giftPackageView;
@property (nonatomic, strong) QYCLA_MenuView *qyParm_menuView;
@property (nonatomic, strong) QYCLA_GameView *gameView;
@property (nonatomic, weak) id<YZEVoiceRoomInputViewDelegate> delegate;



- (void)reset;
@end

NS_ASSUME_NONNULL_END
