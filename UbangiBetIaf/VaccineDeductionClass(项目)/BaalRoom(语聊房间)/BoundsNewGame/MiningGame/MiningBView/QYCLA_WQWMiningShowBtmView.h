
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWMiningShowBtmView : UIView
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIImageView *containerTopImg;
@property (nonatomic, weak) UIImageView *containerBGImg;
@property (nonatomic, weak) UIButton *containerBackBtn;
@property(nonatomic, assign) BOOL isDream;

- (instancetype)initWithDream:(BOOL)isDream;
- (instancetype)initWithDream:(BOOL)isDream url:(NSString *)url;
- (void)qyFunc_hideView ;

@end

NS_ASSUME_NONNULL_END

