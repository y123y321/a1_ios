
#import "SWEET_WQWLogoutVC.h"

#import "WHC_AutoLayout.h"
#import "LEEAlert.h"
#import "AppDelegate+Logout.h"

@interface kLogoutCell : UITableViewCell
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

@property(nonatomic, weak) UILabel *qyParm_topLab;
@property(nonatomic, weak) UILabel *topLab2;
@end

static NSString *const reuseId = @"kLogoutCell";
@implementation kLogoutCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    kLogoutCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    if (!cell) {
        cell = [[kLogoutCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self qyFunc_setUpCell];
    }
    return self;
    
}

- (void)qyFunc_setUpCell {
    UIView *view = [UIView new];
    view.backgroundColor = kTitleColor222;
    [self.contentView addSubview:view];
    view.whc_LeftSpace(kMargin16+kMargin16).whc_TopSpace(kMargin16).whc_Size(5, 5);
    view.layer.cornerRadius = 2.5;
    
    UILabel *lab = [UILabel new];
    lab.textColor = kTitleColor222;
    lab.font = kRegularF14;
    [self.contentView addSubview:lab];
    lab.whc_CenterYToView(0, view).whc_LeftSpaceToView(10, view).whc_RightSpace(kMargin16);
    
    UILabel *lab2 = [UILabel new];
    lab2.textColor = kTitleColor999;
    lab2.font = kRegularF14;
    lab2.numberOfLines = 0;
    [self.contentView addSubview:lab2];
    lab2.whc_TopSpaceToView(5, lab).whc_LeftSpaceEqualView(lab).whc_RightSpace(kMargin16).whc_HeightAuto();

    self.qyParm_topLab = lab;
    self.topLab2 = lab2;

}

@end




@interface SWEET_WQWLogoutVC ()<UITableViewDelegate,UITableViewDataSource>
@property(nonatomic, strong) UITableView *tableView;
@property(nonatomic, strong) NSArray *dataArray;
@end

@implementation SWEET_WQWLogoutVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    self.gk_navTitle = @"账号注销";
    
    [self setupUI];
    
    [self getData];
}

- (void)getData {
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/writtenOffInfo") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *arr = [[responseObject objectForKey:@"d"] objectForKey:kHMD("message")];



        weakSelf.dataArray = arr;
        [weakSelf.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];

}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.dataArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    kLogoutCell *cell = [kLogoutCell qyFunc_cellWithTableView:tableView];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    
    NSDictionary *dic = self.dataArray[indexPath.row];

    cell.qyParm_topLab.text = [dic objectForKey:kHMD("title")];

    cell.topLab2.text =[dic objectForKey:@"content"];



    return cell;
}
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return [kLogoutCell whc_CellHeightForIndexPath:indexPath tableView:tableView];
}


- (void)setupUI {
    
    UIButton *but = [UIButton new];
    [but.titleLabel setFont:kGlobelRegularFont(14)];
    [but setTitle:@"已清楚风险，确定继续" forState:UIControlStateNormal];
    [but setBackgroundColor:kThemeColor];
    [but setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [self.view addSubview:but];
    
    but.whc_BottomSpace(50).whc_Width(300).whc_Height(44).whc_CenterX(0);
    but.layer.cornerRadius = 15;

    UILabel *lab1 = [UILabel new];
    [self.view addSubview:lab1];
    lab1.whc_LeftSpace(kMargin16).whc_TopSpace(kNavigationBarHeight).whc_Height(55);
    lab1.attributedText = [QYCLA_YZEGlobalTool qyFunc_markString:@"注销账号有以下风险" color:kTitleColor999 font:kGlobelRegularFont(14)];
    
    UITableView *tab = [UITableView new];
    tab.delegate = self;
    tab.dataSource = self;
    tab.bounces = false;
    tab.separatorStyle = UITableViewCellSeparatorStyleNone;
    
    [self.view addSubview:tab];
    self.tableView = tab;
    tab.whc_TopSpaceToView(0, lab1).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpaceToView(-5, but);
    
    
    UIView *sucView = [UIView new];
    sucView.backgroundColor = [UIColor whiteColor];
    [self.view addSubview:sucView];
    [sucView whc_AutoSize:0 top:0 right:0 bottom:0];
    sucView.hidden = true;
    
    
    UILabel *lab = [UILabel new];
    lab.textAlignment = NSTextAlignmentCenter;
    lab.numberOfLines = 0;
    [sucView addSubview:lab];
    
    NSMutableAttributedString *qyParm_str = [QYCLA_YZEGlobalTool qyFunc_markString:@"账号已注销\n\n" color:kTitleColor222 font:kRegularF14];
    [qyParm_str appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"感谢您对派对的支持！如需再次\n使用派对需重新注册或使用手机号快速登录" color:kTitleColor999 font:kRegularF14]];
    lab.attributedText =qyParm_str;
    
    
    lab.whc_CenterY(-40).whc_CenterX(0);
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(@"账号已注销")];
    [sucView addSubview:img];
    img.whc_BottomSpaceToView(-40, lab).whc_CenterX(0);
    
    kWeakObj(self);

    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        kStrongObj(self)
        LEEAlert.alert.config.LeeTitle(@"温馨提示")
        .LeeContent(@"账号一旦注销，无法登录，且会解除第三方账号的绑定关系")
        .LeeAction(@"取消", nil)
        .LeeAction(@"确定", ^{
            
            [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/writtenOff") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

                sucView.hidden = false;
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    [self qyFunc_sureToLogout];
                });
            } qyFiaHandler:^(NSError * _Nonnull error) {
            } showLoading:true];

            
        })
        .LeeShow();

    }];

}



- (void)qyFunc_sureToLogout {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_kLogoutAccount pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        [(AppDelegate *)[UIApplication sharedApplication].delegate qyFunc_logoutWithTips:@""];



    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];

}


@end
