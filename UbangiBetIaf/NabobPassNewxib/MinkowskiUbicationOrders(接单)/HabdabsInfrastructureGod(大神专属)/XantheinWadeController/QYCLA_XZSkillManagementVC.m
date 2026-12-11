
#import "QYCLA_XZSkillManagementVC.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_OrderModel.h"
#import "QYCLA_XZSkillFooderView.h"


#import "QYCLA_SkillManagetCell.h"
#import "QYCLA_PriceListVC.h"
#import "QYCLA_XZEditTextVC.h"
#import "QYCLA_AllSkillVC.h"
#import "QYCLA_StringSeletdView.h"

@interface QYCLA_XZSkillManagementVC ()<UITableViewDelegate, UITableViewDataSource,DZNEmptyDataSetSource, DZNEmptyDataSetDelegate>

@property (strong, nonatomic) UITableView *tableView;

@property (strong, nonatomic) NSMutableArray <XZOrderSkillPriceModel *> *qyParm_orderArr;

@property (assign, nonatomic) NSInteger page;

@property (strong, nonatomic) UIButton *qyParm_rigthButton;

@property (strong, nonatomic) QYCLA_XZSkillFooderView *qyParm_fooderView;

@property (strong, nonatomic) NewTT_XZSkillChooseView *chossView;

@property (copy, nonatomic) NSString *technician_id;

@end

@implementation QYCLA_XZSkillManagementVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setup_UI];
    
    [self Refresh];
    
    
    self.page = 1;
    [self initData];
}

- (void)setup_UI {
    self.view.backgroundColor = kBackgroundColor;
    [self.tableView registerNib:[UINib nibWithNibName:resid bundle:nil] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZSkillManageCell")];
    [self.tableView registerClass:[QYCLA_SkillManagetCell class] forCellReuseIdentifier:kHMD("XZSkillManagetCell")];

}

- (void)initData {
    
    NSDictionary *pamameters = @{
        @"technician_id" : self.firstTechnician_id,
        @"accompany_type" : @"all"
    };
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_XZNew_MangeList pamameters:pamameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];

        
        NSArray *list = [data valueForKey:@"list"];

        
        if (self.page == 1) {
            [self.qyParm_orderArr removeAllObjects];
        }
        [self.qyParm_orderArr addObjectsFromArray:[NSArray yy_modelArrayWithClass:[XZOrderSkillPriceModel class] json:[list yy_modelToJSONString]]];
        [self.tableView reloadData];
        
        [self.chossView.rightSwitch setOn:[data[kHMD("technician_user_five_response")] isEqualToString:@"Y"] animated:true];



        if (list.count < 10) {
            self.tableView.mj_footer.hidden = true;
        }else{
            self.tableView.mj_footer.hidden = false;
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
        
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
        
    } showLoading:YES];
    
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_SkillManagetCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("XZSkillManagetCell")];

        
    cell.skillModel = self.qyParm_orderArr[indexPath.row];
    
    MJWeakSelf;
    cell.priceAciton = ^(XZOrderSkillPriceModel * _Nonnull skillModel) {
        QYCLA_PriceListVC *vc = [QYCLA_PriceListVC new];
        vc.technician_id = weakSelf.firstTechnician_id;
        vc.accompany_type = skillModel.accompany_type_en;
        [weakSelf.navigationController pushViewController:vc animated:YES];
    };
    
    cell.selectAction = ^(XZOrderSkillPriceModel * _Nonnull skillModel, BOOL isOn) {
        skillModel.isSeleted = isOn;
        [weakSelf ChangeSkillKey:kHMD("open_flg") qyParm_skillModel:skillModel];

    };
    
    cell.otherAction = ^(XZOrderSkillPriceModel * _Nonnull skillModel) {
        
        QYCLA_StringSeletdView *view = [QYCLA_StringSeletdView new];
        view.isChoices = true;
        view.titleLab.text = @"选择可接单时长";
        view.cilkActions = ^(id  _Nonnull result) {
            
            [skillModel.accompany_duration enumerateObjectsUsingBlock:^(XZOrderSkillPriceModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
                obj.isSeleted = false;
                obj.selected = @"N";


            }];
            
            
            [result enumerateObjectsUsingBlock:^(XZOrderSkillPriceModel *seletedModel, NSUInteger idx, BOOL * _Nonnull stop) {
               
                [skillModel.accompany_duration enumerateObjectsUsingBlock:^(XZOrderSkillPriceModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
                    if ([seletedModel.skill_unit_id isEqualToString:obj.skill_unit_id]) {
                        obj.isSeleted = true;
                        obj.selected = @"Y";


                    }
                }];
                
            }];
          
            
           
            
            
            
            
           
            [weakSelf ChangeSkillKey:kHMD("skill_unit_id") qyParm_skillModel:skillModel];

        };
        NSMutableArray *datas = @[].mutableCopy;
        [skillModel.accompany_duration enumerateObjectsUsingBlock:^(XZOrderSkillPriceModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            QYCLA_SeletModel *newModel = [QYCLA_SeletModel new];
            newModel.model = obj;
            newModel.isSeleted = [obj.selected isEqualToString:@"Y"];


            
            NSMutableAttributedString *new1 = [[NSMutableAttributedString alloc] initWithString:obj.skill_unit_name];
            new1.yy_color= kTitleColor222;
            new1.yy_font = kGlobelRegularFont(14);
            
            NSMutableAttributedString *new2 = [[NSMutableAttributedString alloc] initWithString:kstrForMat(obj.skill_price, kCoinNameTechnician)];
            new2.yy_color= kTitleColor999;
            new2.yy_font = kGlobelRegularFont(13);
            
            [new1 yy_appendString:kHMD("    ")];

            [new1 appendAttributedString:new2];
            
            
            newModel.fwb = new1;
            [datas addObject:newModel];
        }];
        
        view.arr = datas;
        [view presentInView:nil];
        
        

        
    };
    
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.qyParm_orderArr.count;
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(168);
}


- (void)selectedswitch:(BOOL)qyParm_isOpen qyParm_skillModel:(XZOrderSkillPriceModel *)model index:(NSInteger)index {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/changeOpenTechnician") pamameters:@{kHMD("technician_id") : model.skill_id} qySucHandler:^(id  _Nonnull responseObject) {
        
        
        NSDictionary *data = [responseObject valueForKey:@"d"];



        
        model.selected = data[kHMD("technician_open_flg")];
        
        
        [self.tableView reloadRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:0] withRowAnimation:(UITableViewRowAnimationNone)];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } qyParm_endRefresh:^{
        
        
    } showLoading:YES];
}


-(void)Refresh{
    
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page = 1;
        [self initData];
    }];
    
    self.tableView.mj_footer = [MJRefreshBackNormalFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page++;
        [self initData];
    }];
    
}

- (UITableView *)tableView {
    if (!_tableView) {
        UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero];
        tableView.backgroundColor = [UIColor clearColor];
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        tableView.dataSource = self;
        tableView.delegate = self;
        tableView.emptyDataSetSource = self;
        tableView.emptyDataSetDelegate = self;
        
        _tableView = tableView;
        [self.view addSubview:self.tableView];
        
        
        
        
        
        [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(self.view);
            make.top.offset(5);
        }];
        
    }
    return _tableView;
}


- (NSMutableArray<QYCLA_OrderModel *> *)qyParm_orderArr {
    if (!_qyParm_orderArr) {
        _qyParm_orderArr = [@[] mutableCopy];
    }
    return _qyParm_orderArr;
}

- (QYCLA_XZSkillFooderView *)qyParm_fooderView {
    if (!_qyParm_fooderView) {
        _qyParm_fooderView = [[QYCLA_XZSkillFooderView alloc] init];
        _qyParm_fooderView.size = CGSizeMake(kWidth, kScaleWidth(90));
        kWeakObj(self);
        _qyParm_fooderView.qyParm_CilkCallBack = ^{
            kStrongObj(self);
            QYCLA_AllSkillVC *vc = [[QYCLA_AllSkillVC alloc] init];
            vc.qyParm_isCer = @"certification";
            vc.qyParm_isFullScreen = true;
            vc.titleName = @"技能管理";
            [self.navigationController pushViewController:vc animated:YES];
        };
    }
    return _qyParm_fooderView;
}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"空空的没有数据哦~";
    UIFont *font = kGlobelRegularFont(12);
    NSMutableDictionary *attributedString = [[NSMutableDictionary alloc]init];
    [attributedString setObject:font forKey:NSFontAttributeName];
    return [[NSAttributedString alloc]initWithString:text attributes:attributedString];
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;
    
}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -64.f;
}

- (void)ChangeSkillKey:(NSString *)key qyParm_skillModel:(XZOrderSkillPriceModel *)model {
    
    NSMutableDictionary *dict = @{}.mutableCopy;
    dict[kHMD("technician_id")] = self.firstTechnician_id;

    dict[kHMD("accompany_id")] = model.skill_id;

    NSString *value = kHMD("unselected_accompany");

    
    if ([key isEqualToString:kHMD("open_flg")]) {

        value = model.isSeleted ? @"Y" : @"N";


    } else if ([key isEqualToString:kHMD("skill_unit_id")]) {

        NSMutableArray *coins = @[].mutableCopy;
        [model.accompany_duration enumerateObjectsUsingBlock:^(XZOrderSkillPriceModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if (!obj.isSeleted) {
                [coins addObject:obj.skill_unit_id];
            }
        }];
        value = [coins componentsJoinedByString:@","];


        dict[kHMD("open_flg")] = @"N";


    }
    dict[key] = value;
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_XZNew_ChangeURL pamameters:dict qySucHandler:^(id  _Nonnull responseObject) {
        
        
        NSDictionary *data = [responseObject valueForKey:@"d"];



        
        model.selected = data[kHMD("technician_open_flg")];
        
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } qyParm_endRefresh:^{
        
        
    } showLoading:YES];
    
}



- (UIView *)listView {
    return self.view;
}

@end
