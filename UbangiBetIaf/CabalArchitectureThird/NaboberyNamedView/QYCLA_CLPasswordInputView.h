
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_CLPasswordInputView;

@protocol  CLPasswordInputViewDelegate<NSObject>

@optional




- (void)passwordInputViewDidChange:(QYCLA_CLPasswordInputView *)passwordInputView;




- (void)passwordInputViewDidDeleteBackward:(QYCLA_CLPasswordInputView *)passwordInputView;




- (void)passwordInputViewCompleteInput:(QYCLA_CLPasswordInputView *)passwordInputView;




- (void)passwordInputViewBeginInput:(QYCLA_CLPasswordInputView *)passwordInputView;




- (void)passwordInputViewEndInput:(QYCLA_CLPasswordInputView *)passwordInputView;

@end

@interface CLPasswordInputViewConfigure : NSObject




@property (nonatomic, assign) NSUInteger qyParm_passwordNum;



@property (nonatomic, assign) CGFloat qyParm_squareWidth;



@property (nonatomic, assign) CGFloat pointRadius;



@property (nonatomic, assign) CGFloat qyParm_spaceMultiple;



@property (nonatomic, strong) UIColor *pointColor;



@property (nonatomic, strong) UIColor *qyParm_rectColor;



@property (nonatomic, assign) CGFloat qyParm_rectRadius;



@property (nonatomic, strong) UIColor *qyParm_rectBackgroundColor;



@property (nonatomic, strong) UIColor *backgroundColor;



@property (nonatomic, assign) BOOL qyParm_threePartyKeyboard;

@end

@interface QYCLA_CLPasswordInputView : UIView<UIKeyInput>

@property (nonatomic, weak) id<CLPasswordInputViewDelegate> delegate;

@property (nonatomic, strong, readonly) NSMutableString *text;

- (void)updateWithConfigure:(void(^)(CLPasswordInputViewConfigure *qyParm_configure))configBlock;

- (void)clearText;

@end

NS_ASSUME_NONNULL_END
