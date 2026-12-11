
#import "QYCLA_AboutUsController.h"
#import "QYCLA_AboutUsModel.h"
#import "QYCLA_AboutUsHeaderView.h"
#import "LEEAlert.h"
#import "QYCLA_JPSuspensionEntrance.h"

@interface QYCLA_AboutUsController ()
@property (nonatomic, strong) QYCLA_AboutUsModel *model;
@property (nonatomic, weak) QYCLA_AboutUsHeaderView *qyParm_headerView;
@property (nonatomic, weak) UILabel *qyParm_copyrightLabel;
@end

@implementation QYCLA_AboutUsController



- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat headerViewX = 0;
    CGFloat headerViewY = kNavigationBarHeight;
    CGFloat headerViewW = self.tableView.width - headerViewX * 2;
    CGFloat qyParm_headerViewH = kScaleWidth(260);
    
    if (self.model.qrcode_image.isNotBlank) {
        qyParm_headerViewH = kScaleWidth(320);
    }
    self.qyParm_headerView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH);
    self.tableView.tableHeaderView = self.qyParm_headerView;
    
    
    if (self.qyParm_copyrightLabel.text.isNotBlank) {
        CGFloat copyrightLabelX = kScaleWidth(15);
        CGFloat copyrightLabelW = self.tableView.width - copyrightLabelX * 2;
        CGFloat copyrightLabelH = [self.qyParm_copyrightLabel.text qyFunc_sizeWithFont:self.qyParm_copyrightLabel.font maxW:copyrightLabelW].height + kScaleWidth(40);
        CGFloat copyrightLabelY = self.view.height - copyrightLabelH;
        self.qyParm_copyrightLabel.frame = CGRectMake(copyrightLabelX, copyrightLabelY, copyrightLabelW, copyrightLabelH);
        
        self.tableView.contentInset = UIEdgeInsetsMake(0, 0, copyrightLabelH, 0);
        
    } else {
        self.qyParm_copyrightLabel.frame = CGRectZero;
    }
    
    
    
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    self.model = [[QYCLA_AboutUsModel alloc] init];
    
    self.gk_navTitle = @"关于我们";
    
    [self qyFunc_getData];


}




- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.tableView.backgroundColor = kColor(0xffffff);
    
    QYCLA_AboutUsHeaderView *qyParm_headerView = [[QYCLA_AboutUsHeaderView alloc] init];
    qyParm_headerView.userInteractionEnabled = YES;
    UIRotationGestureRecognizer *qyParm_rotation =[[UIRotationGestureRecognizer alloc]initWithTarget:self action:@selector(rotationAction:)];
    [qyParm_headerView addGestureRecognizer:qyParm_rotation];
    self.tableView.tableHeaderView = qyParm_headerView;
    self.qyParm_headerView = qyParm_headerView;
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
    UILabel *qyParm_copyrightLabel = [[UILabel alloc] init];
    qyParm_copyrightLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_copyrightLabel.font = kGlobelRegularFont(11);
    qyParm_copyrightLabel.textColor = kTitleColor999;
    qyParm_copyrightLabel.numberOfLines = 0;
    [self.view addSubview:qyParm_copyrightLabel];
    self.qyParm_copyrightLabel = qyParm_copyrightLabel;
}

- (void)rotationAction:(UIRotationGestureRecognizer *)rote {
    NSString *string = [NSString stringWithFormat:@"小可爱的您的ID：%@ 手机号：%@ 当前的房间id:%@",[QYCLA_UserDefaults qyFunc_getUserModel].user_id,[QYCLA_UserDefaults qyFunc_getUserModel].user_phone,JPSEInstance.qyParm_currentSuspensionId];
    [QYCLA_YZEGlobalTool qyFunc_showTitle1:@"" content:string btnTitle:@"知道了" rightAction:^{
    }];

}

- (void)qyFunc_getData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("app/basic/aboutUs") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];
        self.model = [QYCLA_AboutUsModel qyFunc_modelWithJson:data];
        
        [self qyFunc_setUpItems];
        [self.qyParm_headerView qyFunc_setViewDataWithModel:self.model];
        self.qyParm_copyrightLabel.text = [NSString stringWithFormat:@"%@\n%@", self.model.copyright_first, self.model.copyright_second];
        [self viewDidLayoutSubviews];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)qyFunc_setUpItems {
    [super qyFunc_setUpItems];
    
    [self.dataSourceArray removeAllObjects];
    
    MJWeakSelf;
    QYCLA_SettingBaseModel *surroundings = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"平台相关协议" showArrow:true];
    QYCLA_SettingBaseLayout *surroundingsLayout = [[QYCLA_SettingBaseLayout alloc] init];
    [surroundingsLayout qyFunc_setLayoutWithModel:surroundings];
    surroundings.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        [weakSelf openAgreementList];
    };
    
    
    BOOL qyParm_isDev = [YZEJPushEnvironment isEqualToString:@"dev"] ? YES : NO;
    QYCLA_SettingBaseModel *surroundings1 = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"切换环境" showArrow:NO];
    surroundings1.detail = qyParm_isDev ? @"当前测试服" : @"当前正式服";
    QYCLA_SettingBaseLayout *changgeLayout = [[QYCLA_SettingBaseLayout alloc] init];
    [changgeLayout qyFunc_setLayoutWithModel:surroundings1];
    surroundings1.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        [weakSelf ChangeSurroundings];
    };
    
    QYCLA_SectionModel *section = [[QYCLA_SectionModel alloc] init];
#ifdef DEBUG // 处于开发阶段
    section.items = @[surroundingsLayout,changgeLayout];
#else // 处于发布阶段
    section.items = @[surroundingsLayout];
#endif
    
    [self.dataSourceArray addObject:section];
    
    [self.tableView reloadData];
    
}

- (void)openAgreementList {
    NSString *url = [QYCLA_UserDefaults qyFunc_getUserModel].agreement_url;
    if ([self openAgreementListURL:url]) return;

    __weak typeof(self) weakSelf = self;
    [QYCLA_CommonRequestManager qyFunc_getSelfUserInfoWithSuccessHandler:^{
        NSString *freshURL = [QYCLA_UserDefaults qyFunc_getUserModel].agreement_url;
        if (![weakSelf openAgreementListURL:freshURL] && weakSelf.view.window) {
            [Toast showTipsViewWithString:@"暂时无法打开平台协议"];
        }
    }];
}

- (BOOL)openAgreementListURL:(NSString *)url {
    if (!url.length || !self.view.window) return NO;
    NSURLComponents *directory = [NSURLComponents componentsWithString:url];
    NSURLComponents *api = [NSURLComponents componentsWithString:YZEApiUrl ?: @""];
    BOOL https = [api.scheme.lowercaseString isEqualToString:@"https"];
    BOOL local = [YZEJPushEnvironment isEqualToString:@"dev"] &&
                 [api.scheme.lowercaseString isEqualToString:@"http"] &&
                 [api.host.lowercaseString isEqualToString:@"a1api.localhost"];
    NSInteger defaultPort = https ? 443 : 80;
    NSInteger directoryPort = directory.port ? directory.port.integerValue : defaultPort;
    NSInteger apiPort = api.port ? api.port.integerValue : defaultPort;
    NSURLQueryItem *appID = directory.queryItems.firstObject;
    if ((!https && !local) || ![directory.scheme.lowercaseString isEqualToString:api.scheme.lowercaseString] ||
        ![directory.host.lowercaseString isEqualToString:api.host.lowercaseString] || directoryPort != apiPort ||
        ![directory.path isEqualToString:@"/index/agreementList"] || directory.user || directory.password ||
        directory.fragment || directory.queryItems.count != 1 || ![appID.name isEqualToString:@"id"] ||
        appID.value.integerValue <= 0) return NO;

    [QYCLA_YZEGlobalTool qyFunc_pushWebVC:url];
    return YES;
}

- (void)ChangeSurroundings {
    
    BOOL qyParm_isDev = [YZEJPushEnvironment isEqualToString:@"dev"] ? YES : NO;
    NSString *dev;
    if (qyParm_isDev) {
        [[NSUserDefaults standardUserDefaults] setObject:@"product" forKey:@"YZEJPushEnvironment"];
        dev = @"正式服";
    } else {
        [[NSUserDefaults standardUserDefaults] setObject:@"dev" forKey:@"YZEJPushEnvironment"];
        dev = @"测试服";
    }
    [self qyFunc_setUpItems];
    LEEAlert.alert.config.LeeContent(kstrForMat(@"请确认您下次的环境是\n", dev))
    .LeeAction (@"确认", ^{
        exit(1);
    })
    .LeeShow();
}



@end

