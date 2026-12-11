
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_LineProgressView : UIView
@property (nonatomic, strong) UIColor *qyParm_progressColor;
@property (nonatomic, strong) UIColor *titleColor;
@property (nonatomic, strong) UIColor *qyParm_backColor;
@property (nonatomic, strong) UIColor *borderColor;

@property(nonatomic, assign)float qyParm_progressValue;

- (void)qyFunc_progressText:(NSString *)text;

- (void)qyFunc_setProgressIcon:(NSString *)imageName;

@end

NS_ASSUME_NONNULL_END
