
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_GradientProgressView : UIView

@property (nonatomic, strong) UIColor *ffPF_bgProgressColor;




@property (nonatomic, strong) NSArray *ffPF_colorArr;




@property (nonatomic, assign) CGFloat progress;

@end


@interface XZDefaultCell : UIView

@property (strong, nonatomic) UISwitch *rightSwitch;

- (void)setLeftImgName:(NSString *)imgname title:(NSString *)title isShowRight:(BOOL)isShow;

- (void)setTitle:(NSString *)title isShowSWitch:(BOOL)isShowSWitch;

- (void)setTitle:(NSString *)title desLab:(NSString *)desLab;


@property (strong, nonatomic) UILabel *descLab;

@property (assign, nonatomic) BOOL needLine;
@property (strong, nonatomic) NSArray *tips;

@property (copy, nonatomic) void(^cilkAction)();

@property (copy, nonatomic) void(^seltedAction)(BOOL isOn);

@end

NS_ASSUME_NONNULL_END
