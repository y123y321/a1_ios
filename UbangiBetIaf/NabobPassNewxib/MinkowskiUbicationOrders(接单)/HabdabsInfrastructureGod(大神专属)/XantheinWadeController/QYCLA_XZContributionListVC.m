
#import "QYCLA_XZContributionListVC.h"
#import "QYCLA_PublicLabel.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_OrderModel.h"
#import "QYCLA_XZContributionCell.h"
#import "QYCLA_HomePageBaseController.h"

@interface QYCLA_XZContributionListVC ()<UITableViewDelegate, UITableViewDataSource,DZNEmptyDataSetSource, DZNEmptyDataSetDelegate>

@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_titleInfo;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_countIncome;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_tipLabel;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_countPepole;
@property (weak, nonatomic) IBOutlet UITableView *tableView;

@property (strong, nonatomic) NSMutableArray <QYCLA_OrderModel *> *qyParm_orderArr;

@property (assign, nonatomic) NSInteger page;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *qyParm_top_H;

@end

@implementation QYCLA_XZContributionListVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setup_UI];
    
    [self Refresh];
    
    self.page = 1;
    [self initData];

}

- (void)setup_UI {
    
    self.gk_navTitle = @"守护榜";
    self.view.backgroundColor = kBackgroundColor;
    [self.tableView registerNib:[UINib nibWithNibName:resid bundle:nil] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZContributionCell")];


    _tableView.backgroundColor = [UIColor clearColor];
    _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    _tableView.dataSource = self;
    _tableView.delegate = self;
    _tableView.emptyDataSetSource = self;
    _tableView.emptyDataSetDelegate = self;
    
    _qyParm_titleInfo.text = [NSString stringWithFormat:@"本月收入（%@）",kCoinNameTechnician];
    _qyParm_top_H.constant = kScaleWidth(143);
}

- (void)initData {
    
    NSDictionary *pamameters = @{
        @"page" : @(_page),
        @"pageSize" : @"10"
    };
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/monthGetRank") pamameters:pamameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:@"list"];



        
        int qyParm_num = [data[kHMD("total_user_number")] intValue];

        
        self.qyParm_tipLabel.text = qyParm_num != 0 ? @"收入不错呦，继续加油~": @"本月还没有收入，赶紧加油哦~";
        self.qyParm_countIncome.text = [NSString stringWithFormat:kHMD("%.2f"),[data[kHMD("total_coin")] floatValue]];

        self.qyParm_countPepole.text = [NSString stringWithFormat:@"(共%d人)",qyParm_num];
        
        
        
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
    QYCLA_XZContributionCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZContributionCell")];


    cell.qyParm_orderModel = self.qyParm_orderArr[indexPath.row];
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return _qyParm_orderArr.count;
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(88);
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

- (NSMutableArray<QYCLA_OrderModel *> *)qyParm_orderArr {
    if (!_qyParm_orderArr) {
        _qyParm_orderArr = [@[] mutableCopy];
    }
    return _qyParm_orderArr;
}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"本月无人下单~";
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
