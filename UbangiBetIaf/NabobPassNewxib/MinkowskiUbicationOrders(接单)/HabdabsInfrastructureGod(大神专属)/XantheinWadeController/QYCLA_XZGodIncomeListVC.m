
#import "QYCLA_XZGodIncomeListVC.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_OrderModel.h"
#import "QYCLA_NewIncomeCell.h"
#import "QYCLA_HomePageBaseController.h"


@interface QYCLA_XZGodIncomeListVC ()<UITableViewDelegate, UITableViewDataSource,DZNEmptyDataSetSource, DZNEmptyDataSetDelegate>

@property (strong, nonatomic) UITableView *tableView;

@property (strong, nonatomic) NSMutableArray <QYCLA_OrderModel *> *qyParm_orderArr;

@property (assign, nonatomic) NSInteger page;

@end

@implementation QYCLA_XZGodIncomeListVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setup_UI];
    
    [self Refresh];
    
    self.page = 1;
    [self initData];

}

- (void)setup_UI {
    
    self.gk_navTitle = @"收入明细";
    self.view.backgroundColor = kBackgroundColor;

    [self.tableView registerClass:[QYCLA_NewIncomeCell class] forCellReuseIdentifier:kHMD("XZNewIncomeCell")];

}

- (void)initData {
    
    NSDictionary *pamameters = @{
        @"page" : @(_page),
        @"pageSize" : @"10"
    };
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/dotWater") pamameters:pamameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:@"list"];



        
        if (self.page == 1) {
            [self.qyParm_orderArr removeAllObjects];
        }
        [self.qyParm_orderArr addObjectsFromArray:[NSArray yy_modelArrayWithClass:[QYCLA_OrderModel class] json:[list yy_modelToJSONString]]];
        [self.tableView reloadData];
    
        if (list.count < 10) {
            self.tableView.mj_footer.hidden = true;
        }else{
            self.tableView.mj_footer.hidden = false;
        }

    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
        
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
        
    } showLoading:NO];
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_NewIncomeCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("XZNewIncomeCell")];


    cell.qyParm_orderModel = self.qyParm_orderArr[indexPath.row];
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return _qyParm_orderArr.count;
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(140);
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_HomePageBaseController *homePage = [[QYCLA_HomePageBaseController alloc] init];
    homePage.user_id = _qyParm_orderArr[indexPath.row].user_id;
    [self.navigationController pushViewController:homePage animated:YES];
}

-(void)Refresh{
    
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page = 1;
        [self initData];
    }];

    self.tableView.mj_footer = [MJRefreshBackNormalFooter footerWithRefreshingBlock:^{
         kStrongObj(self);
        self.page++;
        [self initData];
    }];
    
}

- (UITableView *)tableView {
    if (!_tableView) {
        UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero];
        tableView.backgroundColor = [UIColor clearColor];
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        tableView.dataSource = self;
        tableView.delegate = self;
        tableView.emptyDataSetSource = self;
        tableView.emptyDataSetDelegate = self;
    
        _tableView = tableView;
        [self.view addSubview:self.tableView];
        
        [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(self.view);
            make.top.mas_equalTo(kNavigationBarHeight);
        }];
    }
    return _tableView;
}


- (NSMutableArray<QYCLA_OrderModel *> *)qyParm_orderArr {
    if (!_qyParm_orderArr) {
        _qyParm_orderArr = [@[] mutableCopy];
    }
    return _qyParm_orderArr;
}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"空空的没有数据哦~";
    UIFont *font = kGlobelRegularFont(12);
    NSMutableDictionary *attributedString = [[NSMutableDictionary alloc]init];
    [attributedString setObject:font forKey:NSFontAttributeName];
    return [[NSAttributedString alloc]initWithString:text attributes:attributedString];
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -64.f;
}

@end
