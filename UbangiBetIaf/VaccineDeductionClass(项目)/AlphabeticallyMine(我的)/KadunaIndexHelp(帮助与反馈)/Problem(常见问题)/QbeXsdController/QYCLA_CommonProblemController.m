
#import "QYCLA_CommonProblemController.h"
#import "QYCLA_FeedbackController.h"
@interface QYCLA_CommonProblemController ()

@end
@implementation QYCLA_CommonProblemController

- (void)viewDidLoad {
    

    self.url = [QYCLA_UserDefaults qyFunc_getUserModel].customer_service_url;
    
    
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);

    [self eiliao_setUpNavigationBar];
    
}

- (void)eiliao_setUpNavigationBar {
    
    self.gk_navTitle = @"客服";
    UIBarButtonItem *feedbackItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_feedback) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"意见反馈"];
    self.gk_navRightBarButtonItem = feedbackItem;
}


- (void)qyFunc_feedback {
    
    QYCLA_FeedbackController *feedback = [[QYCLA_FeedbackController alloc] init];
    [self.navigationController pushViewController:feedback animated:YES];
    
}

@end
