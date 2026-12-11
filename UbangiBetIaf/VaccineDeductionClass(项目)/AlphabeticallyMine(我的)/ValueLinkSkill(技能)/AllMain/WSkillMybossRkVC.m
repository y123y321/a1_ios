
#import "WSkillMybossRkVC.h"
#import "WSkillMybossRkCell.h"
#import "QYCLA_SkillModel.h"
#import "UIScrollView+EmptyDataSet.h"

@interface WSkillMybossRkVC ()<DZNEmptyDataSetSource>

@end

@implementation WSkillMybossRkVC

- (void)viewDidLoad {
    [super viewDidLoad];
    [self initDataSource];
}

- (void)setupUI {
    [super setupUI];
    
    self.gk_navTitle = @"小耳朵";
    
    self.view.backgroundColor = kBackgroundColor;
    self.tableView.emptyDataSetSource = self;
    self.tableView.mj_footer = self.qyParm_ffPF_foodRefresh;
    [self.tableView registerClass:[WSkillMybossRkCell class] forCellReuseIdentifier:kHMD("WSkillTaskRankCell")];

}

- (void)initDataSource {
    
    
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_getTechBossRankListPage:@{@"page":@(self.page),kHMD("pagesize"):@(qyParm_MCOListMaxcount)} qySucHandler:^(id  _Nonnull result) {

        NSArray *list = [result objectForKey:@"list"];

        if (weakSelf.page == 1) {
            [weakSelf.dataSource removeAllObjects];
        }
        if (list.count > 0) {
            [weakSelf.dataSource addObjectsFromArray: [NSArray yy_modelArrayWithClass:[XZSkillMyBossInfoModel class] json:[list yy_modelToJSONString]]];
            [weakSelf.tableView reloadData];
        }
    } qyParm_endRefresh:^{
    } tableView:self.tableView];
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    WSkillMybossRkCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("WSkillTaskRankCell")];
    cell.backgroundColor = [UIColor clearColor];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    [cell cellSetModel:self.dataSource[indexPath.row]];
    cell.rightBtn.tag = indexPath.row;
    [cell.rightBtn addTarget:self action:@selector(touchChat:) forControlEvents:UIControlEventTouchUpInside];
    return cell;
}

- (void)touchChat:(UIButton *)sender {
    XZSkillMyBossInfoModel *model = self.dataSource[sender.tag];
    [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:model.user_id];

}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(88);
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSource.count ;
}

- (void)FFPf_didSelectCell:(NSIndexPath *)indexPath{
    XZSkillMyBossInfoModel *model = self.dataSource[indexPath.row];
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:model.user_id];
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"暂无数据";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(14);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;
}


@end
