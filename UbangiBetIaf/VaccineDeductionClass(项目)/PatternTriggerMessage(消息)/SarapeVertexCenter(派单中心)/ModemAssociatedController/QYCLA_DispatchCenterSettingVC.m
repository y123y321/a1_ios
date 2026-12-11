
#import "QYCLA_DispatchCenterSettingVC.h"
#import "QYCLA_OrderModel.h"
#import "LEEAlert.h"

@interface QYCLA_DispatchCenterSettingVC ()

@property (nonatomic, strong) NSString *qyParm_notice_flg;
@property (nonatomic, strong) NSArray *qyParm_technicianArr;

@end

@implementation QYCLA_DispatchCenterSettingVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"派单设置";
    self.qyParm_notice_flg = @"N";
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        [self initData];
    }];
    [self initData];
}

- (void)initData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOTechnicianMyList pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:@"list"];



        NSString *flg = [data valueForKey:kHMD("user_receive_order_demand_notice_flg")];

        self.qyParm_notice_flg = flg;
        self.qyParm_technicianArr = [NSArray yy_modelArrayWithClass:[QYCLA_OrderModel class] json:[list yy_modelToJSONString]];
        [self qyFunc_setUpItems];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self.tableView.mj_header endRefreshing];
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
    } showLoading:false];
}


- (void)qyFunc_setUpItems {
    [super qyFunc_setUpItems];
    
    NSMutableArray <QYCLA_SettingBaseLayout *>*topArr = [NSMutableArray array];
    kWeakObj(self);
    
    for (QYCLA_OrderModel *model1 in self.qyParm_technicianArr) {
        QYCLA_SwitchBaseModel *greet = [QYCLA_SwitchBaseModel qyFunc_itemWithTitle:model1.skill_name showArrow:NO];
        greet.isOn = [model1.technician_receive_flg isEqualToString:@"Y"];




        greet.technician_id = model1.technician_id;
        QYCLA_SwitchBaseLayout *greetlayout = [[QYCLA_SwitchBaseLayout alloc] init];
        [greetlayout qyFunc_setLayoutWithModel:greet];
        greet.swicthHandler = ^(QYCLA_SwitchBaseModel * _Nonnull model, BOOL isOn) {
            kStrongObj(self);

            if (isOn && [model1.technician_open_flg isEqualToString:@"N"]) {




                LEEAlert.alert.config.LeeContent(@"是否在技能管理内开启技能，并在派单中心接收此技能派单消息").LeeAction(@"取消", ^{
                    model.isOn = !isOn;
                    [greetlayout qyFunc_setLayoutWithModel:model];
                    [self.tableView reloadData];
                }).LeeAction(@"确定", ^{
                    [self qyFunc_openOrCloseRecieveByTechnician:model layout:greetlayout isOn:isOn];
                }).LeeShow();
            }else{
                [self qyFunc_openOrCloseRecieveByTechnician:model layout:greetlayout isOn:isOn];
            }
        };
        [topArr addObject:greetlayout];
    }

    
    QYCLA_SwitchBaseModel *systeam = [QYCLA_SwitchBaseModel qyFunc_itemWithTitle:@"系统派单通知" showArrow:NO];
    systeam.isOn = [self.qyParm_notice_flg isEqualToString:@"Y"];




    QYCLA_SwitchBaseLayout *systeamLayout = [[QYCLA_SwitchBaseLayout alloc] init];
    [systeamLayout qyFunc_setLayoutWithModel:systeam];
    systeam.swicthHandler = ^(QYCLA_SwitchBaseModel * _Nonnull model, BOOL isOn) {
        kStrongObj(self);
        [self qyFunc_openOrCloseRecieveOrder:model layout:systeamLayout isOn:isOn];
    };
    
    QYCLA_SectionModel *section1 = [[QYCLA_SectionModel alloc] init];
    section1.items = topArr;
    
    QYCLA_SectionModel *section2 = [[QYCLA_SectionModel alloc] init];
    section2.headHeight = kScaleWidth(10);
    section2.items = @[systeamLayout];
    
    [self.dataSourceArray removeAllObjects];

    [self.dataSourceArray addObject:section1];
    [self.dataSourceArray addObject:section2];
    
    [self.tableView reloadData];
}

- (void)qyFunc_openOrCloseRecieveByTechnician:(QYCLA_SwitchBaseModel *)model layout:(QYCLA_SwitchBaseLayout *)layout isOn:(BOOL)isOn {
    NSString *receive_order_demand_notice_flg = isOn?@"Y":@"N";




    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("receive_flg")] = receive_order_demand_notice_flg;

    parameters[kHMD("technician_id")] = model.technician_id;

    kWeakObj(self);
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/changeDemandSet") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        kStrongObj(self);
        model.isOn = isOn;
        [layout qyFunc_setLayoutWithModel:model];
        [self.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        model.isOn = !isOn;
        [layout qyFunc_setLayoutWithModel:model];
        [self.tableView reloadData];
    } qyParm_endRefresh:^{
    } showLoading:true];
}
- (void)qyFunc_openOrCloseRecieveOrder:(QYCLA_SwitchBaseModel *)model layout:(QYCLA_SwitchBaseLayout *)layout isOn:(BOOL)isOn {
    NSString *receive_order_demand_notice_flg = isOn?@"Y":@"N";




    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("receive_order_demand_notice_flg")] = receive_order_demand_notice_flg;

    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
        model.isOn = isOn;
        [layout qyFunc_setLayoutWithModel:model];
        [self.tableView reloadData];
    }];
}



@end
