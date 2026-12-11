
#import "QYCLA_LevelListVC.h"
#import "QYCLA_LevelBaseBottomView.h"
#import "QYCLA_BaseGradeHeaderView.h"
#import "QYCLA_LevelBaseModel.h"
#import "QYCLA_RuleBaseView.h"
#import "LEEAlert.h"

@interface QYCLA_LevelListVC ()

@property (strong, nonatomic) QYCLA_BaseGradeHeaderView *qyParm_headerView;

@property (strong, nonatomic) QYCLA_LevelBaseBottomView *bottomView;

@end

@implementation QYCLA_LevelListVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self initDataSource];
}

- (void)setupUI {
    [super setupUI];
    
    self.tableView.tableFooterView = self.bottomView;
    self.tableView.tableHeaderView = self.qyParm_headerView;
    
    self.tableView.mj_header = nil;
}

- (void)initDataSource {
    
    NSString *url = @"";



    if (self.type == XZGradeLevelTypeCharm) {
        url = kHMD("user/profile/charmLevel");

    } else if (self.type == XZGradeLevelTypeRich) {
        url = kHMD("user/profile/richLevel");

    }
    
    [[RequestManager shareInstance]qyFunc_requestWithPath:url pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        QYCLA_LevelBaseModel *qyParm_baseModel = [QYCLA_LevelBaseModel qyFunc_modelWithJson:data];
        
        [self.qyParm_headerView qyFunc_setViewDataWithModel:qyParm_baseModel type:self.type];
        
        self.bottomView.model = qyParm_baseModel;
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
    
}

- (QYCLA_LevelBaseBottomView *)bottomView {
    if (!_bottomView) {
        _bottomView = [[QYCLA_LevelBaseBottomView alloc] initWithType:self.type];
    }
    return _bottomView;
}

- (QYCLA_BaseGradeHeaderView *)qyParm_headerView {
    if (!_qyParm_headerView) {
        MJWeakSelf;
        _qyParm_headerView = [[QYCLA_BaseGradeHeaderView alloc] init];
        _qyParm_headerView.cilkAction = ^{
            QYCLA_RuleBaseView *view = [[QYCLA_RuleBaseView alloc] init];
            view.qyParm_titleLab.text = weakSelf.type == XZGradeLevelTypeCharm ? [NSString stringWithFormat:@"一个%@=100魅力值\n1积分礼物=0点财富值",kDotName] : [NSString stringWithFormat:@"1个%@=1点财富值\n1个%@=100点财富值",kCoinName,kCoinNameTechnician];
        
            
            [LEEAlert alert]
            .config
            .LeeBackGroundColor([UIColor clearColor])
            .LeeHeaderColor([UIColor clearColor])
            .LeeCustomView(view)
            .LeeMaxWidth(view.width)
            .LeeClickBackgroundClose(true)
            .LeeShow();
        };
    }
    return _qyParm_headerView;
}


- (UIView *)listView{
    return self.view;
}



@end

