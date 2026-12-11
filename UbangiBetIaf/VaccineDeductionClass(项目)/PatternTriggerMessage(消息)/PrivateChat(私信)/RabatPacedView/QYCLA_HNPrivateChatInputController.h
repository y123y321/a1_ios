
#import <UIKit/UIKit.h>
#import "QYCLA_HNPrivateChatMoreView.h"
#import "QYCLA_PrivateChatDetailTextView.h"
#import "QYCLA_FaceView.h"
#import "QYCLA_MenuView.h"
#import "QYCLA_XZSayHiView.h"
#import "QYCLA_GiftClassModel.h"
NS_ASSUME_NONNULL_BEGIN
@class QYCLA_HNPrivateChatInputController;
@protocol HNPrivateChatInputControllerDelegate <NSObject>
- (void)inputController:(QYCLA_HNPrivateChatInputController *)inputController didChangeHeight:(CGFloat)height;
- (void)inputController:(QYCLA_HNPrivateChatInputController *)inputController didSendMessage:(NSString *)msg;
- (void)inputController:(QYCLA_HNPrivateChatInputController *)inputController didSendVoice:(NSString *)voicePath;
- (void)qyFunc_inputControllerDidTouchPhoto:(QYCLA_HNPrivateChatInputController *)inputController;
- (void)qyFunc_inputControllerDidTouchVideo:(QYCLA_HNPrivateChatInputController *)inputController;
- (void)qyFunc_inputControllerDidTouchGift:(QYCLA_HNPrivateChatInputController *)inputController;
- (void)qyFunc_inputControllerDidTouchHi:(QYCLA_HNPrivateChatInputController *)inputController;

- (void)qyFunc_inputControllerDidTouchHi:(QYCLA_HNPrivateChatInputController *)inputController didSendMessage:(NSString *)msg;


- (void)qyFunc_inputControllerDidTouchcallAction;
- (void)qyFunc_inputControllerDidTouchTaskPhoto;

- (void)qyFunc_inputControllerDidTouchGiftSendPath:(XZGiftItemBaseModel *)gift;
@end

@protocol HNPrivateChatInputControllerDataSource <NSObject>

@required

- (NSArray <HNPrivateChatMoreItem *>*)qyFunc_inputControllerLoadMoreItems:(QYCLA_HNPrivateChatInputController *)inputController;


@end


@interface QYCLA_HNPrivateChatInputController : UIView

@property (nonatomic, strong) QYCLA_PrivateChatDetailTextView *textView;
@property (nonatomic, strong) QYCLA_FaceView *qyParm_faceView;
@property (nonatomic, strong) QYCLA_MenuView *qyParm_menuView;
@property (nonatomic, strong) QYCLA_XZSayHiView *qyParm_sayHiView;
@property (nonatomic, strong) QYCLA_HNPrivateChatMoreView *qyParm_moreView;
@property (nonatomic, strong) UIScrollView *qyParm_giftPackageView;
@property (nonatomic, weak) id<HNPrivateChatInputControllerDelegate> delegate;
@property (nonatomic, weak) id<HNPrivateChatInputControllerDataSource> dataSource;
@property (nonatomic, assign) BOOL qyParm_isDefaultVoice;

- (void)reset;

- (void)qyFunc_deallocView;

@end

NS_ASSUME_NONNULL_END
