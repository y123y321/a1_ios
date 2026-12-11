//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^CXTextViewBlock)(NSString *text);

@interface VerCodeInputView : UIView

@property (nonatomic, assign) UIKeyboardType keyBoardType;
@property (nonatomic, copy) CXTextViewBlock block;
@property (nonatomic, assign) BOOL secureTextEntry;

/*验证码的最大长度*/
@property (nonatomic, assign) NSInteger maxLenght;

/*未选中下的view的borderColor*/
@property (nonatomic, strong) UIColor *borderColor;

/*选中下的view的borderColor*/
@property (nonatomic, strong) UIColor *seleteBorderColor;
//背景颜色
@property (nonatomic, strong) UIColor *colorBG;


-(void)mq_verCodeViewWithMaxLenght;

-(void)beginEdit;

@end

NS_ASSUME_NONNULL_END
