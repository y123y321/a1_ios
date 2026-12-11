
#import "QYCLA_XZHomePageMoreListVC.h"
#import "QYCLA_XZHomePagePreView.h"

@interface QYCLA_XZHomePageMoreListVC ()

@end

@implementation QYCLA_XZHomePageMoreListVC

- (NSString *)qyFunc_category {
    return kHMD("profile_effects");

}

- (void)viewDidLoad {
    [super viewDidLoad];
}



- (void)qyFunc_previewDecorationWithModel:(QYCLA_DecorationBaseModel *)model {
    
    
    QYCLA_XZHomePagePreView *view = [[QYCLA_XZHomePagePreView alloc] init];
    view.frame = self.view.bounds;
    [view qyFunc_previewWithModel:model withCategory:@""];




    [self.view addSubview:view];
    
    view.qyParm_oprationHandler = ^{
        [Toast showTipsViewWithString:@"主页特效购买成功!"];
    };
    
    view.qyParm_hideHandler = ^{
        [self qyFunc_deselectModel];
    };
}


@end
