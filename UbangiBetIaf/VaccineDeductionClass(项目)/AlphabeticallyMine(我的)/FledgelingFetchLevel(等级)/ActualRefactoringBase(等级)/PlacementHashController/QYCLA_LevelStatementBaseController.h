
#import <UIKit/UIKit.h>
#import "QYCLA_LevelStatementBaseTitleView.h"
#import "QYCLA_LevelStatementBaseExperienceView.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_LevelStatementBaseController : UIViewController
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, weak) QYCLA_LevelStatementBaseTitleView *titleView;
@property (nonatomic, weak) QYCLA_LevelStatementBaseExperienceView *qyParm_experienceView;

- (void)qyFunc_setUpView;

@end

NS_ASSUME_NONNULL_END
