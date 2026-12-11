
#import "QYCLA_LiveRankSonVC.h"
#import "QYCLA_RichSonRankCell.h"
#import "WHC_AutoLayout.h"
#import "UIScrollView+EmptyDataSet.h"





@interface QYCLA_LiveRankSonVC ()<UITableViewDataSource, UITableViewDelegate,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

- (void)qyFunc_getData;



@end

@implementation QYCLA_LiveRankSonVC


- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];
    
    [self eiliao_setUpTableView];
    
    [self qyFunc_setUpRefresh];
    [self qyFunc_getData];
}

- (void)eiliao_setUpTableView{
    UITableView *tableView = [[UITableView alloc] init];
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.rowHeight =kScaleWidth(67);
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.backgroundColor = [UIColor whiteColor];
    tableView.emptyDataSetSource = self;
    tableView.emptyDataSetDelegate = self;
    [self.view addSubview:tableView];
    self.tableView = tableView;
    



    [self.tableView whc_AutoSize:0 top:0 right:0 bottom:0];
}

- (void)qyFunc_setUpRefresh {
    MJWeakSelf
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        [weakSelf qyFunc_getData];
    }];
}


- (void)qyFunc_getData {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    
    parameters[@"category"] = self.category;



    if (self.room_id.isNotBlank) {
        parameters[@"room_id"] = self.room_id;



    }
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/rank/rich") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:kHMD("rank")];

        [weakSelf.dataSourceArray removeAllObjects];
        for (NSInteger i = 0; i < list.count; i++) {
            QYCLA_SonRankModel *rank = [QYCLA_SonRankModel qyFunc_modelWithJson:list[i]];
            rank.room_id = weakSelf.room_id;
            rank.rankIndex = i + 1;
                [weakSelf.dataSourceArray addObject:rank];
        }
        [weakSelf.tableView reloadData];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [weakSelf.tableView.mj_header endRefreshing];
    } showLoading:NO];
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_RichSonRankCell *cell = [QYCLA_RichSonRankCell qyFunc_cellWithTableView:tableView];
    QYCLA_SonRankModel *qyParm_richModel = self.dataSourceArray[indexPath.row];
    [cell qyFunc_setCellDataWithModel:qyParm_richModel];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_SonRankModel *qyParm_richModel = self.dataSourceArray[indexPath.row];
    [self openCard:qyParm_richModel.user_id];
}
- (void)openCard:(NSString *)userid {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = userid;



    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
}



- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:@"虚位以待，给主播赠送礼物\n就有机会上榜哦~"];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(14);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -30;
}

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return true;
}


- (UIView *)listView{

    return self.view;
}




- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}
@end
