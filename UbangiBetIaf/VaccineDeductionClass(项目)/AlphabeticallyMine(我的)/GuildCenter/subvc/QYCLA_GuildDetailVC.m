
#import "QYCLA_GuildDetailVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_UserRoomCell.h"
#import "QYCLA_GuildBaseModel.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_GuildEditInfoVC.h"
#import "QYCLA_GuildMemberVC.h"
#import "QYCLA_GuildRoomEarningVC.h"
#import "QYCLA_GuildMemberAddMainVC.h"
#import "QYCLA_UserCertificationController.h"
#import "QYCLA_WebBaseView.h"


@interface QYCLA_GuildDetailVC ()<UITableViewDelegate,UITableViewDataSource,UIScrollViewDelegate>

@property (nonatomic, strong) UITableView *tableView;
@property(nonatomic, strong) NSMutableArray *dataSource;

@property(nonatomic, strong) UIView *headView;

@property(nonatomic, weak) SDAnimatedImageView *guildImg;
@property(nonatomic, weak) UILabel *guildLab;
@property(nonatomic, weak) UILabel *guildIDLab;
@property(nonatomic, weak) UILabel *timeLab;
@property(nonatomic, weak) SDAnimatedImageView *guildLevelImg;
@property(nonatomic, weak) UILabel *guildLevelLab;
@property(nonatomic, weak) UIButton *editBtn;

@property(nonatomic, weak) UILabel *guildnoticeLab;
@property(nonatomic, weak) UILabel *guildcountLab;
@property(nonatomic, weak) UIButton *guildcountBtn;
@property(nonatomic, weak) UIView *guildPeopleView;
@property(nonatomic, weak) UIButton *guildJoinBtn;


@property(nonatomic, strong) QYCLA_GuildDetailModel *infoModel;

@property(nonatomic, copy) NSString *myOrgID;
@end

@implementation QYCLA_GuildDetailVC



- (void)viewDidLoad {
    [super viewDidLoad];
    

    self.view.backgroundColor = [UIColor whiteColor];
    
    UIImageView *bgimg = [[UIImageView alloc]initWithImage:[kIMAGEMake(@"guild_detail_bg")  qyFunc_defaultCapInsetsResizableImage]];
    [self.view addSubview:bgimg];
    [bgimg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.offset(0);
        make.top.mas_equalTo(kNavigationBarHeight);
        make.height.offset(kScaleWidth(230));
    }];
//    UIImageView *bgImg = [[UIImageView alloc]initWithImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
//        graColor.type = QQGradualChangeTypeUpToDown;
//        graColor.fromColor = kColor(0x693EFF);
//        graColor.toColor = kColor(0x9D83F6);
//    } size:CGSizeMake(kWidth, kScaleWidth(210)+kNavigationBarHeight) cornerRadius:QQRadiusZero]];
//    [self.view addSubview:bgImg];
//    bgImg.whc_CenterX(0).whc_TopSpace(0);
    
    
    
    if ([QYCLA_UserDefaults qyFunc_getUserModel].user_organization_id.isNotBlank && ![[QYCLA_UserDefaults qyFunc_getUserModel].user_organization_id isEqualToString:@"0"]){
        self.myOrgID = [QYCLA_UserDefaults qyFunc_getUserModel].user_organization_id;
    }else{
        self.myOrgID = @"";

    }

    [self setupView];
    [self getData];
}

- (void)qyFunc_pushAdd {
    QYCLA_GuildMemberAddMainVC *vc = [QYCLA_GuildMemberAddMainVC new];
    [self.navigationController pushViewController:vc animated:true];
}

- (void)touchEdit {
    QYCLA_GuildEditInfoVC *vc = [QYCLA_GuildEditInfoVC new];
    vc.infoModel = self.infoModel;
    [self.navigationController pushViewController:vc animated:true];
}

- (void)touchPushPeople {
    QYCLA_GuildMemberVC *vc = [QYCLA_GuildMemberVC new];
    vc.organization_id = self.infoModel.organization_id;
    vc.organization_user_id = self.infoModel.organization_user_id;
    vc.is_show_admin_role = self.infoModel.is_show_admin_role;
    vc.dataSource = [NSMutableArray arrayWithArray:self.infoModel.organization_user_list];
    if (self.infoModel.exit_pay_coin > 0) {
        vc.exit_desc = self.infoModel.exit_desc;
        vc.exit_pay_coin = self.infoModel.exit_pay_coin;
    }
    [self.navigationController pushViewController:vc animated:true];
}

- (void)joinOrg:(UIButton *)sender2 {
    
    if (![[QYCLA_UserDefaults qyFunc_getUserModel].user_certification_flg isEqualToString:@"Y"]) {
        
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:@"申请签约公会需通过实名认证" leftTitle:@"取消"  rightRititle:@"实名" rightAction:^{
            QYCLA_UserCertificationController * vc2 = [[QYCLA_UserCertificationController alloc] init];
            UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
            [vc.navigationController pushViewController:vc2 animated:YES];
        }];
        return;
    }
    
    UIView *view = [UIView new];
    view.backgroundColor = [UIColor whiteColor];
    view.size = CGSizeMake(kScaleWidth(300), kScaleWidth(300 + 80));

    UILabel *titleLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    titleLab.text = @"签约须知";
    [view addSubview:titleLab];

    
    QYCLA_WebBaseView *webview = [[QYCLA_WebBaseView alloc] init];
    webview.backgroundColor = [UIColor clearColor];
    webview.webView.backgroundColor = [UIColor clearColor];
    webview.webView.opaque = NO;
    [view addSubview:webview];
    
    
    
    NSString *url = [@"index/joinorghint/" qyFunc_returnWebUrl];
    [webview setUrl:url];

    UIButton *but = [UIButton newBtnByPram:UIColor.whiteColor font:kGlobelMediumFont(14) title:@"申请签约"];
    [but setBackgroundImage:[UIImage backGradualImageBySize:CGSizeMake(200, 40)] forState:UIControlStateNormal];
    [view addSubview:but];

    
    titleLab.whc_CenterX(0).whc_TopSpace(10);
    
    webview.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(40).whc_BottomSpace(65);
    
    but.whc_CenterX(0).whc_BottomSpace(10);
    
    [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:view isClickClose:true];
    
    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [QYCLA_YZEGlobalTool qyFunc_closeLee];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [QYCLA_CommonRequestManager qyFunc_organizationJoinWithID:self.infoModel.organization_id qySucHandler:^(id  _Nonnull responseObject) {
                sender2.hidden = true;
                [Toast showTipsViewWithString:@"申请已提交，等待公会长批准"];
            }];
        });

    }];

    
//    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确认申请加入该公会？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
//    }];
}

- (void)hidebtn {
    if ([self.myOrgID isEqualToString:self.infoModel.organization_id]) {
        self.guildcountBtn.hidden = false;
    }
    if ([self.infoModel.organization_user_role isEqualToString:@"1"]) {
        self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_pushAdd) resourceImage:kHMD("guild_add")];
    }

    if ([self.infoModel.organization_user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        self.editBtn.hidden = false;
        self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_pushAdd) resourceImage:kHMD("guild_add")];
    }
    
    if (!self.myOrgID.isNotBlank) {
        if ([self.infoModel.apply_for_status isEqualToString:kHMD("no_join")]) {

            self.guildJoinBtn.hidden = false;
        }
    }
}

- (void)getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_organizationDetailWithID:self.orgID.isNotBlank?self.orgID:self.myOrgID qySucHandler:^(id  _Nonnull responseObject) {
        QYCLA_GuildDetailModel *model = [QYCLA_GuildDetailModel yy_modelWithDictionary:responseObject];
        weakSelf.infoModel = model;
        [weakSelf refreshView];
        [weakSelf hidebtn];
    }];
}

- (void)refreshView {
    self.gk_navTitle = self.infoModel.organization_name;
    [self.guildImg qyFunc_setImageUserWithUrl:self.infoModel.organization_cover];
    self.guildLab.text = self.infoModel.organization_name;
    
    self.guildnoticeLab.text = self.infoModel.organization_manifesto.isNotBlank?self.infoModel.organization_manifesto:@"这里暂时还没有宣言哦～";

    
    self.timeLab.text = kstrForMat(@"创建时间: ",[self.infoModel.organization_create_time qyFunc_returnDateFromTimeStamp2]);
    self.guildcountLab.text = [NSString stringWithFormat:@"公会成员（%@）",@(self.infoModel.organization_user_list.count).stringValue];
    
    [self.guildPeopleView removeAllSubviews];
    if (self.infoModel.organization_user_list.count > 0) {
        CGFloat left = 0;
        NSInteger index = 0;
        for (Organization_user_list *model in self.infoModel.organization_user_list) {
            index ++;
            if (index > 6) {
                break;
            }
            QYCLA_BUserImageView *imgv = [QYCLA_BUserImageView new];
            imgv.contentMode = UIViewContentModeScaleAspectFill;

            [self.guildPeopleView addSubview:imgv];
            imgv.whc_SizeWH(kScaleWidth(40)).whc_LeftSpace(left).whc_TopSpace(0);
            imgv.layer.cornerRadius = kScaleWidth(20);
            imgv.layer.masksToBounds = true;
            [imgv qyFunc_setImageWithUrl:model.user_avatar];
            left += kScaleWidth(48);
        }
    }
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.headView.height = [self.headView viewWithTag:88888].whc_maxY;
        self.tableView.tableHeaderView = self.headView;
    });
    self.dataSource = self.infoModel.organization_room_list;
    [self.tableView reloadData];
}

- (void)setupView {
    
    [self.view addSubview:self.tableView];
    self.tableView.backgroundColor = [UIColor clearColor];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
    self.tableView.tableHeaderView = self.headView;
    
    
    self.tableView.tableFooterView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(100))];
    
    UIButton *joinBtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:@"申请签约"];
    joinBtn.backgroundColor = kThemeColor;
    joinBtn.layer.cornerRadius = kScaleWidth(20);
    [self.view addSubview:joinBtn];
    joinBtn.whc_Size(kScaleWidth(240), kScaleWidth(40)).whc_CenterX(0).whc_BottomSpace(kScaleWidth(50));
    [joinBtn addTarget:self action:@selector(joinOrg:) forControlEvents:UIControlEventTouchUpInside];
    joinBtn.hidden = true;
    self.guildJoinBtn = joinBtn;
}

- (UIView *)headView{
    if (!_headView) {
        UIView *headView = [UIView new];
        headView.frame = CGRectMake(0, 0, kWidth, kScaleWidth(320));
        _headView = headView;

        SDAnimatedImageView *guildImg = [SDAnimatedImageView new];
        guildImg.contentMode = UIViewContentModeScaleAspectFill;
        kCornerViewBorderRadius(guildImg, 6, 2, kWhiteColor);
        
        UILabel *guildLab = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(20)];

        UILabel *timeLab = [UILabel newLabByColor:[kWhiteColor colorWithAlphaComponent:0.5] font:kGlobelRegularFont(12)];

        UIButton *bit1 = [UIButton new];
        [bit1 setImage:kIMAGEMake(kHMD("user_edit_w")) forState:UIControlStateNormal];

        bit1.hidden = true;
        [bit1 addTarget:self action:@selector(touchEdit) forControlEvents:UIControlEventTouchUpInside];

        UIImageView *bgView = [[UIImageView alloc]initWithImage:[[UIImage imageWithQQCorner:^(QQCorner *corner) {
            corner.fillColor = kWhiteColor;
            corner.radius = QQRadiusMake(kScaleWidth(18), kScaleWidth(18), 0, 0);
        } size:CGSizeMake(kWidth, kScaleWidth(100))] qyFunc_defaultCapInsetsResizableImage]];
        
        
        UIImageView *notibgView = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
            corner.fillColor = kRGBColor(0xffffff, 0.1);
            corner.borderColor = kRGBColor(0xffffff, 0.3);
            corner.borderWidth = 0.5;
            corner.radius = QQRadiusMakeSame(10);
        } size:CGSizeMake(kScaleWidth(343), kScaleWidth(70))]];

        UIImageView *notimg1 = [UIImageView qyFunc_markImageByName:@"guild_notice1"];
        UIImageView *notimg2 = [UIImageView qyFunc_markImageByName:@"guild_notice2"];
        UIImageView *notimg3 = [UIImageView qyFunc_markImageByName:@"guild_notice3"];

        
//        UILabel *notiLab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
//        notiLab1.text = @"公会宣言";

        UILabel *notiLab12 = [UILabel newLabByColor:UIColor.whiteColor font:kGlobelRegularFont(12)];
        notiLab12.numberOfLines = 0;

        UILabel *countLab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
        countLab1.text = @"公会成员";

        UIButton *righBtn = [UIButton new];
        [righBtn setImage:kIMAGEMake(kHMD("app_right")) forState:UIControlStateNormal];

        [righBtn addTarget:self action:@selector(touchPushPeople) forControlEvents:UIControlEventTouchUpInside];
        righBtn.hidden = true;
        
        UIView *peopleView = [UIView new];
        
        UILabel *roomLab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
        roomLab1.text = @"公会房间";
        
        self.guildImg = guildImg;
        self.guildLab = guildLab;
        self.timeLab = timeLab;
        self.editBtn = bit1;
        
        self.guildnoticeLab = notiLab12;
        self.guildcountLab = countLab1;
        self.guildcountBtn = righBtn;
        self.guildPeopleView = peopleView;


        [headView addSubview:guildLab];
        [headView addSubview:guildImg];
        [headView addSubview:timeLab];
        [headView addSubview:bit1];
        [headView addSubview:bgView];
        

        [headView addSubview:notibgView];
        [headView addSubview:notimg1];
        [headView addSubview:notimg2];
        [headView addSubview:notimg3];

        [headView addSubview:notiLab12];
        
        
        
        [headView addSubview:countLab1];
        [headView addSubview:righBtn];
        [headView addSubview:roomLab1];
        [headView addSubview:peopleView];

        guildImg.whc_SizeWH(kScaleWidth(80)).whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(12));
        guildLab.whc_TopSpaceEqualViewOffset(guildImg, kScaleWidth(12)).whc_LeftSpaceToView(15, guildImg);
        
        bit1.whc_CenterYToView(0, guildLab).whc_LeftSpaceToView(5, guildLab).whc_SizeWH(kScaleWidth(11));
        
        timeLab.whc_BottomSpaceEqualViewOffset(guildImg, kScaleWidth(12)).whc_LeftSpaceEqualView(guildLab);
        
        
        bgView.whc_TopSpace(kScaleWidth(200)).whc_CenterX(0).whc_BottomSpace(0);
        
        
        
        notibgView.whc_CenterX(0).whc_TopSpaceToView(kMargin16, guildImg).whc_Size(notibgView.width, notibgView.height);
        notimg1.whc_LeftSpaceEqualViewOffset(notibgView, -4).whc_TopSpaceEqualView(notibgView);
        notimg3.whc_RightSpaceEqualViewOffset(notibgView, 10).whc_TopSpaceEqualViewOffset(notibgView, -3);
        notimg2.whc_TopSpaceEqualViewOffset(notibgView, 6).whc_LeftSpaceToView(1, notimg1);
        notiLab12.whc_LeftSpaceEqualView(notimg2).whc_TopSpaceToView(3, notimg2).whc_RightSpace(kScaleWidth(45)).whc_HeightAuto();
        
        
        
        countLab1.whc_TopSpaceEqualViewOffset(bgView, kScaleWidth(16)).whc_LeftSpace(kMargin16);
        righBtn.whc_RightSpace(kMargin16).whc_CenterYToView(0, countLab1).whc_SizeWH(30);
        
        peopleView.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_Height(kScaleWidth(40)).whc_TopSpaceToView(kScaleWidth(12), countLab1);
        roomLab1.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(20), peopleView);
        
        roomLab1.tag = 88888;
    }
    
    return _headView;
}



- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return CELL_HEIGHT;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSource.count;
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    QYCLA_UserRoomCell *cell = [QYCLA_UserRoomCell qyFunc_cellWithTableView2:tableView];
    Organization_room_list *model = self.dataSource[indexPath.row];
    
    [cell roomSetDatamodel:model.room_cover :model.room_name :model.room_number];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    Organization_room_list *model = self.dataSource[indexPath.row];
    
    if ([self.infoModel.organization_user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        QYCLA_GuildRoomEarningVC *vc = [QYCLA_GuildRoomEarningVC new];
        vc.model = model;
        [self.navigationController pushViewController:vc animated:true];
        return;;
    }
    
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:[NSString stringWithFormat:@"%@",model.room_id] room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel *qyParm_baseModel) {
    }];
}

- (NSMutableArray *)dataSource{
    if (!_dataSource) {
        _dataSource = @[].mutableCopy;
    }
    return _dataSource;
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
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.bounces = false;
    }
    return _tableView;
}




@end
