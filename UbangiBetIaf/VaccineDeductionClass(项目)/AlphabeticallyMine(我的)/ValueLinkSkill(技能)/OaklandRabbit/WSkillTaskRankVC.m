
#import "WSkillTaskRankVC.h"
#import "QYCLA_SkillModel.h"
#import "WSkillTaskRankCell.h"

@interface WSkillTaskRankVC ()
@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@property(nonatomic, strong) XZTechnicianTaskRankModel *qyParm_myModel;
@end

@implementation WSkillTaskRankVC

- (void)viewDidLoad {
    [super viewDidLoad];
    [self initDataSource];
}

- (void)setupUI {
    [super setupUI];
    
    self.gk_navTitle = @"小耳朵";
    
    self.view.backgroundColor = kBackgroundColor;
    
    
    [self.tableView registerClass:[WSkillTaskRankCell class] forCellReuseIdentifier:kHMD("WSkillTaskRankCell")];

}

- (void)initDataSource {
    
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/technicianDotRanking") pamameters:@{@"type":self.type} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];



        
        NSArray *list = data[@"list"];


        
        list = [NSArray yy_modelArrayWithClass:[XZTechnicianTaskRankModel class] json:list.yy_modelToJSONString];
        
        weakSelf.qyParm_myModel = [XZTechnicianTaskRankModel yy_modelWithDictionary:data[kHMD("user_info")]];

        
        [weakSelf.dataSource removeAllObjects];
        [weakSelf.dataSource addObjectsFromArray:list];
        [weakSelf.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [weakSelf.tableView.mj_header endRefreshing];
    } showLoading:true];
    
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 2;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    WSkillTaskRankCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("WSkillTaskRankCell")];

    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.qyParm_isMy = indexPath.section == 1;
    cell.index = indexPath.row+1;
    if (indexPath.section == 1) {
        cell.qyParm_infoModel = self.qyParm_myModel;
    }else{
        cell.qyParm_infoModel = self.dataSource[indexPath.row];
    }
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(60);
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 1) {
        return 1;
    }
    return self.dataSource.count ;
}

- (CGFloat)tableView:(UITableView *)tableView estimatedHeightForHeaderInSection:(NSInteger)section{
    return section ==1 ? 20 : 0;
}
- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section{
    UIView *view = [UIView new];
    return view;
}

- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
    CGFloat radius = kScaleWidth(12);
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
    normalLayer.fillColor = kWhiteColor.CGColor;
    [nomarBgView.layer insertSublayer:normalLayer atIndex:0];
    nomarBgView.backgroundColor = UIColor.clearColor;
    cell.backgroundView = nomarBgView;
    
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


@end
