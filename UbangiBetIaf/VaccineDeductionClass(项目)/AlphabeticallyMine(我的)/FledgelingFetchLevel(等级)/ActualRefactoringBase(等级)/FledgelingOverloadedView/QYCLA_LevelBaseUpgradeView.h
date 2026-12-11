
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_LevelBaseUpgradeView : UIView
@property (nonatomic, weak) UIImageView *qyParm_leftImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIImageView *qyParm_rightImageView;
@property (nonatomic, weak) UIImageView *qyParm_upgradeImageView;
@property (nonatomic, weak) UILabel *qyParm_upgradeTitleLabel;
@property (nonatomic, weak) YYLabel *qyParm_upgradeSubtitleLabel;

- (void)qyFunc_setUpView;

- (void)qyFunc_scale:(NSString *)scale scoreScale:(NSString *)scoreScale;

@end

NS_ASSUME_NONNULL_END
