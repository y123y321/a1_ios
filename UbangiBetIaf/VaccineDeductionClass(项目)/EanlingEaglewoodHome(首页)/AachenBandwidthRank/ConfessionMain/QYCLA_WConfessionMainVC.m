
#import "QYCLA_WConfessionMainVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_XZConfessionCell.h"
#import "QYCLA_XZConfessionDetailVC.h"
#import "QYCLA_ConfessionModel.h"
#import "UIScrollView+EmptyDataSet.h"

@interface QYCLA_WConfessionMainVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource>

@property (nonatomic, strong) NSMutableArray <QYCLA_ConfessionModel *>*dataSourceArray;
@property (nonatomic, strong) NSMutableArray<QYCLA_ConfessionModel *> *dataSourceArray2;
@property (nonatomic, weak) UITableView *tableView;
@property(nonatomic, assign) NSInteger page;

@property(nonatomic, copy) NSString *qyParm_urlString;

@end

@implementation QYCLA_WConfessionMainVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.page = 1;
    [self setupUI];
    [self getData];
}

- (void)setupUI {
    UITableView *tab = [UITableView new];
    tab.separatorStyle = UITableViewCellSeparatorStyleNone;
    tab.rowHeight = kScaleWidth(128+8);
    tab.backgroundColor = [UIColor clearColor];
    tab.delegate = self;
    tab.dataSource = self;
    tab.emptyDataSetSource = self;
    [self.view addSubview:tab];
    self.tableView = tab;


    MJWeakSelf
    tab.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        weakSelf.page = 1;
        [weakSelf getData];
    }];;

    tab.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        weakSelf.page++;
        [weakSelf getListData];
    }];


    tab.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpace(0);

    [tab registerClass:[UITableViewHeaderFooterView class] forHeaderFooterViewReuseIdentifier:kHMD("headView")];

}

- (void)touchWenhao {
    if (!self.qyParm_urlString.isNotBlank) return;
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC: self.qyParm_urlString];

}

- (void)getData {
        [self getMaxData];
}

- (void)getListData {
    [self intData:kHMD("new") :20];
}

- (void)getMaxData {
    [self intData:kHMD("hot") :1];

}

- (void)intData:(NSString *)location :(NSInteger)pagesize{
    NSDictionary *qyParm_dict = @{
        @"location" : location,
        @"page" : @(_page),
        @"pagesize" : @(pagesize)
    };
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/list") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        if (data[kHMD("rule_href")]) {
            self.qyParm_urlString = data[kHMD("rule_href")];
        }
        
        
        NSArray *list = [data valueForKey:@"list"];



        if (pagesize == 1) {
            [self.dataSourceArray removeAllObjects];
            [self.dataSourceArray addObjectsFromArray:[NSArray yy_modelArrayWithClass:[QYCLA_ConfessionModel class] json:[list yy_modelToJSONString]]];
            [self getListData];
        }else{
            self.tableView.mj_footer.hidden = false;
            if (self.page == 1) {
                [self.dataSourceArray2 removeAllObjects];
            }
            [self.dataSourceArray2 addObjectsFromArray:[NSArray yy_modelArrayWithClass:[QYCLA_ConfessionModel class] json:[list yy_modelToJSONString]]];
            if (list.count < pagesize) {
                self.tableView.mj_footer.hidden = true;
            }
        }
        
        [self.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self.tableView.mj_footer endRefreshing];
    } qyParm_endRefresh:^{
        [self.tableView.mj_footer endRefreshing];
        [self.tableView.mj_header endRefreshing];
    } showLoading:YES];

}


- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    if (section == 1 && self.dataSourceArray2.count > 0) {
            return kScaleWidth(42);
    }
    if (section == 0 && self.dataSourceArray.count > 0) {
        return kScaleWidth(42);
    }
    return 0;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section{
    UITableViewHeaderFooterView *view = [tableView dequeueReusableHeaderFooterViewWithIdentifier:kHMD("headView")];
    view.backgroundView = [UIView new];
    view.backgroundColor = kBackgroundColor;
    view.contentView.backgroundColor = kBackgroundColor;
    if ([view viewWithTag:99]==nil) {
        UILabel *label = [[UILabel alloc] init];
        label.font = kGlobelMediumFont(16);
        label.textColor = kTitleColor222;
        label.tag = 99;
        [view.contentView addSubview:label];
        label.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin15).whc_CenterY(0);
    }
    if (section == 0 && [view viewWithTag:88]==nil ) {
        UIButton *bt1 = [UIButton new];
        bt1.tag = 88;
        [bt1 setImage:kIMAGEMake(kHMD("wenh_dark")) forState:UIControlStateNormal];

        [view.contentView addSubview:bt1];
        [bt1 addTarget:self action:@selector(touchWenhao) forControlEvents:UIControlEventTouchUpInside];
        bt1.whc_SizeWH(kScaleWidth(15)).whc_RightSpace(kMargin16).whc_CenterY(0);
    }

    UILabel *lab = (UILabel *)[view viewWithTag:99];
    lab.text = section == 0?@"最热表白":@"最新表白";
    return view;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 2;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return section == 0?self.dataSourceArray.count:self.dataSourceArray2.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(129 + 16);
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *identifier = @"cell";
    QYCLA_XZConfessionCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[QYCLA_XZConfessionCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    if (indexPath.section == 0) {
        cell.model = self.dataSourceArray[indexPath.row];
    }else{
        cell.model = self.dataSourceArray2[indexPath.row];
    }
    cell.qyParm_iconUserAction = ^(NSString * _Nonnull userId) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: userId];
    };
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_XZConfessionDetailVC *vc = [[QYCLA_XZConfessionDetailVC alloc] init];
    if (indexPath.section == 0) {
        vc.model = self.dataSourceArray[indexPath.row];
        vc.qyParm_love_wall_id = self.dataSourceArray[indexPath.row].love_wall_id;
    }else{
        vc.qyParm_love_wall_id = self.dataSourceArray2[indexPath.row].love_wall_id;
        vc.model = self.dataSourceArray2[indexPath.row];
    }
    [[QYCLA_YZEGlobalTool getCurrentUIVC].navigationController pushViewController:vc animated:true];
}

- (NSMutableArray <QYCLA_ConfessionModel *>*)dataSourceArray{
    if (!_dataSourceArray) {
        _dataSourceArray = @[].mutableCopy;
    }
    return _dataSourceArray;
}
- (NSMutableArray <QYCLA_ConfessionModel *>*)dataSourceArray2{
    if (!_dataSourceArray2) {
        _dataSourceArray2 = @[].mutableCopy;
    }
    return _dataSourceArray2;
}


- (UIView *)listView{
    return self.view;
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"没有数据哦";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(14);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

}


@end
