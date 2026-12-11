//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import "QYCLA_PYPhotosNavigationController.h"
#import "QYCLA_PYPhotoBrowserConst.h"

@implementation QYCLA_PYPhotosNavigationController

- (void)setup
{
    UINavigationBar *qyParm_navBar = self.navigationBar;
    qyParm_navBar.barTintColor = PYBarTintColor;
    [qyParm_navBar setBackgroundImage:[UIImage imageNamed:@""] forBarMetrics:UIBarMetricsDefault];


    qyParm_navBar.tintColor = [UIColor whiteColor];
    NSDictionary *attr = @{ NSForegroundColorAttributeName : [UIColor whiteColor],
                            NSFontAttributeName : [UIFont boldSystemFontOfSize:20]
                            };
    [qyParm_navBar setTitleTextAttributes:attr];
}

- (instancetype)initWithRootViewController:(UIViewController *)rootViewController
{
    if (self = [super initWithRootViewController:rootViewController]) {
        [self setup];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)aDecoder
{
    if (self = [super initWithCoder:aDecoder]) {
        [self setup];
    }
    return self;
}

- (instancetype)init
{
    if (self = [super init]) {
        [self setup];
    }
    return self;
}

- (UIViewController *)childViewControllerForStatusBarStyle{
    return self.topViewController;
}

@end
