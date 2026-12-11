
#import "QYCLA_CommonProblemController.h"
#import "QYCLA_FeedbackController.h"
#import "QYCLA_CommonRequestManager.h"
@interface QYCLA_CommonProblemController ()

@end
@implementation QYCLA_CommonProblemController

- (void)viewDidLoad {
    

    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    [self eiliao_setUpNavigationBar];

    __weak typeof(self) weakSelf = self;
    [QYCLA_CommonRequestManager qyFunc_getCustomerSupportURL:^(NSString *url) {
        weakSelf.url = url;
        [weakSelf.webView setUrl:url];
    }];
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
