
#import "QYCLA_XZMyUserProfileVC.h"
#import "QYCLA_XZMyUserProfileHeaderView.h"
#import "QYCLA_XZMyUserPreView.h"

@interface QYCLA_XZMyUserProfileVC ()

@end

@implementation QYCLA_XZMyUserProfileVC

- (NSString *)qyFunc_category{
    return kHMD("profile_effects");

}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.maxImagesCount = 1;
    self.allowPickingVideo= NO;
    self.allowPickingGif = NO;
    self.allowCrop = YES;
    self.allowTakePicture = YES;
    
    CGFloat cropW = kWidth;
    CGFloat cropH = kWidth;
    CGFloat cropX = (self.view.width - cropW) * 0.5;
    CGFloat cropY = (self.view.height - cropH) * 0.5;
    self.cropRect = CGRectMake(cropX, cropY, cropW, cropH);
    
    self.gk_navTitle = @"主页特效";
    
    [self qyFunc_setHeader];
}


- (void)qyFunc_setHeader {
    
    QYCLA_XZMyUserProfileHeaderView *qyParm_headerView = [[QYCLA_XZMyUserProfileHeaderView alloc] init];
    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    
}



- (void)qyFunc_setHeaderDataWithDic:(NSDictionary *)dic {
    
    NSDictionary *user_avatar_frame = [dic valueForKey:kHMD("user_profile_effects")];

    
    QYCLA_MyDecorationBaseModel *avatar = [QYCLA_MyDecorationBaseModel qyFunc_modelWithJson:user_avatar_frame];
    
    [self.qyParm_headerView qyFunc_setViewDataWithModel:avatar];
    
    if (avatar.ornament_id.isNotBlank && ![avatar.ornament_id isEqualToString:@"0"]) {




        self.qyParm_cancleButton.hidden = NO;
    } else {
        self.qyParm_cancleButton.hidden = YES;
    }
}

- (void)qyFunc_previewDecorationWithModel:(QYCLA_MyDecorationDetailModel *)model {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    if ([model.expire_flg isEqualToString:@"N"]) {




        QYCLA_XZMyUserPreView *view = [[QYCLA_XZMyUserPreView alloc] init];
        view.frame = vc.view.bounds;
        [view qyFunc_previewWithModel:model withCategory:@""];




        [vc.view addSubview:view];
        
        view.qyParm_oprationHandler = ^{
            [Toast showTipsViewWithString:@"主页特效设置成功!"];
            
            [self qyFunc_getNewData];
        };
        
        view.qyParm_hideHandler = ^{
            
            [self qyFunc_deselectModel];
        };
    } else {
        
        
        QYCLA_XZHomePagePreView *view = [[QYCLA_XZHomePagePreView alloc] init];
        view.frame = self.view.bounds;
        [view qyFunc_previewWithModel:model withCategory:@""];




        [self.view addSubview:view];
        
        view.qyParm_oprationHandler = ^{
            [Toast showTipsViewWithString:@"主页特效购买成功!"];
            [self qyFunc_getNewData];
        };
        
        view.qyParm_hideHandler = ^{
            [self qyFunc_deselectModel];
        };
        
    }
}

- (void)qyParm_cancle {
    
    NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
    parametes[kHMD("user_profile_effects")] = @"0";




    
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parametes qySucHandler:^{
        [self qyFunc_getNewData];
    }];
}

- (void)didMoveToParentViewController:(UIViewController *)parent {
    [super didMoveToParentViewController:parent];
    if (parent == nil) {
        
    }
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat templeY = kNavigationBarHeight;
    
    
    
    CGFloat headerViewX = 0;
    CGFloat headerViewY = templeY;
    CGFloat headerViewW = self.view.width - headerViewX * 2;
    CGFloat qyParm_headerViewH = kScaleWidth(200);
    self.qyParm_headerView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH);
    
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = self.qyParm_headerView.bottom;
    CGFloat collectionViewW = self.view.width - collectionViewX * 2;
    CGFloat collectionViewH = self.view.height - collectionViewY;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
}

@end
