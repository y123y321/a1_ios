
#import "QYCLA_AvatarDecorationController.h"
#import "QYCLA_AvatarDecorationPreviewView.h"
@interface QYCLA_AvatarDecorationController ()

@end

@implementation QYCLA_AvatarDecorationController

- (NSString *)qyFunc_category {
    return kHMD("avatar_frame");

}

- (void)viewDidLoad {
    [super viewDidLoad];
}



- (void)qyFunc_previewDecorationWithModel:(QYCLA_DecorationBaseModel *)model {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_AvatarDecorationPreviewView *view = [[QYCLA_AvatarDecorationPreviewView alloc] init];
    view.frame = vc.view.bounds;
    [view qyFunc_previewWithModel:model :@""];




    [vc.view addSubview:view];
    
    view.qyParm_oprationHandler = ^{
        [Toast showTipsViewWithString:@"头饰购买成功!"];
    };
    
    view.qyParm_hideHandler = ^{
        
        [self qyFunc_deselectModel];
    };
}

@end
