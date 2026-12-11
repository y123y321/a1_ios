
#import "QYCLA_AvatarDecorationDetailController.h"
#import "QYCLA_MyAvatarDecorationHeaderView.h"
#import "QYCLA_MyDetailAvatarPreviewView.h"
#import "QYCLA_AvatarDecorationPreviewView.h"
@interface QYCLA_AvatarDecorationDetailController ()
@property (nonatomic, weak) UILabel *qyParm_statusLabel;
@end

@implementation QYCLA_AvatarDecorationDetailController

- (NSString *)qyFunc_category{
    return kHMD("avatar_frame");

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
    
    self.gk_navTitle = @"头像";
    
    [self qyFunc_setHeader];
    
    [self qyFunc_getStstus];
}


- (void)qyFunc_setHeader {
    
    QYCLA_MyAvatarDecorationHeaderView *qyParm_headerView = [[QYCLA_MyAvatarDecorationHeaderView alloc] init];
    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    
    kWeakObj(self);
    qyParm_headerView.qyParm_updateAvatarHandler = ^{
        kStrongObj(self);
        [self qyFunc_getStstus];
    };
    
    UILabel *qyParm_statusLabel = [[UILabel alloc] init];
    qyParm_statusLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_statusLabel.hidden = YES;
    qyParm_statusLabel.textColor = kColor(0xffffff);
    qyParm_statusLabel.font = kGlobelRegularFont(12);
    [self.view addSubview:qyParm_statusLabel];
    self.qyParm_statusLabel = qyParm_statusLabel;
}

- (void)qyFunc_getStstus{
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/avatarCertification") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSString *certification_url = [data valueForKey:kHMD("certification_url")];

        
        NSString *qyParm_check_flg = [data valueForKey:kHMD("check_flg")];

        
        NSString *check_remark = [data valueForKey:kHMD("check_remark")];


        QYCLA_MyAvatarDecorationHeaderView *header = (QYCLA_MyAvatarDecorationHeaderView *)self.qyParm_headerView;
        
        [header.qyParm_avatarImageView qyFunc_setImageWithUrl:certification_url];
        
        if ([qyParm_check_flg isEqualToString:@"C"]) {



            self.qyParm_statusLabel.backgroundColor = kColor(0x3EDEFE);
            
            self.qyParm_statusLabel.hidden = NO;
       
            self.qyParm_statusLabel.text = @"头像审核中..";
            
        } else if ([qyParm_check_flg isEqualToString:@"N"]) {



            self.qyParm_statusLabel.backgroundColor = kColor(0xFF7878);
            
            self.qyParm_statusLabel.text = check_remark;
            
            self.qyParm_statusLabel.hidden = NO;
    
        } else if ([qyParm_check_flg isEqualToString:@"Y"]) {



            
            self.qyParm_statusLabel.hidden = YES;
           
        }
        
        [self.view setNeedsLayout];
        [self.view layoutIfNeeded];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)qyFunc_setHeaderDataWithDic:(NSDictionary *)dic {
    
    NSDictionary *user_avatar_frame = [dic valueForKey:kHMD("user_avatar_frame")];

             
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




        QYCLA_MyDetailAvatarPreviewView *view = [[QYCLA_MyDetailAvatarPreviewView alloc] init];
              view.frame = vc.view.bounds;
              [view qyFunc_previewWithModel:model];
              [vc.view addSubview:view];
              
              view.qyParm_oprationHandler = ^{
                  [Toast showTipsViewWithString:@"头饰设置成功!"];
                  
                  [self qyFunc_getNewData];
              };
           
           view.qyParm_hideHandler = ^{
               
               [self qyFunc_deselectModel];
           };
    } else {
        QYCLA_AvatarDecorationPreviewView *view = [[QYCLA_AvatarDecorationPreviewView alloc] init];
        view.frame = vc.view.bounds;
        [view qyFunc_previewWithModel:model :@""];




        [vc.view addSubview:view];
        
        view.qyParm_oprationHandler = ^{
            [self qyFunc_getNewData];
            [Toast showTipsViewWithString:@"头饰购买成功!"];
        };
        
        view.qyParm_hideHandler = ^{
            
            [self qyFunc_deselectModel];
        };
    }
    
      
    
}

- (void)qyParm_cancle {
    
    NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
    parametes[kHMD("user_avatar_frame")] = @"0";




    
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parametes qySucHandler:^{
        [self qyFunc_getNewData];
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
    
    CGFloat templeY = 0;
    if (self.qyParm_statusLabel.hidden == YES) {
        self.qyParm_statusLabel.frame = CGRectZero;
        templeY = kNavigationBarHeight;
    } else {
        CGFloat statusLabelX = 0;
        CGFloat statusLabelY = kNavigationBarHeight;
        CGFloat statusLabelW = self.view.width - statusLabelX * 2;
        CGFloat statusLabelH = kScaleWidth(30);
        self.qyParm_statusLabel.frame = CGRectMake(statusLabelX, statusLabelY, statusLabelW, statusLabelH);
        
        templeY = self.qyParm_statusLabel.bottom + kScaleWidth(5);
    }
    
    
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
