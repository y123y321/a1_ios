
#import "QYCLA_WQWGlodRecordVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWGlodRecordCell.h"
#import "QYCLA_WQWNewGameModel.h"
#import "UIScrollView+EmptyDataSet.h"

@interface QYCLA_WQWGlodRecordVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource>
@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@property(nonatomic, weak) UITableView *tableView;
@property(nonatomic, strong) NSMutableArray *dataArray;

@property(nonatomic, assign) NSInteger page;
@end

@implementation QYCLA_WQWGlodRecordVC

- (void)viewDidLoad {
    [super viewDidLoad];

    [self setupUI];
    [self qyFunc_getData];
}
- (NSMutableArray *)dataArray{
    if (!_dataArray) {
        _dataArray = [NSMutableArray array];
    }
    return _dataArray;
}

- (void)listDidAppear{
    [self qyFunc_getData];
}


- (void)qyFunc_getData {
    self.page = 1;
    [self qyFunc_getData2];
}
- (void)qyFunc_getData2 {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_getAlchemyRecordPage:@{@"room_id":self.room_id,@"page":@(self.page),kHMD("pagesize"):@(qyParm_MCOListMaxcount)} qySucHandler:^(id  _Nonnull result) {

        NSArray *list = [result objectForKey:kHMD("record")];

        if (weakSelf.page == 1) {
            [weakSelf.dataArray removeAllObjects];
        }
        if (list.count > 0) {
            [weakSelf.dataArray addObjectsFromArray: [NSArray yy_modelArrayWithClass:[WAlchemyRecordModel class] json:[list yy_modelToJSONString]]];
            [weakSelf.tableView reloadData];
            if (weakSelf.backData) {
                weakSelf.backData(kHMD("nul"), @"");

            }
        }
    } qyParm_endRefresh:^{
    } tableView:self.tableView];
}


- (void)setupUI {

    
    UIImageView *bgim = [[UIImageView alloc]initWithImage:[kHMD("gold_record_bg2") qyFunc_defaultCapInsetsResizableImage]];

    
    UIImageView *bgim2 = [[UIImageView alloc]initWithImage:[kHMD("gold_record_bg1") qyFunc_defaultCapInsetsResizableImage]];


    [self.view addSubview:bgim2];
    bgim2.whc_TopSpace(kScaleWidth(18)).whc_LeftSpace(kScaleWidth(18)).whc_RightSpace(kScaleWidth(18)).whc_BottomSpace(kScaleWidth(40 + 130));
    
    UITableView *table = [UITableView new];
    table.backgroundColor = [UIColor clearColor];
    table.delegate = self;
    table.dataSource = self;
    table.separatorStyle = UITableViewCellSeparatorStyleNone;
    table.showsVerticalScrollIndicator = false;;
    table.tableHeaderView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(16))];
    [self.view addSubview:table];
    table.whc_TopSpaceEqualViewOffset(bgim2, 0).whc_LeftSpace(kScaleWidth(30)).whc_RightSpace(kScaleWidth(30)).whc_BottomSpaceEqualViewOffset(bgim2, kScaleWidth(4));
    
    table.emptyDataSetSource = self;
    kWeakObj(self);
    
    table.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page++;
        [self qyFunc_getData2];
    }];

    self.tableView = table;

    
    [self.view addSubview:bgim];
    bgim.whc_TopSpace(kScaleWidth(10)).whc_LeftSpace(kScaleWidth(10)).whc_RightSpace(kScaleWidth(10)).whc_BottomSpace(kScaleWidth(36 + 130));

}


- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArray.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(90);
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *identifier = @"cell";
    QYCLA_WQWGlodRecordCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[QYCLA_WQWGlodRecordCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    cell.backgroundColor = [UIColor clearColor];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    
    [cell qyFunc_setModel:self.dataArray[indexPath.row]];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.scrollCallback) {
        self.scrollCallback(scrollView);
        
    }
}

- (UIScrollView *)listScrollView {
    return self.tableView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))qyParm_callback {
    self.scrollCallback = qyParm_callback;
}

- (UIView *)listView{
    return self.view;
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"快去体验升级合成礼物吧~";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kColor(0xFAE0A9);
    string.yy_font = kGlobelRegularFont(14);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kIMAGEMake(kHMD("gold_record_null"));


}

@end
