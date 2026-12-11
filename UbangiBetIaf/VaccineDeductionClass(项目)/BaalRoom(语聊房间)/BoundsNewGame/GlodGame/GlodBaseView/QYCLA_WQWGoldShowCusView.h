
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWGoldShowCusView : UIView

- (instancetype)initWithBlock:(void (^)(void))clickRight;


@property(nonatomic, weak) UIImageView *cententImg;
@property(nonatomic, weak) UILabel *contentLab;

- (void)qyFunc_setTitle:(NSString *)title withContent:(NSString *)content;

- (void)qyFunc_setArray:(NSArray *)array;
@end

NS_ASSUME_NONNULL_END
