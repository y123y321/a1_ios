
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface QYCLA_NBLFileExplorer : NSObject

+ (instancetype)sharedExplorer;

- (void)presentedByViewController:(UIViewController *)viewController;

@end
