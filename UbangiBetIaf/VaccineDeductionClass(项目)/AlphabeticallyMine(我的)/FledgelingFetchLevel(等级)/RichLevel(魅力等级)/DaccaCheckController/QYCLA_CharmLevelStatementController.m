
#import "QYCLA_CharmLevelStatementController.h"
#import "QYCLA_CharmLevelStatementTitleView.h"
#import "QYCLA_CharmLevelStatementExperienceView.h"
@implementation QYCLA_CharmLevelStatementController


- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    QYCLA_CharmLevelStatementTitleView *titleView = [[QYCLA_CharmLevelStatementTitleView alloc] init];
    [self.scrollView addSubview:titleView];
    self.titleView = titleView;
    
    QYCLA_CharmLevelStatementExperienceView *qyParm_experienceView = [[QYCLA_CharmLevelStatementExperienceView alloc] init];
    [self.scrollView addSubview:qyParm_experienceView];
    self.qyParm_experienceView = qyParm_experienceView;
    
}

@end
