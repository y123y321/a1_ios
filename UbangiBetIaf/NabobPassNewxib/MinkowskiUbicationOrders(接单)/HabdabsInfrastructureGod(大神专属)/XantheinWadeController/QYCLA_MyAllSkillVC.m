
#import "QYCLA_MyAllSkillVC.h"
#import "QYCLA_NewDataView.h"


@interface QYCLA_MyAllSkillVC ()

@property (strong, nonatomic) QYCLA_NewDataView *dataView;

@end

@implementation QYCLA_MyAllSkillVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"技能管理";

}

- (void)setupUI {
    [super setupUI];
    
    [self.view addSubview:self.dataView];

    [self.dataView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.bottom.left.right.equalTo(self.view);
    }];
}


- (QYCLA_NewDataView *)dataView {
    if (!_dataView) {
        _dataView = [[QYCLA_NewDataView alloc] init];
    }
    return _dataView;
}

@end
