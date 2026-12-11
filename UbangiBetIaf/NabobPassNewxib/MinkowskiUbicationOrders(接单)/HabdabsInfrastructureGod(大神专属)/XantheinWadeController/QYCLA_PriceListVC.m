
#import "QYCLA_PriceListVC.h"
#import "QYCLA_PriceBaseCell.h"
#import "QYCLA_SkillPriceModel.h"

@interface QYCLA_PriceListVC ()

@end

@implementation QYCLA_PriceListVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self initDataSource];
}


- (void)initDataSource {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/getSkillPriceConfig") pamameters:@{kHMD("technician_id"):self.technician_id,kHMD("accompany_type"):self.accompany_type} qySucHandler:^(id  _Nonnull responseObject) {


        
        NSArray *list = responseObject[@"d"][@"list"];



        
        if (self.page == 1) {
            [self.dataSource removeAllObjects];
        }
        
        [self.dataSource addObjectsFromArray:[NSArray yy_modelArrayWithClass:[QYCLA_SkillPriceModel class] json:list.yy_modelToJSONString]];
        [self.tableView reloadData];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
    } showLoading:true];
    
}

- (void)setupUI {
    [super setupUI];
    
    self.gk_navTitle = @"修改价格";
    
    [self.tableView registerClass:[QYCLA_PriceBaseCell class] forCellReuseIdentifier:kHMD("XZPriceBaseCell")];

    [self.tableView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
    
    self.tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kSafeAreaBottomHeight + kScaleWidth(75))];
    
    UIButton *btn = [[UIButton alloc] init];
    [btn setTitle:@"保存" forState:(UIControlStateNormal)];
    [btn setTitleColor:kWhiteColor forState:(UIControlStateNormal)];
    btn.titleLabel.font = kGlobelMediumFont(14);
    btn.backgroundColor = kThemeColor;
    [btn addTarget:self action:@selector(qyParm_cilkAction) forControlEvents:(UIControlEventTouchUpInside)];
    kCornerViewBorderRadius(btn, kScaleWidth(20), 0, [UIColor whiteColor]);
    [self.view addSubview:btn];
    
    [btn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.offset(-(kScaleWidth(40)+kSafeAreaBottomHeight));
        make.centerX.equalTo(self.view);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(240), kScaleWidth(40)));
    }];
    
}

- (void)qyParm_cilkAction {
    
    __block QYCLA_SkillPriceModel *defaultModel = nil;
    
    [self.dataSource enumerateObjectsUsingBlock:^(QYCLA_SkillPriceModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if ([obj.is_selected isEqualToString:@"Y"]) {



            defaultModel = obj;
        }
    }];
    
    if (!defaultModel) {
        [Toast showTipsViewWithString:@"请选择一个价格~"];
        return;
    }
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/priceTechnician") pamameters:@{kHMD("technician_id"):self.technician_id,kHMD("level"):defaultModel.technician_level_level} qySucHandler:^(id  _Nonnull responseObject) {

        
        [Toast showTipsViewWithString:@"修改成功"];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_PriceBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("XZPriceBaseCell")];

    cell.model = self.dataSource[indexPath.row];
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSource.count;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    
    QYCLA_SkillPriceModel *model = self.dataSource[indexPath.row];
    if ([model.can_use isEqualToString:@"N"]) {



        [Toast showTipsViewWithString:@"等级不足哦~"];
        return;
    }
    
    [self.dataSource enumerateObjectsUsingBlock:^(QYCLA_SkillPriceModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (idx == indexPath.row) {
            obj.is_selected = [obj.is_selected isEqualToString:@"Y"] ? @"N" : @"Y";



        } else {
            obj.is_selected = @"N";



        }
    }];
    [self.tableView reloadData];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_SkillPriceModel *model = self.dataSource[indexPath.row];
    return (model.price_list.count * kScaleWidth(38)) + kScaleWidth(60);
}


@end
