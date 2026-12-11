
#define TITLE_HEIGHT kScaleWidth(44)

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_BaseBottomTitleView : UIView
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIButton *qyParm_closeButton;

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIView *shadowView;

- (void)qyFunc_setTitle:(NSString *)title;

- (void)qyFunc_setUpView;


@property (nonatomic, copy) NSString *qyParm_parm;
- (void)setReqParm:(NSString *)qyParm_parm;

@property(nonatomic, copy) void (^qyParm_clickSure)(NSString *qyParm_str);

@property(nonatomic, copy) void (^clickSure2)(NSString *qyParm_str,NSString *str2);

- (void)qyFunc_hideView;


@end

NS_ASSUME_NONNULL_END
