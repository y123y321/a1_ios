
#import "QYCLA_BubbleDecorationController.h"
#import "QYCLA_BubbleDecorationPreviewView.h"
@interface QYCLA_BubbleDecorationController ()

@end

@implementation QYCLA_BubbleDecorationController

- (NSString *)qyFunc_category {
    return kHMD("bubble");

}

- (void)viewDidLoad {
    [super viewDidLoad];
}
- (void)qyFunc_previewDecorationWithModel:(QYCLA_DecorationBaseModel *)model {
    
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_BubbleDecorationPreviewView *view = [[QYCLA_BubbleDecorationPreviewView alloc] init];
    view.frame = vc.view.bounds;
    [view qyFunc_previewWithModel:model];
    [vc.view addSubview:view];
    
    view.qyParm_oprationHandler = ^{
        [Toast showTipsViewWithString:@"气泡购买成功!"];
    };
    
    view.qyParm_hideHandler = ^{
        
        [self qyFunc_deselectModel];
    };
    
}

@end
