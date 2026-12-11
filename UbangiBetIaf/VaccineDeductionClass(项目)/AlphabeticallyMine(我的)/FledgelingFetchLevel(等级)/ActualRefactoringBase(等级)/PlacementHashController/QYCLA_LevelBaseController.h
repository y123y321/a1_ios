


#import <UIKit/UIKit.h>
#import "QYCLA_LevelBaseHeaderView.h"
#import "QYCLA_LevelBasePrivilegeView.h"
#import "QYCLA_LevelBaseUpgradeView.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_LevelBaseController : UIViewController
@property (nonatomic, strong) QYCLA_LevelBaseHeaderView *qyParm_headerView;
@property (nonatomic, strong) QYCLA_LevelBasePrivilegeView *qyParm_privilegeView;
@property (nonatomic, strong) QYCLA_LevelBaseUpgradeView *qyParm_upgradeView;
@property (nonatomic, weak) UIScrollView *scrollView;

- (NSString *)qyFunc_levelPath;

- (void)qyFunc_levelDescription;

- (void)qyFunc_setUpView;

@end

NS_ASSUME_NONNULL_END
