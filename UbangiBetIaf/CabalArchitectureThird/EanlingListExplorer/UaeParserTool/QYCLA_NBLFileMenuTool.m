
#import "QYCLA_NBLFileMenuTool.h"
#import <UIKit/UIKit.h>

@interface QYCLA_NBLFileMenuTool()<UIGestureRecognizerDelegate, NBLFileOperationMenuDelegate>

@property (nonatomic, weak)   id<NBLFileMenuToolDelegate> delegate;
@property (nonatomic, strong) UIWindow *qyParm_bgWindow;
@property (nonatomic, strong) QYCLA_NBLFileOperationMenu *menu;

@end

@implementation QYCLA_NBLFileMenuTool


+ (instancetype)sharedTool
{
    static QYCLA_NBLFileMenuTool *qyParm_tool = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        qyParm_tool = [[self alloc] init];
    });

    return qyParm_tool;
}


- (void)showWithDelegate:(id<NBLFileMenuToolDelegate>)delegate
{
    self.delegate = delegate;
    self.qyParm_bgWindow = [[UIWindow alloc] initWithFrame:[UIApplication sharedApplication].delegate.window.bounds];
    self.qyParm_bgWindow.autoresizingMask = UIViewAutoresizingFlexibleHeight | UIViewAutoresizingFlexibleWidth;
    [self.qyParm_bgWindow setWindowLevel:UIWindowLevelAlert];
    [self.qyParm_bgWindow setBackgroundColor:[UIColor clearColor]];
    [self.qyParm_bgWindow addSubview:self.menu];
    self.qyParm_bgWindow.userInteractionEnabled  = YES;
    UITapGestureRecognizer *gestureRecognizer = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(closeMenu:)];
    gestureRecognizer.delegate = self;
    [self.qyParm_bgWindow addGestureRecognizer:gestureRecognizer];
    [self.qyParm_bgWindow makeKeyAndVisible];
    
    self.menu.transform = CGAffineTransformMakeScale(0.3f, 0.3f);
    [UIView beginAnimations:nil context:UIGraphicsGetCurrentContext()];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
    [UIView setAnimationDuration:0.1f];
    self.menu.transform = CGAffineTransformMakeScale(1.0f, 1.0f);
    [UIView commitAnimations];
}


- (void)destoryMenu
{
    self.menu = nil;
}


- (QYCLA_NBLFileOperationMenu *)menu
{
    if (!_menu) {
        QYCLA_NBLFileOperationMenu *menu = [[QYCLA_NBLFileOperationMenu alloc] initWithFrame:CGRectMake([UIScreen mainScreen].bounds.size.width - 5 - 90, 69, 90, 90)];
        menu.delegate = self;
        _menu = menu;
    }

    return _menu;
}


- (void)closeMenuAnimation
{
    [UIView animateWithDuration:0.1f animations:^{
        self.menu.transform = CGAffineTransformMakeScale(0.3f, 0.3f);
    } completion:^(BOOL finished) {
        self.menu.transform = CGAffineTransformIdentity;
        [self.menu removeFromSuperview];
        [self.qyParm_bgWindow resignKeyWindow];
        self.qyParm_bgWindow = nil;
    }];
}


- (void)closeMenu:(UIGestureRecognizer *)gestureRecognizer
{
    if (nil == gestureRecognizer) {
        if (![NSStringFromClass([gestureRecognizer.view class]) isEqualToString:kHMD("UITableViewCellContentView")]) {

            [self closeMenuAnimation];
        }
    } else {
        [self closeMenuAnimation];
    }
}


- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch
{
    if ([NSStringFromClass([touch.view class]) isEqualToString:kHMD("UITableViewCellContentView")]) {

        return NO;
    }
    
    return YES;
}


- (void)choseOperationType:(NBLFileOperationType)type
{
    [self closeMenu:nil];
    if (self.delegate && [self.delegate respondsToSelector:@selector(choseMenuType:)]) {
        [self.delegate choseMenuType:type];
    }
}

@end
