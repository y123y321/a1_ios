
#import "QYCLA_UserCertificationController.h"
#import "QYCLA_FillInCertificationInfoView.h"
#import "QYCLA_UserCertificationModel.h"
#import "QYCLA_UserCertificationStatusView.h"
@interface QYCLA_UserCertificationController ()<YZEFillInCertificationInfoViewDelegate>
@property (nonatomic, weak) QYCLA_FillInCertificationInfoView *qyParm_fillInfoView;
@property (nonatomic, weak) QYCLA_UserCertificationStatusView *qyParm_statusView;

@end

@implementation QYCLA_UserCertificationController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    
    if (self.isHidden){
        self.gk_navigationBar.hidden = true;
    }else{
        self.gk_navTitle = @"实名认证";
        self.gk_navigationBar.hidden = false;

    }
    
    self.view.backgroundColor = kColor(0xffffff);
    self.maxImagesCount = 1;
    self.needShowHud = YES;
    
    if ([QYCLA_UserDefaults qyFunc_getUserModel].certificationType != YZEUserCertificationNotSubmit) {
        [self qyFunc_getData];
    }
    [self qyFunc_setUpView];
    
}

- (void)qyFunc_setUpView {
    
  
    QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    if (qyParm_userModel.certificationType == YZEUserCertificationNotSubmit || qyParm_userModel.certificationType == YZEUserCertificationRefuse) {
        
        QYCLA_FillInCertificationInfoView *qyParm_fillInfoView = [[QYCLA_FillInCertificationInfoView alloc] init];
        qyParm_fillInfoView.delegate = self;
        [self.view addSubview:qyParm_fillInfoView];
        
        [qyParm_fillInfoView mas_makeConstraints:^(MASConstraintMaker *make) {
            if (self.isHidden){
                make.top.equalTo(self.view);
            }else{
                make.top.mas_equalTo(kNavigationBarHeight);
            }
            make.left.right.bottom.equalTo(self.view);
        }];
        self.qyParm_fillInfoView = qyParm_fillInfoView;
        self.qyParm_fillInfoView.qyParm_isPlay = true;
    }
    
    if ([QYCLA_UserDefaults qyFunc_getUserModel].certificationType != YZEUserCertificationNotSubmit) {
        self.qyParm_statusView.hidden = NO;
   
    }
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/certification") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *data = [responseObject valueForKey:@"d"];
        QYCLA_UserCertificationModel *qyParm_certificationModel = [QYCLA_UserCertificationModel qyFunc_modelWithJson:data];
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.user_certification_flg = qyParm_certificationModel.user_certification_flg;
        
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
 
        [self.qyParm_statusView qyFunc_setViewDataWithModel:qyParm_certificationModel];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)qyParm_fillInfoView:(QYCLA_FillInCertificationInfoView *)qyParm_fillInfoView didSubmitSuccessWithModel:(QYCLA_UserCertificationModel *)qyParm_certificationModel{
    
    
    self.qyParm_statusView.hidden = NO;
    [self.qyParm_statusView qyFunc_setViewDataWithModel:qyParm_certificationModel];
}


- (void)didMoveToParentViewController:(UIViewController *)parent {
    
    if (parent == nil) {
        if (self.qyParm_updateHandler) {
            self.qyParm_updateHandler();
        }
    }
    
}

- (QYCLA_UserCertificationStatusView *)qyParm_statusView {
    
    if (!_qyParm_statusView) {
        QYCLA_UserCertificationStatusView *qyParm_statusView = [[QYCLA_UserCertificationStatusView alloc] init];
        qyParm_statusView.hidden = YES;
        [self.view addSubview:qyParm_statusView];
        _qyParm_statusView = qyParm_statusView;
        [qyParm_statusView mas_makeConstraints:^(MASConstraintMaker *make) {
            if (self.isHidden){
                make.top.equalTo(self.view);
            }else{
                make.top.mas_equalTo(kNavigationBarHeight);
            }
            make.left.right.bottom.equalTo(self.view);
        }];
 
    }
    return _qyParm_statusView;
}




@end
