
#import "QYCLA_LevelBaseController.h"
#import "QYCLA_LevelBaseModel.h"
#import "QYCLA_CharmLevelController.h"
#import "QYCLA_RichLevelController.h"
@interface QYCLA_LevelBaseController ()
@property (nonatomic, weak) UILabel *qyParm_moreLabel;
@end

@implementation QYCLA_LevelBaseController

- (NSString *)qyFunc_levelPath {
    return @"";

}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    self.automaticallyAdjustsScrollViewInsets = NO;
    

    [self qyFunc_setNavigationBar];
    
    [self qyFunc_setUpView];
    
    [self qyFunc_getData];
}

- (void)qyFunc_setNavigationBar {
    
 
    UIBarButtonItem *recordItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_levelDescription) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"等级说明"];
    self.gk_navRightBarButtonItem = recordItem;
    
}

- (void)qyFunc_setUpView {
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.bounces = NO;
    [scrollView qyFunc_contentInsetAdjustmentBehavior];
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;

    
    UILabel *qyParm_moreLabel = [[UILabel alloc] init];
    qyParm_moreLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_moreLabel.font = kGlobelRegularFont(12);
    qyParm_moreLabel.textColor = kTitleColor999;
    qyParm_moreLabel.text = @"更多特权敬请期待…";
    [scrollView addSubview:qyParm_moreLabel];
    self.qyParm_moreLabel = qyParm_moreLabel;
    
}

- (void)qyFunc_getData {
    
    [[RequestManager shareInstance]qyFunc_requestWithPath:[self qyFunc_levelPath] pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        QYCLA_LevelBaseModel *qyParm_baseModel = [QYCLA_LevelBaseModel qyFunc_modelWithJson:data];
        
        [self.qyParm_headerView qyFunc_setViewDataWithModel:qyParm_baseModel];
        
        [self.qyParm_upgradeView qyFunc_scale:qyParm_baseModel.to_exp scoreScale:[NSString stringWithFormat:kHMD("%ld"),(long)qyParm_baseModel.technician_coin_to_exp]];


        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
    
}


- (void)qyFunc_levelDescription {
    
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    self.scrollView.frame = self.view.bounds;
    
    CGFloat headerViewX = 0;
    CGFloat headerViewY = 0;
    CGFloat headerViewW = self.scrollView.width - headerViewX * 2;
    CGFloat qyParm_headerViewH = kScaleWidth(224);
    self.qyParm_headerView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH);
    
    
    CGFloat privilegeViewX = headerViewX;
    CGFloat privilegeViewY = self.qyParm_headerView.bottom;
    CGFloat privilegeViewW = headerViewW;
    CGFloat privilegeViewH = kScaleWidth(191);
    self.qyParm_privilegeView.frame = CGRectMake(privilegeViewX, privilegeViewY, privilegeViewW, privilegeViewH);
    
    
    CGFloat upgradeViewX = headerViewX;
    CGFloat upgradeViewY = self.qyParm_privilegeView.bottom;
    CGFloat upgradeViewW = headerViewW;
    CGFloat upgradeViewH = kScaleWidth(200);
    self.qyParm_upgradeView.frame = CGRectMake(upgradeViewX, upgradeViewY, upgradeViewW, upgradeViewH);
    
    
    CGFloat moreLabelX = headerViewX;
    CGFloat moreLabelY = self.qyParm_upgradeView.bottom + kScaleWidth(30);
    CGFloat moreLabelW = headerViewW;
    CGFloat moreLabelH = kScaleWidth(14);
    self.qyParm_moreLabel.frame = CGRectMake(moreLabelX, moreLabelY, moreLabelW, moreLabelH);
    
    
    self.scrollView.contentSize = CGSizeMake(0, MAX(self.qyParm_moreLabel.bottom + kSafeAreaBottomHeight + kScaleWidth(18), self.view.height));
}


@end
