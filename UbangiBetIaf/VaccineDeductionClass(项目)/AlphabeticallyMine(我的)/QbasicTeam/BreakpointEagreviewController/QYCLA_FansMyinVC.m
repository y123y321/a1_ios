
#import "QYCLA_FansMyinVC.h"
#import "QYCLA_FansVM.h"
#import "QYCLA_FansTeamCell.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_FansteamModel.h"

@interface QYCLA_FansMyinVC ()<DZNEmptyDataSetSource>

@end

@implementation QYCLA_FansMyinVC

- (void)viewDidLoad {
    [super viewDidLoad];
    [self initDataSource];
}


- (void)initDataSource {
    MJWeakSelf
    [QYCLA_FansVM getFansListPage:@{kHMD("pagesize"):kHMD("999")} qySucHandler:^(id  _Nonnull result) {


        NSArray *list = result[@"d"][@"list"];


        if (weakSelf.page == 1) {
            [weakSelf.dataSource removeAllObjects];
        }
        [weakSelf.dataSource addObjectsFromArray:[NSArray yy_modelArrayWithClass:[WQWFansListModel class] json:list.yy_modelToJSONString]];
        [weakSelf.tableView reloadData];
    } qyParm_endRefresh:^{
    } tableView:weakSelf.tableView];
}

- (void)setupUI {
    [super setupUI];
        
    UIView *headView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, 5)];
    self.tableView.tableHeaderView = headView;
    [self.tableView registerClass:[QYCLA_FansTeamCell class] forCellReuseIdentifier:kHMD("TTXQCLSA_FansTeamCell")];

    self.tableView.emptyDataSetSource = self;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_FansTeamCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("TTXQCLSA_FansTeamCell")];

    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    [cell cellsetModel:self.dataSource[indexPath.row]];
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSource.count;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    WQWFansListModel *modle = self.dataSource[indexPath.row];
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:modle.user_id];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(68);
}


- (UIView *)listView{
    return self.view;
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"暂时没有加入粉丝团哦~";
    UIFont *font = kGlobelRegularFont(12);
    NSMutableDictionary *attributedString = [[NSMutableDictionary alloc]init];
    [attributedString setObject:font forKey:NSFontAttributeName];
    return [[NSAttributedString alloc]initWithString:text attributes:attributedString];
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

}


- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
     CGFloat radius = 10.f;
     cell.backgroundColor = UIColor.clearColor;
     CAShapeLayer *normalLayer = [[CAShapeLayer alloc] init];
     CAShapeLayer *selectLayer = [[CAShapeLayer alloc] init];
     CGRect bounds = CGRectInset(cell.bounds, 0, 0);
     NSInteger rowNum = [tableView numberOfRowsInSection:indexPath.section];
     UIBezierPath *bezierPath = nil;
    if (rowNum == 1) {
      bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                         byRoundingCorners:UIRectCornerAllCorners
                                               cornerRadii:CGSizeMake(radius, radius)];
    } else {
      if (indexPath.row == 0) {
          bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                             byRoundingCorners:(UIRectCornerTopLeft|UIRectCornerTopRight)
                                                   cornerRadii:CGSizeMake(radius, radius)];
          
      } else if (indexPath.row == rowNum - 1) {
          bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                             byRoundingCorners:(UIRectCornerBottomLeft|UIRectCornerBottomRight)
                                                   cornerRadii:CGSizeMake(radius, radius)];
      } else {
          bezierPath = [UIBezierPath bezierPathWithRect:bounds];
      }
    }
    normalLayer.path = bezierPath.CGPath;
    selectLayer.path = bezierPath.CGPath;


    UIView *nomarBgView = [[UIView alloc] initWithFrame:bounds];
    normalLayer.fillColor = [UIColor whiteColor].CGColor;
    [nomarBgView.layer insertSublayer:normalLayer atIndex:0];
    nomarBgView.backgroundColor = kBackgroundColor;
    cell.backgroundView = nomarBgView;
      
}

@end
