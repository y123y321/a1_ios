
#import <UIKit/UIKit.h>
#import "QYCLA_HotChatDetailTextView.h"
#import "QYCLA_FaceView.h"
#import "QYCLA_MenuView.h"

typedef NS_ENUM(NSUInteger, InputStatus) {
    Input_Status_Input,
    Input_Status_Input_Face,
    Input_Status_Input_Keyboard
};

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_HotChatInputController;
@protocol YZEHotChatInputControllerDelegate <NSObject>
- (void)inputController:(QYCLA_HotChatInputController *)inputController didChangeHeight:(CGFloat)height;
- (void)inputController:(QYCLA_HotChatInputController *)inputController didSendMessage:(NSString *)msg;

@end

@interface QYCLA_HotChatInputController : UIView

@property (nonatomic, assign) InputStatus status;

@property (nonatomic, strong) QYCLA_HotChatDetailTextView *textView;
@property (nonatomic, strong) QYCLA_FaceView *qyParm_faceView;
@property (nonatomic, strong) QYCLA_MenuView *qyParm_menuView;
@property (nonatomic, weak) id<YZEHotChatInputControllerDelegate> delegate;

- (void)reset;

- (void)qyFunc_updateHeadLineTips:(NSString *)headLineTips;

@end

NS_ASSUME_NONNULL_END
