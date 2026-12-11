
#import "QYCLA_RedEnvelopesGetDetailVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_YZERedEnvelopesGetDetailCell.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_MyBillController.h"
#import "QYCLA_MyCoinController.h"
#import "QYCLA_RoomRedBagModel.h"


@interface QYCLA_RedEnvelopesGetDetailVC ()<UITableViewDelegate,UITableViewDataSource>
@property (strong, nonatomic) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (strong, nonatomic) YZERoomRedBagTakeDetailModel *qyParm_detailModel;

@property (strong, nonatomic) UIView *tableHeaderView;

@property (strong, nonatomic) UIImageView *qyParm_usericonImg;
@property (strong, nonatomic) UILabel *qyParm_usernameLab;
@property (strong, nonatomic) UILabel *qyParm_rednameLab;
@property (strong, nonatomic) UILabel *qyParm_redcoinLab;
@property (strong, nonatomic) UILabel *qyParm_redgetLab;
@property (strong, nonatomic) UILabel *qyParm_redsurplusLab;
@property (strong, nonatomic) QYCLA_CustomButton *qyParm_balanceBtn;


@end

static NSString * const qyParm_MCORedEnvelopesGetDetailCellID = @"QYCLA_YZERedEnvelopesGetDetailCell";
@implementation QYCLA_RedEnvelopesGetDetailVC

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupNav];

    
    [self qyFunc_setUpView];
    [self setupData];
  
    
}

- (void)setupNav{
    self.gk_navTitleColor = kWhiteColor;
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    self.gk_navBackgroundColor = kRed2Color;
    self.gk_backStyle = GKNavigationBarBackStyleWhite;

    self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(pushList) titleColor:[UIColor whiteColor] titleFont:kGlobelRegularFont(14) title:@"我的账单"];
}

- (void)pushList {
    QYCLA_MyBillController *coin = [[QYCLA_MyBillController alloc] init];
    [self.navigationController pushViewController:coin animated:YES];
}
- (void)pushBalance {
    QYCLA_MyCoinController *wallet = [[QYCLA_MyCoinController alloc] init];
    [self.navigationController pushViewController:wallet animated:YES];
}





- (void)qyFunc_setUpView {
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.backgroundColor = kBackgroundColor;
    [tableView registerNib:[UINib nibWithNibName:qyParm_MCORedEnvelopesGetDetailCellID bundle:nil] forCellReuseIdentifier:qyParm_MCORedEnvelopesGetDetailCellID];
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    [self.view addSubview:self.tableHeaderView];
    tableView.whc_TopSpaceToView(0, self.tableHeaderView) .whc_RightSpace(0).whc_LeftSpace(0).whc_BottomSpace(kIsiPhoneX ? 10 : 0);
    
}
- (void)setupData {
    NSDictionary *dic = @{@"t_id":self.t_id};

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/redenvelopet/RedEnvelopeDetail") pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject objectForKey:@"d"];




        YZERoomRedBagTakeDetailModel *model = [YZERoomRedBagTakeDetailModel yy_modelWithJSON:[d yy_modelToJSONString]];
        if (model.list.count > 0) {
            [self.dataSourceArray removeAllObjects];
            [self.dataSourceArray addObjectsFromArray:model.list];
            [self.tableView reloadData];
        }
        self.qyParm_detailModel = model;
        [self refreshView];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}
- (NSString *)getTimeString:(NSInteger)time {

    
    return [NSString stringWithFormat:@"%@秒",@(time).stringValue];
}
- (void)refreshView {
    if (self.qyParm_detailModel.list_count.intValue == 0) {
        NSInteger time = self.qyParm_detailModel.over_time.intValue - self.qyParm_detailModel.start_time.intValue;
        self.qyParm_redgetLab.text = kstrForMat(@"已被领完   花费", [NSString timeChineseformatFromSeconds:time]);
    }else{
        self.qyParm_redgetLab.text = [NSString stringWithFormat:@"已领取%@/%@个红包 共%@/%@",@(self.qyParm_detailModel.list.count).stringValue,@(self.qyParm_detailModel.list_count.intValue+self.qyParm_detailModel.list.count).stringValue,@(self.qyParm_detailModel.money.intValue-self.qyParm_detailModel.surplus_money.intValue).stringValue,self.qyParm_detailModel.money];
        self.qyParm_redsurplusLab.text = [NSString stringWithFormat:@"剩余%@%@",self.qyParm_detailModel.surplus_money,kCoinName];
    }
    

    [_qyParm_usericonImg qyFunc_setImageWithUrl:self.qyParm_detailModel.user_avatar];
    [_qyParm_usernameLab setText:kstrForMat(self.qyParm_detailModel.user_nickname, @"的红包")];
    
    [_qyParm_rednameLab setText:self.qyParm_detailModel.content];
    
    if (self.qyParm_detailModel.my_get_money>0) {
        NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(@(self.qyParm_detailModel.my_get_money).stringValue, kCoinName) color:kColor(0xFFDAB1) font:kGlobelRegularFont(14)];
        [attr yy_setFont:kGlobelMediumFont(48) range:NSMakeRange(0, @(self.qyParm_detailModel.my_get_money).stringValue.length)];
        [_qyParm_redcoinLab setAttributedText:attr];
    }else{
        _qyParm_redcoinLab.hidden = true;
        _qyParm_balanceBtn.hidden = true;
    }
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(68);
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_YZERedEnvelopesGetDetailCell *cell = [tableView dequeueReusableCellWithIdentifier:qyParm_MCORedEnvelopesGetDetailCellID];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    
    YZERoomRedBagTakeUserDetailModel *model = self.dataSourceArray[indexPath.row];
    [cell.qyParm_userImg qyFunc_setImageWithUrl:model.user_avatar];
    [cell.qyParm_timeLab setText:[model.create_time qyFunc_returnChatDateFromTimeStamp]];
    [cell.qyParm_coinLab setText:model.money];
    
    NSMutableAttributedString *attr = [[NSMutableAttributedString alloc] initWithString:[model.luck_user_flg isEqualToString:@"Y"]?kstrForMat(model.user_nickname, @"  运气王"): model.user_nickname];
    if ([model.luck_user_flg isEqualToString:@"Y"]) {




        [attr yy_setColor:kColor(0xFFB440) range:NSMakeRange(model.user_nickname.length, attr.length-model.user_nickname.length)];
    }
    [cell.qyParm_userLab setAttributedText:attr];
    return cell;
}


- (UIView *)tableHeaderView{
    if (!_tableHeaderView) {
        UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, kNavigationBarHeight, kWidth, kScaleWidth(250))];
        [view setBackgroundColor:kRed2Color];
        
        UIImageView *qyParm_img = [UIImageView new];
        [view addSubview:qyParm_img];
        qyParm_img.whc_Size(kScaleWidth(44), kScaleWidth(44)).whc_TopSpace(kMargin16).whc_CenterX(-kScaleWidth(80));
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [qyParm_img qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(21)];
        });
        self.qyParm_usericonImg = qyParm_img;
        
        UIColor *tColor = kColor(0xFFDAB1);
        UILabel *nameL = [UILabel new];
        nameL.textColor = tColor;
        nameL.font = kGlobelMediumFont(16);
        [view addSubview:nameL];
        nameL.whc_LeftSpaceToView(8, qyParm_img).whc_TopSpaceEqualView(qyParm_img);
        self.qyParm_usernameLab = nameL;
        
    
        
        
        UILabel *nameL2 = [UILabel new];
        nameL2.textColor = tColor;
        nameL2.font = kGlobelRegularFont(14);
        [view addSubview:nameL2];
        nameL2.whc_LeftSpaceEqualView(nameL).whc_BottomSpaceEqualView(qyParm_img);
        self.qyParm_rednameLab = nameL2;
        
        UILabel *qyParm_coinLab = [UILabel new];
        [view addSubview:qyParm_coinLab];
        qyParm_coinLab.whc_TopSpaceToView(20, nameL2).whc_CenterX(0);
        self.qyParm_redcoinLab = qyParm_coinLab;
        
        QYCLA_CustomButton *qyParm_balanceBtn = [QYCLA_CustomButton new];
        [qyParm_balanceBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_detail_balance_right")] forState:UIControlStateNormal];

        [qyParm_balanceBtn setTitle:[NSString stringWithFormat:@"已放入%@余额",kCoinName] forState:UIControlStateNormal];
        [qyParm_balanceBtn setTitleColor:tColor forState:UIControlStateNormal];
        [qyParm_balanceBtn.titleLabel setFont:kGlobelRegularFont(10)];
        qyParm_balanceBtn.margin = 3;
        qyParm_balanceBtn.qyParm_customType = YZEGradientTypeLeftToRight;
        [qyParm_balanceBtn addTarget:self action:@selector(pushBalance) forControlEvents:UIControlEventTouchUpInside];
        [view addSubview:qyParm_balanceBtn];
        qyParm_balanceBtn.whc_TopSpaceToView(6, qyParm_coinLab).whc_CenterX(0);
        self.qyParm_balanceBtn = qyParm_balanceBtn;
        
        UIView *bottomView = [UIView new];
        [bottomView setBackgroundColor:[UIColor whiteColor]];
        [view addSubview:bottomView];
        bottomView.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(40));
        
        UILabel *line = [UILabel new];
        line.backgroundColor = kBackgroundColor;
        [view addSubview:line];
        line.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpaceToView(0, bottomView).whc_Height(8);
        
        UIImageView *bgimg = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_getdetail_header_bg")]];

        [view addSubview:bgimg];
        bgimg.whc_BottomSpaceToView(0, line).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(35));
        
        
        UILabel *qyParm_leftLab = [UILabel new];
        qyParm_leftLab.textColor = kTitleColor999;
        qyParm_leftLab.font = kGlobelRegularFont(12);
        [bottomView addSubview:qyParm_leftLab];
        self.qyParm_redgetLab = qyParm_leftLab;
        
        UILabel *qyParm_rightLab = [UILabel new];
        qyParm_rightLab.textColor = kTitleColor999;
        qyParm_rightLab.font = kGlobelRegularFont(12);
        qyParm_rightLab.textAlignment = NSTextAlignmentRight;
        [bottomView addSubview:qyParm_rightLab];
        self.qyParm_redsurplusLab = qyParm_rightLab;
        
        qyParm_rightLab.whc_RightSpace(kMargin16).whc_CenterY(0);
        qyParm_leftLab.whc_LeftSpace(kMargin16).whc_RightSpaceToView(3, qyParm_rightLab).whc_CenterY(0);
        _tableHeaderView = view;
    }
    return _tableHeaderView;
}




- (NSMutableArray *)dataSourceArray{
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end
