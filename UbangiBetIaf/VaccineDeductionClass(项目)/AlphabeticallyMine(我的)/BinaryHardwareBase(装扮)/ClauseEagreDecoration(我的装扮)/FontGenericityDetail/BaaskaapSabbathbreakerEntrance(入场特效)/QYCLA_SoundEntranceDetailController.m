
#import "QYCLA_SoundEntranceDetailController.h"
#import "QYCLA_MyAvatarDecorationHeaderView.h"
#import "QYCLA_MyDetailEntrancePreviewView.h"
#import "QYCLA_EntranceDetailHeaderView.h"

@interface QYCLA_SoundEntranceDetailController ()
@end

@implementation QYCLA_SoundEntranceDetailController

- (NSString *)qyFunc_category{
    return kHMD("entrance_effects");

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
    
    self.gk_navTitle = @"入场特效";
    
    [self qyFunc_setHeader];
 
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(359), kScaleWidth(165));
    layout.minimumInteritemSpacing = 0;
    layout.minimumLineSpacing = 7;
    layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(5), 0, kScaleWidth(5), 0);
    [self.collectionView setCollectionViewLayout:layout];
}


- (void)qyFunc_setHeader {
    
    QYCLA_EntranceDetailHeaderView *qyParm_headerView = [[QYCLA_EntranceDetailHeaderView alloc] init];
    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
}


- (void)qyFunc_setHeaderDataWithDic:(NSDictionary *)dic {
    
    NSDictionary *user_avatar_frame = [dic valueForKey:kHMD("user_entrance_effects")];

             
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




        QYCLA_MyDetailEntrancePreviewView *view = [[QYCLA_MyDetailEntrancePreviewView alloc] init];
              view.frame = vc.view.bounds;
              [view qyFunc_previewWithModel:model];
              [vc.view addSubview:view];
              
              view.qyParm_oprationHandler = ^{
                  [Toast showTipsViewWithString:@"入场设置成功!"];
                  
                  [self qyFunc_getNewData];
              };
           
           view.qyParm_hideHandler = ^{
               
               [self qyFunc_deselectModel];
           };
    } else {
        QYCLA_MyDetailEntrancePreviewView *view = [[QYCLA_MyDetailEntrancePreviewView alloc] init];
        view.frame = vc.view.bounds;
        [view qyFunc_previewWithModel:model];
        [vc.view addSubview:view];
        
        view.qyParm_oprationHandler = ^{
            [self qyFunc_getNewData];
            [Toast showTipsViewWithString:@"入场特效购买成功!"];
            [QYCLA_MGJRouter openURL:qyParm_MCOBuyDecorationSuccessRouter];
        };
        
        view.qyParm_hideHandler = ^{
            
            [self qyFunc_deselectModel];
        };
    }
    
      
    
}

- (void)qyParm_cancle {

    NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
    parametes[kHMD("user_entrance_effects")] = @"0";




    
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parametes qySucHandler:^{
        [self qyFunc_getNewData];
        [QYCLA_MGJRouter openURL:qyParm_MCOBuyDecorationSuccessRouter];
    }];
    
}

- (void)didMoveToParentViewController:(UIViewController *)parent {
    [super didMoveToParentViewController:parent];
    if (parent == nil) {
        
        if (self.qyParm_avatarHandler) {
            self.qyParm_avatarHandler();
        }
    }
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat headerViewX = 0;
    CGFloat headerViewY = kNavigationBarHeight;
    CGFloat headerViewW = self.view.width - headerViewX * 2;
    CGFloat qyParm_headerViewH = kScaleWidth(200);
    self.qyParm_headerView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH);
    
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = self.qyParm_headerView.bottom + 5;
    CGFloat collectionViewW = self.view.width - collectionViewX * 2;
    CGFloat collectionViewH = self.view.height - collectionViewY;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
}

@end

