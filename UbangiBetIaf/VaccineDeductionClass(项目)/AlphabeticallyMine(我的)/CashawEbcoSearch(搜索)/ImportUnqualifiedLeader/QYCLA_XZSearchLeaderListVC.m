
#import "QYCLA_XZSearchLeaderListVC.h"
#import "QYCLA_XZLeaderSearchCell.h"
#import "QYCLA_SearchSectionView.h"
#import "QYCLA_XZBaseLeadSingetListVC.h"
#import "UIScrollView+EmptyDataSet.h"

@interface QYCLA_XZSearchLeaderListVC ()<UITableViewDataSource,UITableViewDelegate,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property (nonatomic, strong) NSMutableDictionary *parameters;

@property (nonatomic, strong) NSMutableArray *datas;

@property (nonatomic, weak) UITableView *tableView;

@end

@implementation QYCLA_XZSearchLeaderListVC

- (void)viewDidLoad {
    [super viewDidLoad];    
    [self qyFunc_setUpView];
}

- (void)qyFunc_searchWithSearchString:(NSString *)qyParm_searchString {
    self.parameters[kHMD("search_key")] = qyParm_searchString;

    [self qyFunc_getData];
}

- (void)qyFunc_setUpView {
    
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.rowHeight = kScaleWidth(55);
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.emptyDataSetSource = self;
    tableView.emptyDataSetDelegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.sectionHeaderHeight = 44;
    tableView.backgroundColor = kColor(0xffffff);
    [tableView registerClass:[QYCLA_XZLeaderSearchCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZLeaderSearchCell")];


    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
}

- (void)qyFunc_getData {
    
    self.parameters[@"page"] = @(1);


    NSString *url = kHMD("user/music/index");

    self.parameters[@"type"] = @(0);

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:self.parameters qySucHandler:^(id  _Nonnull responseObject) {
        [self.datas removeAllObjects];
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data objectForKey:@"list"];



        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_LeadModel class] json:list.yy_modelToJSONString];
        [self.datas addObjectsFromArray:arr];
        [self.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:YES];
    
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.datas.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_XZLeaderSearchCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZLeaderSearchCell")];


    cell.qyParm_leadModel = self.datas[indexPath.row];
    [cell qyFunc_serarchStr:self.parameters[kHMD("search_key")]];

    return cell;
    
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    QYCLA_LeadModel *model = self.datas[indexPath.row];
    QYCLA_XZBaseLeadSingetListVC *vc = [[QYCLA_XZBaseLeadSingetListVC alloc] init];
    vc.type = LeadSingerTypeMusic;
    vc.qyParm_musicId = model.music_id.intValue;
    vc.titleName = model.music_name;

    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
    
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    
    
    if (self.datas.count <= 0) {
        return nil;
    }
    
    QYCLA_SearchSectionView *sectionView = [[QYCLA_SearchSectionView alloc] init];
    sectionView.qyParm_sectionLabel.text = @"相关歌曲";
    sectionView.qyParm_sectionLabel.font = kGlobelRegularFont(14);
    return sectionView;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    
    if (self.datas.count <= 0) {
        return 0;
    }
    
    return kScaleWidth(35);
}


- (NSMutableDictionary *)parameters {
    
    if (!_parameters) {
        _parameters = [NSMutableDictionary dictionary];
        _datas = @[].mutableCopy;
    }
    return _parameters;
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"空空的没有数据哦~";
    
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = [UIColor whiteColor];
    string.yy_font = kGlobelRegularFont(12);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return [UIImage imageNamed:@"user_seach"];

}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -64.f;
}



@end
