
#import "QYCLA_GuildMemberVC.h"
#import "QYCLA_GuildBaseModel.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GuildMemberCell.h"
#import "qyta-Swift.h"

@interface QYCLA_GuildMemberVC ()<UITableViewDelegate,UITableViewDataSource,UITextFieldDelegate>

@property (nonatomic, strong) UITableView *tableView;
@property(nonatomic, assign) BOOL isEdit;

@property(nonatomic, strong) NSMutableArray *searchArr;
@property(nonatomic, weak) GuildMemberManageViewController *manageVC;

@end

@implementation QYCLA_GuildMemberVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navTitle = @"公会成员";
    [self.view addSubview:self.tableView];
   

    if ([self.organization_user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        [self addSearchView];
        
    }else{
        UIButton *botbtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:@"退出公会"];
        botbtn.backgroundColor = kThemeColor;
        botbtn.layer.cornerRadius = kScaleWidth(20);
        [self.view addSubview:botbtn];
        botbtn.whc_Size(kScaleWidth(240), kScaleWidth(40)).whc_CenterX(0).whc_BottomSpace(kScaleWidth(40));
        self.tableView.tableFooterView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(80))];
        [botbtn addTarget:self action:@selector(touchOut) forControlEvents:UIControlEventTouchUpInside];
        [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(kNavigationBarHeight);
            make.left.right.bottom.equalTo(self.view);
        }];
    }
    
    [self handleSearch:@""];
}

- (void)addSearchView {
    CGFloat searchH = kScaleWidth(30);
    UITextField *qyParm_searchTF = [[UITextField alloc] init];
    qyParm_searchTF.clearButtonMode =  UITextFieldViewModeWhileEditing;
    qyParm_searchTF.layer.cornerRadius = searchH*0.5;
    qyParm_searchTF.layer.masksToBounds = YES;
    qyParm_searchTF.textColor = kTitleColor222;
//    qyParm_searchTF.text = @"搜索用户、陪练、房间、标签";
    qyParm_searchTF.placeholder = @"搜索公会用户";

    qyParm_searchTF.font = kGlobelRegularFont(12);
    qyParm_searchTF.leftViewMode = UITextFieldViewModeAlways;
    qyParm_searchTF.returnKeyType = UIReturnKeySearch;
    qyParm_searchTF.backgroundColor = [UIColor whiteColor];
    qyParm_searchTF.delegate = self;
    
    [[NSNotificationCenter defaultCenter]addObserver:self selector:@selector(textFieldTextDidChangeOneCI:)name:UITextFieldTextDidChangeNotification object:qyParm_searchTF];

    
    UIView *leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(43), searchH)];
    qyParm_searchTF.leftView = leftView;
    
    CGFloat searchImageViewW = kScaleWidth(13);
    CGFloat searchImageViewH = kScaleWidth(13);
    CGFloat searchImageViewX = kScaleWidth(17);
    CGFloat searchImageViewY = (searchH - searchImageViewH) * 0.5;
    CGRect searchImageViewF = CGRectMake(searchImageViewX, searchImageViewY, searchImageViewW, searchImageViewH);
    UIImageView *searchImageView = [[UIImageView alloc] init];
    searchImageView.frame = searchImageViewF;
    searchImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("search_base_search")];

    [leftView addSubview:searchImageView];
    
//    [qyParm_searchTF addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
////        [self qyFunc_search];
//    }]];
    
    
    UIView *headView = [UIView new];
    [headView addSubview:qyParm_searchTF];

    qyParm_searchTF.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(6)).whc_Size(kScaleWidth(375 - 32), searchH);
    
    CGFloat height = searchH + kScaleWidth(6 * 2);
    [self.view addSubview:headView];
    headView.whc_TopSpace(kNavigationBarHeight).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(height);
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(height + kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
}

- (void)touchOut {
    MJWeakSelf
    if (self.exit_desc.isNotBlank) {
        UIView *showWaitView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(370))];
        UIImageView *cenImg = [UIImageView qyFunc_markImageByName:@"live_main_list_null"];
        cenImg.contentMode = UIViewContentModeScaleAspectFit;
        [showWaitView addSubview:cenImg];
        cenImg.whc_SizeWH(kScaleWidth(150)).whc_CenterX(0).whc_TopSpace(kScaleWidth(20));
        
        
        UILabel *lab1 = [UILabel new];
        lab1.textAlignment = NSTextAlignmentLeft;
        lab1.numberOfLines = 0;
        NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:self.exit_desc color:kTitleColor222 font:kGlobelMediumFont(14)];
        lab1.attributedText = att1;
        [showWaitView addSubview:lab1];
        
        UIButton *lefBtn2 = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:[NSString stringWithFormat:@"即刻退出（%@%@）",@(self.exit_pay_coin).stringValue,kCoinName]];
        [showWaitView addSubview:lefBtn2];
        lefBtn2.layer.cornerRadius = 20;
        lefBtn2.backgroundColor = kThemeColor;

        
        [lefBtn2 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            [QYCLA_YZEGlobalTool qyFunc_closeLee];
            [weakSelf exitOrgin];
        }];

        UIButton *lefBtn = [UIButton newBtnByPram:kTitleColor666 font:kGlobelMediumFont(14) title:@"取消"];
        [showWaitView addSubview:lefBtn];
        lefBtn.backgroundColor = kBackgroundColor;
        kCornerViewBorderRadius(lefBtn, 20, 0, kThemeColor);
        [lefBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            [QYCLA_YZEGlobalTool qyFunc_closeLee];
        }];
        
        lefBtn.whc_Size(kScaleWidth(250), 40).whc_CenterX(0).whc_BottomSpace(12);
        lefBtn2.whc_SizeEqualView(lefBtn).whc_CenterX(0).whc_BottomSpaceToView(-kMargin16, lefBtn);

        
        [lab1 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.offset(15);
            make.right.offset(-15);
            make.top.mas_equalTo(cenImg.mas_bottom).offset(-10);
            make.bottom.mas_equalTo(lefBtn2.mas_top).offset(4);
        }];
        
//        lab1.whc_CenterX(0).whc_TopSpaceToView(kMargin16, cenImg).whc_BottomSpaceToView(kScaleWidth(20), lefBtn2);

        [QYCLA_YZEGlobalTool qyFunc_showSheetCustomView:showWaitView isClickClose:false];
        return;;
    }
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"是否确认退出公会？" leftTitle:@"取消" rightRititle:@"确认退出" rightAction:^{
        [weakSelf exitOrgin];
    }];
}

- (void)exitOrgin {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_organizationExitWithParameters:@{@"is_pay":@"Y"} qySucHandler:^(id  _Nonnull responseObject) {
        [weakSelf.navigationController popToRootViewControllerAnimated:true];
        [Toast showTipsViewWithString:@"已退出公会"];
    }];
}


- (void)changEdit {
    if (self.isEdit) {
        self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(changEdit) titleColor:kThemeColor titleFont:kGlobelRegularFont(14) title:@"管理"];
        self.isEdit = false;
    }else{
        self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(changEdit) titleColor:kThemeColor titleFont:kGlobelRegularFont(14) title:@"完成"];
        self.isEdit = true;
    }
    [self.tableView reloadData];
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(88);
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.searchArr.count;
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    QYCLA_GuildMemberCell *cell = [QYCLA_GuildMemberCell qyFunc_cellWithTableView:tableView];
    Organization_user_list *model = self.searchArr[indexPath.row];
    
    if ([self.organization_user_id isEqualToString:model.user_id]) {
        cell.qyParm_mainLabel.hidden = false;
    }else{
        cell.qyParm_mainLabel.hidden = true;
    }
    [cell cellsetDataModel:model];
    
    MJWeakSelf
    [cell setDeleteMember:^{
        [weakSelf deleteMem:indexPath.row];
    }];
    [cell setSetMemberMgr:^{
        [weakSelf setMemberMgr:indexPath.row];
    }];
    [cell setClickManage:^{
        [weakSelf manageClick:indexPath.row];
    }];
    return cell;
}

- (void)deleteMem:(NSInteger )index {
    MJWeakSelf
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"是否将该成员移出公会？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
        Organization_user_list *model = self.searchArr[index];
        [QYCLA_CommonRequestManager qyFunc_organizationRemoveWithID:model.user_id qySucHandler:^(id  _Nonnull responseObject) {
            for (Organization_user_list *model2 in self.dataSource) {
                if([model2.user_id isEqualToString:model.user_id]){
                    [self.dataSource removeObject:model2];
                    break;
                }
            }
            
            [weakSelf.searchArr removeObjectAtIndex:index];
            [weakSelf.tableView deleteRow:index inSection:0 withRowAnimation:UITableViewRowAnimationFade];
            [weakSelf.manageVC dismissViewControllerAnimated:YES completion:nil];
        }];
    }];
}

- (void)setMemberMgr:(NSInteger )index {
    Organization_user_list *model = self.searchArr[index];

    NSMutableDictionary *parm = @{@"organization_id":self.organization_id,@"role_user_id":model.user_id,@"role_id":@"100"}.mutableCopy;
    
    NSString *tips = @"设为管理员？";
    if([model.user_role isEqualToString:@"100"]){
        tips = @"取消管理员？";
        parm[@"role_id"] = @"0";
    }
    MJWeakSelf
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:kstrForMat(@"是否将该成员", tips)  leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
        [QYCLA_CommonRequestManager qyFunc_organizationSetMgrWithParm:parm qySucHandler:^(id  _Nonnull responseObject) {
            
            if([model.user_role isEqualToString:@"100"]){
                model.user_role = @"0";
            }else{
                model.user_role = @"100";
            }
            [weakSelf.tableView reloadRow:index inSection:0 withRowAnimation:UITableViewRowAnimationNone];
            weakSelf.manageVC.userModel = model;
        }];
    }];
}

- (void)setrRedPacket:(NSInteger )index {
    MJWeakSelf
    Organization_user_list *model = self.searchArr[index];
    NSString *red_envelope_flag = @"1";
    NSString *organization_red_envelope_flag = @"Y";
    if ([model.organization_red_envelope_flag isEqualToString:@"Y"]) {
        red_envelope_flag = @"0";
        organization_red_envelope_flag = @"N";
    }
    
    NSDictionary *parameters = @{@"organization_id" : self.organization_id,
                                 @"organization_user_id" : model.user_id,
                                 @"red_envelope_flag" : red_envelope_flag};
    [QYCLA_CommonRequestManager qyFunc_organizationRedEnvelope:parameters qySucHandler:^(id  _Nonnull responseObject) {
        model.organization_red_envelope_flag = organization_red_envelope_flag;
        [weakSelf.tableView reloadRow:index inSection:0 withRowAnimation:UITableViewRowAnimationNone];
        weakSelf.manageVC.userModel = model;
    }];
}

- (void)manageClick:(NSInteger )index {
    Organization_user_list *model = self.searchArr[index];
    GuildMemberManageViewController *vc = [[GuildMemberManageViewController alloc] init];
    vc.enableManageRedPacket = [model.is_show_red_envelope_role isEqualToString:@"Y"];
    vc.enableManageAdmin = [self.is_show_admin_role isEqualToString:@"Y"];
    vc.userModel = model;
    MJWeakSelf
    vc.manageHandle = ^() {
        [weakSelf setMemberMgr:index];
    };
    vc.removeHandle = ^() {
        [weakSelf deleteMem:index];
    };
    vc.redPacketHandle = ^() {
        [weakSelf setrRedPacket:index];
    };
    [self presentViewController:vc animated:YES completion:nil];
    self.manageVC = vc;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    Organization_user_list *model = self.searchArr[indexPath.row];
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:model.user_id];
}


- (void)textFieldTextDidChangeOneCI:(NSNotification *)notification{
    UITextField *textfield = [notification object];
    NSString *text = textfield.text;
    
    [self handleSearch:text];
}

- (void)handleSearch:(NSString *)text{
    
    if(!text.isNotBlank){
        self.searchArr = self.dataSource.mutableCopy;
    }else{
        NSMutableArray *arr = [NSMutableArray array];
        for (Organization_user_list *model in self.dataSource) {
            if([model.user_nickname containsString:text]||[model.user_number containsString:text]){
                [arr addObject:model];
            }
        }
        self.searchArr = arr;
    }
    [self.tableView reloadData];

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
    }
    return _tableView;
}

-(void)dealloc{
    [[NSNotificationCenter defaultCenter]removeObserver:self];
}

@end

