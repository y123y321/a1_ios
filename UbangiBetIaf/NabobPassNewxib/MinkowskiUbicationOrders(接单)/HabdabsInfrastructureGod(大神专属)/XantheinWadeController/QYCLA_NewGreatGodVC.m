
#import "QYCLA_NewGreatGodVC.h"
#import "QYCLA_GreatGodHeaderView.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_TaskBaseCell.h"



@interface QYCLA_NewGreatGodVC ()

@property (strong, nonatomic) QYCLA_GreatGodHeaderView *headerView;

@end

@implementation QYCLA_NewGreatGodVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self initDataSource];
}

- (void)setupUI {
    [super setupUI];
    
    self.gk_navTitle = @"小耳朵";
    
    self.view.backgroundColor = kBackgroundColor;
    
    self.tableView.tableHeaderView = self.headerView;
    
    [self.tableView registerClass:[QYCLA_TaskBaseCell class] forCellReuseIdentifier:kHMD("XZTaskBaseCell")];

    
    [self.tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:kHMD("UITableViewCell")];
    
    [self.tableView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];

}

- (void)initDataSource {
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSKillMyInfo pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];



        
        XZSkillMyInfoModel *model = [XZSkillMyInfoModel yy_modelWithJSON:[data yy_modelToJSONString]];
        [self.headerView setInfoModel:model];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/getTechnicianTask") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];



        
        NSArray *list = data[@"list"];


        
        list = [NSArray yy_modelArrayWithClass:[XZSkillMyInfoModel class] json:list.yy_modelToJSONString];
        
        [self.dataSource removeAllObjects];
        
        [self.dataSource addObjectsFromArray:list];
        
        [self.tableView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
        [self.tableView.mj_header endRefreshing];
        
    } showLoading:true];
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_TaskBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("XZTaskBaseCell")];

    cell.infoModel = indexPath.row == 0 ? nil : self.dataSource[indexPath.row-1];
    cell.isTitle = indexPath.row;
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    if (indexPath.row == 0) {
        return kScaleWidth(52);
    } else {
        return kScaleWidth(80);
    }
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSource.count + 1;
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
    normalLayer.fillColor = kWhiteColor.CGColor;
    [nomarBgView.layer insertSublayer:normalLayer atIndex:0];
    nomarBgView.backgroundColor = UIColor.clearColor;
    cell.backgroundView = nomarBgView;
    
}




- (QYCLA_GreatGodHeaderView *)headerView {
    if (!_headerView) {
        _headerView = [[QYCLA_GreatGodHeaderView alloc] init];
    }
    return _headerView;
}


@end
