
#import "QYCLA_MountsDecorationDetailController.h"
#import "QYCLA_MyMountsDecorationHeaderView.h"
#import "QYCLA_MyDetailMountsPreviewView.h"
#import "QYCLA_MountsDecorationPreviewView.h"
@interface QYCLA_MountsDecorationDetailController ()

@end

@implementation QYCLA_MountsDecorationDetailController

- (NSString *)qyFunc_category{
    return kHMD("mount");

}

- (void)viewDidLoad {
    [super viewDidLoad];
    

    self.gk_navTitle = @"座驾";
    
    [self qyFunc_setHeader];
    
    [self.qyParm_cancleButton setTitle:@"取消座驾" forState:UIControlStateNormal];
}


- (void)qyFunc_setHeader {
    
    QYCLA_MyMountsDecorationHeaderView *qyParm_headerView = [[QYCLA_MyMountsDecorationHeaderView alloc] init];
    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    
}

- (void)qyFunc_setHeaderDataWithDic:(NSDictionary *)dic {
    
    NSDictionary *user_mount = [dic valueForKey:kHMD("user_mount")];

             
   QYCLA_MyDecorationBaseModel *qyParm_mounts = [QYCLA_MyDecorationBaseModel qyFunc_modelWithJson:user_mount];
   
   [self.qyParm_headerView qyFunc_setViewDataWithModel:qyParm_mounts];
    
    if (qyParm_mounts.ornament_id.isNotBlank && ![qyParm_mounts.ornament_id isEqualToString:@"0"]) {




        self.qyParm_cancleButton.hidden = NO;
    } else {
        self.qyParm_cancleButton.hidden = YES;
    }
}

- (void)qyFunc_previewDecorationWithModel:(QYCLA_MyDecorationDetailModel *)model {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
       
    if ([model.expire_flg isEqualToString:@"N"]) {




        
        QYCLA_MyDetailMountsPreviewView *view = [[QYCLA_MyDetailMountsPreviewView alloc] init];
           view.frame = vc.view.bounds;
           [view qyFunc_previewWithModel:model];
           [vc.view addSubview:view];
           
           view.qyParm_oprationHandler = ^{
               [Toast showTipsViewWithString:@"座驾设置成功!"];
               
               [self qyFunc_getNewData];
               
           };
        view.qyParm_hideHandler = ^{
            
            [self qyFunc_deselectModel];
        };
        
    } else {
        QYCLA_MountsDecorationPreviewView *view = [[QYCLA_MountsDecorationPreviewView alloc] init];
        view.frame = vc.view.bounds;
        [view qyFunc_previewWithModel:model];
        [vc.view addSubview:view];
        
        view.qyParm_oprationHandler = ^{
            [self qyFunc_getNewData];
            [Toast showTipsViewWithString:@"座驾购买成功!"];
        };
        
        view.qyParm_hideHandler = ^{
            
            [self qyFunc_deselectModel];
        };
        
    }
    
       
    
}

- (void)qyParm_cancle {
    
    NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
    parametes[kHMD("user_mount")] = @"0";




    
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parametes qySucHandler:^{
        
        [self qyFunc_getNewData];
    }];
    
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat headerViewX = 0;
    CGFloat headerViewY = kNavigationBarHeight;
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
