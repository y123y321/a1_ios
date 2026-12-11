
#import "QYCLA_RichLevelStatementController.h"
#import "QYCLA_RichLevelStatementTitleView.h"
#import "QYCLA_RichLevelStatementExperienceView.h"
@implementation QYCLA_RichLevelStatementController


- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    QYCLA_RichLevelStatementTitleView *titleView = [[QYCLA_RichLevelStatementTitleView alloc] init];
    [self.scrollView addSubview:titleView];
    self.titleView = titleView;
    
    QYCLA_RichLevelStatementExperienceView *qyParm_experienceView = [[QYCLA_RichLevelStatementExperienceView alloc] init];
    [self.scrollView addSubview:qyParm_experienceView];
    self.qyParm_experienceView = qyParm_experienceView;
}

@end
