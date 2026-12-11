
#import "QYCLA_NBLFileExplorer.h"
#import "QYCLA_NBLFileListViewController.h"

@implementation QYCLA_NBLFileExplorer

+ (instancetype)sharedExplorer
{
    static QYCLA_NBLFileExplorer *fileExplorer = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        fileExplorer = [[self alloc] init];
    });

    return fileExplorer;
}


- (void)presentedByViewController:(UIViewController *)viewController
{
    QYCLA_NBLFileListViewController *fileListVC = [[QYCLA_NBLFileListViewController alloc] init];
    fileListVC.qyParm_currentLocation = NSHomeDirectory();
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:fileListVC];
    [viewController presentViewController:nav animated:YES completion:nil];
}

@end
