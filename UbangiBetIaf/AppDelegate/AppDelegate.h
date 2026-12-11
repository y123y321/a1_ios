//
//  AppDelegate.h

//


//

#import <UIKit/UIKit.h>

@interface AppDelegate : UIResponder <UIApplicationDelegate>

@property (strong, nonatomic) UIWindow *window;
///
@property (nonatomic, assign) BOOL qyParm_netStatus;



@property(nonatomic, copy) NSString *invite_code;

- (void)qyFunc_activateDevice ;


@property (nonatomic,strong) YYTimer *allHeartTimer;
@property (nonatomic, copy) NSString *wsUrl;

@end

