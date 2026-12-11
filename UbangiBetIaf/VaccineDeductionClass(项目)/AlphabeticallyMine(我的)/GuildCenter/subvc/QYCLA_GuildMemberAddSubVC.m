
#import "QYCLA_GuildMemberAddSubVC.h"
#import "QYCLA_GuildBaseModel.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GuildMemberCell.h"
#import "JXCategoryListContainerView.h"
#import "UIScrollView+EmptyDataSet.h"

@interface QYCLA_GuildMemberAddSubVC ()<JXCategoryListContentViewDelegate,UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource>

@property (nonatomic, strong) UITableView *tableView;
@property(nonatomic, strong) NSMutableArray *dataSource;

@property(nonatomic, assign) NSInteger page;

@end

@implementation QYCLA_GuildMemberAddSubVC


- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = kBackgroundColor;
    [self.view addSubview:self.tableView];
    [self.tableView  whc_AutoSize:0 top:8 right:0 bottom:0];
    
    MJWeakSelf
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        weakSelf.page = 1;
        [weakSelf getData];
    }];
    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        [weakSelf loadNextData];
    }];
    self.page = 1;
    [self getData];
}

- (void)loadNextData {
    self.page += 1;
    [self getData];
}


- (void)getData {
    [QYCLA_CommonRequestManager qyFunc_organizationJoinLogAndExitLog:self.isLeft parm:@{kHMD("pagesize"):@(qyParm_MCOListMaxcount),@"page":@(self.page)} qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *arrr = [NSArray yy_modelArrayWithClass:[Organization_user_list class] json:[responseObject[@"list"] yy_modelToJSONString]];

        self.dataSource = arrr;
        [self.tableView reloadData];
    } tableView:self.tableView];
}

- (void)changEdit {
    [self.tableView reloadData];
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(88);
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSource.count;
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    QYCLA_GuildMemberCell *cell = [QYCLA_GuildMemberCell qyFunc_cellWithTableView:tableView];
    Organization_user_list *model = self.dataSource[indexPath.row];
    [cell cellsetDataModel:model];
    MJWeakSelf
    [cell setClickAgree:^(BOOL isAgree) {
        [weakSelf agreeRequest:isAgree :indexPath.row];
    }];
    return cell;
}

- (void)agreeRequest:(BOOL)isAgree :(NSInteger)index {
    Organization_user_list *model = self.dataSource[index];
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_organizationAgreeOrDisagree:isAgree WithID:model.log_id qySucHandler:^(id  _Nonnull responseObject) {
        if (isAgree) {
            model.status = kHMD("pass");

        }else{
            model.status = kHMD("not_pass");

        }
        [weakSelf.tableView reloadRow:index inSection:0 withRowAnimation:(UITableViewRowAnimationNone)];
    }];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    Organization_user_list *model = self.dataSource[indexPath.row];
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:model.user_id];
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
        _tableView.backgroundColor = [UIColor clearColor];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.emptyDataSetSource = self;
    }
    return _tableView;
}


- (UIView *)listView{
    return self.view;
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"暂时没有人哦";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(14);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;
}

@end
