
#import "KIKIBaseVC.h"

@interface KIKIBaseVC ()

@end

@implementation KIKIBaseVC

- (instancetype)initTableView {
    if (self == [super init]) {
        [self tableView];
        
    }
    return self;
}



- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setupUI];
    
    
}

- (void)setupUI {
    
   
    self.view.backgroundColor = kLineColor;
    
}

- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc] init];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.showsVerticalScrollIndicator = false;
        _tableView.showsHorizontalScrollIndicator = false;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kWidth, 10 + kSafeAreaBottomHeight)];
        _tableView.backgroundColor = [UIColor clearColor];
        _tableView.mj_header = self.qyParm_ffPF_headRefresh;
        
        [self.view addSubview:self.tableView];
        
        [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.view);
        }];
    
    }
    return _tableView;
}


- (QYCLA_YZERefreshGifHeader *)qyParm_ffPF_headRefresh{
    if (!_qyParm_ffPF_headRefresh) {
        MJRefreshNormalHeader *header = [QYCLA_YZERefreshGifHeader headerWithRefreshingTarget:self refreshingAction:@selector(loadNewData)];
        _qyParm_ffPF_headRefresh = header;
    }
    return _qyParm_ffPF_headRefresh;
}

- (MJRefreshAutoNormalFooter *)qyParm_ffPF_foodRefresh {
    if (!_qyParm_ffPF_foodRefresh) {
        MJWeakSelf;
        MJRefreshAutoNormalFooter *footer = [MJRefreshAutoNormalFooter footerWithRefreshingBlock:^{
            [weakSelf loadNextData];
        }];
        footer.backgroundColor = [UIColor clearColor];
        _qyParm_ffPF_foodRefresh = footer;
    }
    return _qyParm_ffPF_foodRefresh;
}

- (void)loadNewData {
    self.page = 1;
    [self initDataSource];
}

- (void)loadNextData {
    self.page++;
    [self initDataSource];
}

- (NSInteger)page{
    if (!_page) {
        _page = 1;
    }
    return _page;
}
- (NSMutableArray *)dataSource{
    if (!_dataSource) {
        _dataSource = @[].mutableCopy;
    }
    return _dataSource;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSource.count;
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if ([self respondsToSelector:@selector(FFPf_didSelectCell:)]) {
        [self FFPf_didSelectCell:indexPath];
    }
}


- (void)dealloc {
}


- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    [self.view endEditing:true];
}

@end
