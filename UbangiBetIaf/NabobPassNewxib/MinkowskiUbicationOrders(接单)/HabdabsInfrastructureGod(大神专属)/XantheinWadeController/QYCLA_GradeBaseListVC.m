
#import "QYCLA_GradeBaseListVC.h"
#import "QYCLA_BaseGradeHeaderView.h"
#import "QYCLA_BaseGradeFoodView.h"
#import "QYCLA_SkillModel.h"

#import "QYCLA_RuleBaseView.h"
#import "LEEAlert.h"

@interface QYCLA_GradeBaseListVC ()

@property (strong, nonatomic) QYCLA_BaseGradeHeaderView *headerView;

@property (strong, nonatomic) QYCLA_BaseGradeFoodView *foodView;

@end

@implementation QYCLA_GradeBaseListVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self initDataSource];
}

- (void)initDataSource {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/getLevelPrivilege") pamameters:@{kHMD("level"):_headerModel.technician_level_level} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSArray *list = responseObject[@"d"][@"list"];



        
        [self.dataSource addObjectsFromArray:[NSArray yy_modelArrayWithClass:[XZTechnicianUserLevelModel class] json:list.yy_modelToJSONString]];
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            self.foodView.data = self.dataSource;
            self.tableView.tableFooterView = self.foodView;
        });
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

- (void)setupUI {
    [super setupUI];
    
    self.tableView.tableHeaderView = self.headerView;
    
    [self foodView];
}


- (QYCLA_BaseGradeHeaderView *)headerView {
    if (!_headerView) {
        _headerView = [[QYCLA_BaseGradeHeaderView alloc] init];
        _headerView.data = self.datas;
        _headerView.model = self.headerModel;
        
        _headerView.cilkAction = ^{
            QYCLA_RuleBaseView *view = [[QYCLA_RuleBaseView alloc] init];
            view.qyParm_tipLab.text = @"如何升级";
            view.qyParm_titleLab.text =@"每完成一笔订单可获得经验分数\n每获得一个好评可获得经验分数";
            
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
    return _headerView;
}

- (QYCLA_BaseGradeFoodView *)foodView {
    if (!_foodView) {
        _foodView = [[QYCLA_BaseGradeFoodView alloc] init];
    }
    return _foodView;
}

- (UIView *)listView{
    return self.view;
}


@end
