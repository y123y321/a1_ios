
#import "QYCLA_BubbleDecorationDetailController.h"
#import "QYCLA_MyBubbleDecorationHeaderView.h"
#import "QYCLA_MyDetailBubblePreviewView.h"
#import "QYCLA_BubbleDecorationPreviewView.h"
@interface QYCLA_BubbleDecorationDetailController ()

@end

@implementation QYCLA_BubbleDecorationDetailController


- (NSString *)qyFunc_category{
    return kHMD("bubble");

}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.gk_navTitle = @"气泡";
    
    [self qyFunc_setHeader];
}


- (void)qyFunc_setHeader {
    
    QYCLA_MyBubbleDecorationHeaderView *qyParm_headerView = [[QYCLA_MyBubbleDecorationHeaderView alloc] init];
    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    
}

- (void)qyFunc_setHeaderDataWithDic:(NSDictionary *)dic {
    
    NSDictionary *user_bubble = [dic valueForKey:kHMD("user_bubble")];

             
   QYCLA_MyDecorationBaseModel *qyParm_bubble = [QYCLA_MyDecorationBaseModel qyFunc_modelWithJson:user_bubble];
   
   [self.qyParm_headerView qyFunc_setViewDataWithModel:qyParm_bubble];
    
    if (qyParm_bubble.ornament_id.isNotBlank && ![qyParm_bubble.ornament_id isEqualToString:@"0"]) {




        self.qyParm_cancleButton.hidden = NO;
    } else {
        self.qyParm_cancleButton.hidden = YES;
    }
}

- (void)qyFunc_previewDecorationWithModel:(QYCLA_MyDecorationDetailModel *)model {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
       
    if ([model.expire_flg isEqualToString:@"N"]) {




         QYCLA_MyDetailBubblePreviewView *view = [[QYCLA_MyDetailBubblePreviewView alloc] init];
              view.frame = vc.view.bounds;
              [view qyFunc_previewWithModel:model];
              [vc.view addSubview:view];
              
              view.qyParm_oprationHandler = ^{
                  [Toast showTipsViewWithString:@"气泡设置成功!"];
                  [self qyFunc_getNewData];
              };
           
           view.qyParm_hideHandler = ^{
               
               [self qyFunc_deselectModel];
           };
    } else {
        QYCLA_BubbleDecorationPreviewView *view = [[QYCLA_BubbleDecorationPreviewView alloc] init];
           view.frame = vc.view.bounds;
           [view qyFunc_previewWithModel:model];
           [vc.view addSubview:view];
           
           view.qyParm_oprationHandler = ^{
               [self qyFunc_getNewData];
               [Toast showTipsViewWithString:@"气泡购买成功!"];
           };
           
           view.qyParm_hideHandler = ^{
               
               [self qyFunc_deselectModel];
           };
    }
    
      
    
}
- (void)qyParm_cancle {
    
    NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
    parametes[kHMD("user_bubble")] = @"0";




    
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
