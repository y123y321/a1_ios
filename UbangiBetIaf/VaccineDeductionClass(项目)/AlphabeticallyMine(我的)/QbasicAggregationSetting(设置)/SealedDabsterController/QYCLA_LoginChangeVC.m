
#import "QYCLA_LoginChangeVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GradientButton.h"
#import "AccountTableViewCell.h"
#import "QYCLA_LoginController.h"
#import "AppDelegate+Logout.h"
#import "QYCLA_NavigationController.h"
#import "AppDelegate+Root.h"


@interface QYCLA_LoginChangeVC ()<UITableViewDelegate,UITableViewDataSource>
@property (nonatomic,strong) UITableView *tableView;
@property (nonatomic,strong) NSMutableArray *cacheArray;
@end

@implementation QYCLA_LoginChangeVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kWhiteColor;
    self.gk_navTitle = @"";
    self.gk_navRightBarButtonItem =[UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(fotget:) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"管理"];
    [self setupView];
    self.cacheArray = [NSMutableArray array];
    
    YYCache *cache = [YYCache cacheWithName:kAppCache];
    if ([cache containsObjectForKey:kUserModelCache]) {
        self.cacheArray = (NSMutableArray *)[cache objectForKey:kUserModelCache];
        for (QYCLA_UserModel * model in self.cacheArray) {
            if ([model.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]){
                model.selete = true;
            }else{
                model.selete = false;
            }
            model.isDelete = false;
        }
    }
    [self.tableView reloadData];
}

-(void)fotget:(UIButton *)button{
    
    button.selected = !button.selected;
    if (button.selected){
        for (QYCLA_UserModel * model in self.cacheArray) {
            if ([model.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]){
                model.isDelete = false;
            }else{
                model.isDelete = true;
            }
        }
    }else{
        for (QYCLA_UserModel * model in self.cacheArray) {
            model.isDelete = false;
        }
    }
    [self.tableView reloadData];

}

- (void)setupView {
    
    UIView *headView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(200))];
    headView.backgroundColor = [UIColor whiteColor];
    
    UIImageView *img = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"screen_one_icon"]];
    img.contentMode = UIViewContentModeScaleAspectFill;
    [headView addSubview:img];
    [img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(100));
        make.top.offset(kScaleWidth(37));
        make.centerX.offset(0);
    }];
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelSemiboldFont(17)];
    lab1.text = @"轻触头像切换账号";
    [headView addSubview:lab1];
    [lab1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(img.mas_bottom).offset(kScaleWidth(24));
        make.centerX.offset(0);
        make.height.offset(kScaleWidth(30));
    }];
    
    self.tableView.tableHeaderView = headView;
    
    UIView *footView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(80))];
    footView.backgroundColor = [UIColor whiteColor];
    [footView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [self pushToLoginVC];
    }]];
    
    UIView *footBgView = [[UIView alloc] init];
    footBgView.backgroundColor = kColor(0xF4F5FA);
    footBgView.layer.cornerRadius = kScaleWidth(5);
    [footView addSubview:footBgView];
    [footBgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(5);
        make.left.offset(20);
        make.right.offset(-20);
        make.height.offset(kScaleWidth(70));
    }];
    
    UIImageView *addImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"account_add_photo"]];
    addImg.contentMode = UIViewContentModeScaleAspectFill;
    [footBgView addSubview:addImg];
    [addImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(37));
        make.left.offset(kScaleWidth(16));
        make.centerY.offset(0);
    }];
    
        
    UILabel *addAccountLab = [UILabel newLabByColor:kColor(0x909090) font:kGlobelSemiboldFont(15)];
    addAccountLab.text = @"添加账号";
    [footBgView addSubview:addAccountLab];
    [addAccountLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(addImg.mas_right).offset(kScaleWidth(12));
        make.centerY.offset(0);
        make.height.offset(kScaleWidth(30));
    }];
    
    self.tableView.tableFooterView = footView;
}


-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.cacheArray.count;
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(80);
}
-(CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section{
    return 0.00001;
}
-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return 0.00001;
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    AccountTableViewCell * cell = [tableView dequeueReusableCellWithIdentifier:@"AccountTableViewCell" forIndexPath:indexPath];
    
    QYCLA_UserModel * model = [self.cacheArray ls_objectAtIndex:indexPath.row];
    cell.model = model;
    kWeakSelf
    cell.deleteClick = ^{
        
        [weakSelf.cacheArray removeObjectAtIndex:indexPath.row];
        [weakSelf.tableView reloadData];
        
        YYCache *cache = [YYCache cacheWithName:kAppCache];
        if ([cache containsObjectForKey:kUserModelCache]) {
            NSMutableArray *array = (NSMutableArray *)[cache objectForKey:kUserModelCache];
            for (QYCLA_UserModel * userModel in array) {
                if ([userModel.user_id isEqualToString:model.user_id]){
                    [self.cacheArray removeObject:model];
                }
            }
            [cache removeObjectForKey:kUserModelCache];
            [cache setObject:self.cacheArray forKey:kUserModelCache];
        }
        
    };
    return cell;
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    //样式更改
    QYCLA_UserModel * currentModel = [self.cacheArray ls_objectAtIndex:indexPath.row];
    if (currentModel.isDelete || currentModel.selete) {
        return;
    }
   
    if (currentModel.key_id.length != 32) {
        [self pushToLoginVC];
        return;
    }

    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    dic[@"key_id"] = currentModel.key_id;
    dic[@"push_platform"] = @"jpush";
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"account/login/switchAccount" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        //退出IM消息推送
        NSDictionary *data = [responseObject valueForKey:@"d"];
        if ([data[@"key_id"] length] == 32) {
            [(AppDelegate *)[UIApplication sharedApplication].delegate quiteIM];
            
            for (QYCLA_UserModel * model in self.cacheArray) {
                if ([model.user_id isEqualToString:currentModel.user_id]){
                    model.selete = true;
                }else{
                    model.selete = false;
                }
            }
            [self.tableView reloadData];
            
            QYCLA_UserModel *qyParm_userModel = [QYCLA_UserModel qyFunc_modelWithJson:data];
            [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
            [QYCLA_CommonRequestManager qyFunc_getConfigInfoWithSuccessHandler:^{
            }];
            [QYCLA_YZEGlobalTool qyFunc_autoChooseRoot];
        }
        
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        [self pushToLoginVC];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:true];
    
        
  
}
-(void)pushToLoginVC{
    QYCLA_LoginController *login = [[QYCLA_LoginController alloc] init];
    login.changeAccount = true;
    [self.navigationController pushViewController:login animated:YES];
}
-(UITableView *)tableView{
    if (!_tableView){
        UITableView *tableView = [[UITableView alloc] init];
        tableView.delegate = self;
        tableView.dataSource = self;
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        tableView.showsVerticalScrollIndicator = false;
        [tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:kHMD("cell11")];
        tableView.backgroundColor = [UIColor whiteColor];
        [self.view addSubview:tableView];
        [tableView registerNib:[UINib nibWithNibName:@"AccountTableViewCell" bundle:nil] forCellReuseIdentifier:@"AccountTableViewCell"];
        _tableView = tableView;
        
        [tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(self.view);
            make.top.equalTo(self.gk_navigationBar.mas_bottom);
        }];
    }
    return _tableView;
}
@end


