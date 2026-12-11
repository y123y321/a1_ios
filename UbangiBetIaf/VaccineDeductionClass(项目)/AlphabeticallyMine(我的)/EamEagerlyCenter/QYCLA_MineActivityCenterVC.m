
#import "QYCLA_MineActivityCenterVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_MineActivityCenterCell.h"
#import "QYCLA_WebBaseController.h"
#import "QYCLA_ActivityView.h"
#import "UIScrollView+EmptyDataSet.h"

@interface QYCLA_MineActivityCenterVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource, DZNEmptyDataSetDelegate>
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, weak) UITableView *tableView;

@end

@implementation QYCLA_MineActivityCenterVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"活动中心";
    UITableView *tab = [UITableView new];
    tab.backgroundColor = kBackgroundColor;
    tab.separatorStyle = UITableViewCellSeparatorStyleNone;
    tab.rowHeight = kScaleWidth(127)+20;
    tab.delegate = self;
    tab.dataSource = self;
    tab.emptyDataSetSource = self;
    tab.emptyDataSetDelegate = self;

    [self.view addSubview:tab];
    self.tableView = tab;
    
    [tab whc_AutoSize:0 top:kNavigationBarHeight right:0 bottom:0];
    [self getData];
}

- (void)getData {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("app/basic/activityCenter") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *arr = [NSArray yy_modelArrayWithClass:[YZEActivityModel class] json:[[[responseObject objectForKey:@"d"] objectForKey:@"list"] yy_modelToJSONString]];
        [weakSelf.dataSourceArray addObjectsFromArray:arr];
        [weakSelf.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *identifier = @"QYCLA_MineActivityCenterCell";
    QYCLA_MineActivityCenterCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[QYCLA_MineActivityCenterCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    [cell setCellModel:self.dataSourceArray[indexPath.row]];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    YZEActivityModel *model = self.dataSourceArray[indexPath.row];
    
    if ([model.activity_target_category_id isEqualToString:@"1"]) {
        QYCLA_WebBaseController *qyParm_web = [[QYCLA_WebBaseController alloc] init];
        qyParm_web.url = model.activity_target_info;
        qyParm_web.qyParm_share_flg = model.share_flg;
        qyParm_web.category = YZEWebActivity;
        qyParm_web.qyParm_infoId = model.activity_id;
        [self.navigationController pushViewController:qyParm_web animated:true];
    }

}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"暂时还没有活动哦~";
    UIFont *font = kGlobelRegularFont(12);
    NSMutableDictionary *attributedString = [[NSMutableDictionary alloc]init];
    [attributedString setObject:font forKey:NSFontAttributeName];
    return [[NSAttributedString alloc]initWithString:text attributes:attributedString];
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;
}

- (NSMutableArray *)dataSourceArray{
    if (!_dataSourceArray) {
        _dataSourceArray = @[].mutableCopy;
    }
    return _dataSourceArray;
}


@end
