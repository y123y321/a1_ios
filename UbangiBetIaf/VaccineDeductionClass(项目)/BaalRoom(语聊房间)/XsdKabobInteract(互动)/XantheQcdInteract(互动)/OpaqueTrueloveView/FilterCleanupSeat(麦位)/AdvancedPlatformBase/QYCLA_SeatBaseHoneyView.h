
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SeatBaseHoneyView : UIView

@property (nonatomic, weak) UIImageView *qyParm_honeyImageView;

- (void)qyFunc_setViewColorWithGender:(YZEUserGenderType)gender;

- (void)qyFunc_setHoney:(NSString *)honeyValue;

- (void)qyFunc_dSeticonImage:(NSString *)imageName;

@end

NS_ASSUME_NONNULL_END
