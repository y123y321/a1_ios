
#import "QYCLA_MountsDecorationController.h"
#import "QYCLA_MountsDecorationPreviewView.h"
@interface QYCLA_MountsDecorationController ()

@end

@implementation QYCLA_MountsDecorationController

- (NSString *)qyFunc_category {
    return kHMD("mount");

}

- (void)viewDidLoad {
    [super viewDidLoad];
}

- (void)qyFunc_previewDecorationWithModel:(QYCLA_DecorationBaseModel *)model {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_MountsDecorationPreviewView *view = [[QYCLA_MountsDecorationPreviewView alloc] init];
    view.frame = vc.view.bounds;
    [view qyFunc_previewWithModel:model];
    [vc.view addSubview:view];
    
    view.qyParm_oprationHandler = ^{
        [Toast showTipsViewWithString:@"座驾购买成功!"];
    };
    
    view.qyParm_hideHandler = ^{
        
        [self qyFunc_deselectModel];
    };
}
@end
