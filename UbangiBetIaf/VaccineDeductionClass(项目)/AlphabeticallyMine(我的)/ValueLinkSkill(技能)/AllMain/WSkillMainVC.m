
#import "WSkillMainVC.h"
#import "SDCycleScrollView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_SkillModel.h"
#import "WSkillLevelMainVC.h"
#import "QYCLA_XZGodIncomeListVC.h"
#import "WSkillMybossRkVC.h"
#import "QYCLA_TaskBaseCell.h"

@interface WSkillMainVC ()<SDCycleScrollViewDelegate,UITableViewDelegate,UITableViewDataSource>
@property (strong, nonatomic) SDCycleScrollView *qyParm_adView;
@property (strong, nonatomic) NSMutableArray *arr;

@property (strong, nonatomic) UIImageView *qyParm_leftImgView;

@property(nonatomic, strong) NSArray <UIButton *> *boosBtnArray;
@property(nonatomic, strong) NSArray <UIButton *> *coinBtnArray;
@property(nonatomic, strong) UILabel *qyParm_totalCoinLab;

@property(nonatomic, strong) XZSkillMyInfoModel *qyParm_infoModel;


@property(nonatomic, strong) NSMutableArray *dataSource;
@property (nonatomic, strong) UITableView *tableView;

@end

@implementation WSkillMainVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navTitle = @"小耳朵专属";
    self.arr = @[].mutableCopy;
    [self qyFunc_setupUI];
    [self qyFunc_getBannerData];
    [self qyFunc_getData];
}


- (void)qyFunc_getData {
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSKillMyInfo pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];


        XZSkillMyInfoModel *model = [XZSkillMyInfoModel yy_modelWithJSON:[data yy_modelToJSONString]];
        weakSelf.qyParm_infoModel = model;
        [weakSelf refreshView];
        [weakSelf refreshHeight];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/getTechnicianTask") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *data = [responseObject valueForKey:@"d"];

        NSArray *list = data[@"list"];

        list = [NSArray yy_modelArrayWithClass:[XZSkillMyInfoModel class] json:list.yy_modelToJSONString];
        [weakSelf.dataSource removeAllObjects];
        [weakSelf.dataSource addObjectsFromArray:list];
        [weakSelf.tableView reloadData];
        CGFloat heig = 0;
        heig =  heig + list.count * kScaleWidth(80);
        weakSelf.tableView.whc_Height(heig);
        [weakSelf refreshHeight];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

- (void)refreshHeight {
    UIScrollView *scrv = [self.view viewWithTag:999];
    UIView *view1 = [scrv viewWithTag:87987897];
    [scrv layoutIfNeeded];
    scrv.contentSize = CGSizeMake(kWidth, view1.whc_maxY+15);
}

- (void)detailClick {

}


- (void)qyFunc_setupUI {
    UIScrollView *scrView = [UIScrollView new];
    [self.view addSubview:scrView];
    scrView.contentSize = CGSizeMake(kWidth, kHeight);
    [scrView whc_AutoSize:0 top:0 right:0 bottom:0];
    
    [scrView addSubview:self.qyParm_adView];
    self.qyParm_adView.whc_LeftSpace(kMargin16).whc_Width(floor(kScaleWidth(343))).whc_TopSpace(-kScaleWidth(8)).whc_Height(0);
    

    UIView *view = [UIView new];
    view.backgroundColor = kWhiteColor;
    kCornerViewBorderRadius(view, kScaleWidth(12), 0, kWhiteColor);
    view.userInteractionEnabled = true;
    MJWeakSelf
    [view addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
        WSkillLevelMainVC *vc = [WSkillLevelMainVC new];
        [weakSelf.navigationController pushViewController:vc animated:true];
    }]];
    [scrView addSubview:view];
    view.whc_Size(kScaleWidth(343), kScaleWidth(100)).whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(16), self.qyParm_adView);
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(12)];
    [view addSubview:lab1];
    lab1.whc_LeftSpace(kScaleWidth(16)).whc_TopSpace(kScaleWidth(8));
    UIImageView *right23 = [UIImageView qyFunc_markImageByName:kHMD("right_new")];
    [view addSubview:right23];
    right23.whc_RightSpace(kMargin16).whc_CenterYToView(0, lab1).whc_SizeWH(kScaleWidth(12));
    UILabel *line = [UILabel new];
    line.backgroundColor = kLineColor;
    [view addSubview:line];
    line.whc_TopSpace(kScaleWidth(33)).whc_Height(1).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16);
    QYCLA_BUserImageView *user = [QYCLA_BUserImageView new];
    user.contentMode = UIViewContentModeScaleAspectFill;

    user.layer.cornerRadius = kScaleWidth(16);
    user.layer.masksToBounds = true;
    [view addSubview:user];
    user.whc_SizeWH(kScaleWidth(32)).whc_LeftSpace(kMargin16).whc_TopSpaceToView(kMargin16, line);
    UILabel *userlab = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    [view addSubview:userlab];
    userlab.whc_CenterYToView(0, user).whc_LeftSpaceToView(13, user);
    
    UIImageView *qyParm_leftImgView = [[UIImageView alloc] init];
    [view addSubview:qyParm_leftImgView];
    
    qyParm_leftImgView.whc_RightSpace(kMargin16).whc_CenterYToView(0, userlab);
    self.qyParm_leftImgView = qyParm_leftImgView;

    
    lab1.text = @"小耳朵等级";

    QYCLA_UserModel *usermodel = [QYCLA_UserDefaults qyFunc_getUserModel];
    [user qyFunc_setImageWithUrl:usermodel.user_avatar];
    userlab.text = usermodel.user_nickname;
    
    
    
    UIView *view2 = [self backBossView];
    view2.backgroundColor = kThemeColor;
    kCornerViewBorderRadius(view2, kScaleWidth(12), 0, kWhiteColor);
    view2.userInteractionEnabled = true;
    [view2 addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
        WSkillMybossRkVC *vc = [WSkillMybossRkVC new];
        [weakSelf.navigationController pushViewController:vc animated:true];
    }]];
    [scrView addSubview:view2];
    view2.whc_Size(kScaleWidth(343), kScaleWidth(127)).whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(16), view);

    
    UIView *view3 = [self backCoinView];
    view3.backgroundColor = kThemeColor;
    kCornerViewBorderRadius(view3, kScaleWidth(12), 0, kWhiteColor);
    view3.userInteractionEnabled = true;
    [view3 addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
        QYCLA_XZGodIncomeListVC *vc = [QYCLA_XZGodIncomeListVC new];
        [weakSelf.navigationController pushViewController:vc animated:true];
    }]];
    [scrView addSubview:view3];
    view3.whc_Size(kScaleWidth(343), kScaleWidth(172)).whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(16), view2);

    UILabel *moreLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    [scrView addSubview:moreLab];
    moreLab.text = @"更多服务";

    
    UILabel *dayLab = [UILabel new];
    [scrView addSubview:dayLab];
    NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:@"每日任务 " color:kTitleColor222 font:kGlobelRegularFont(14)];
    [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"（奖励以%@形式发放到钱包）",kDotName] color:kTitleColor999 font:kGlobelRegularFont(10)]];
    dayLab.attributedText = att1;;
    dayLab.whc_TopSpaceToView(kMargin16, view3).whc_LeftSpace(kScaleWidth(16));
    [scrView addSubview:self.tableView];
    self.tableView.whc_TopSpaceToView(kScaleWidth(8), dayLab).whc_LeftSpace(kMargin16).whc_Width(kWidth-kMargin16*2).whc_Height(0);
    
    moreLab.whc_TopSpaceToView(kMargin16, self.tableView).whc_LeftSpace(kScaleWidth(16));
    
    moreLab.tag = 888;
    scrView.tag = 999;
}

- (UIView *)backCoinView {

    UIView *view2 = [UIView new];
    
    UILabel *lab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    lab1.text = @"累计收益（RMB）";
    [view2 addSubview:lab1];

    
    UILabel *lab2 = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(16)];
    [view2 addSubview:lab2];
    lab2.text = kHMD("0.00");


    self.qyParm_totalCoinLab = lab2;

    UILabel *right23 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    [view2 addSubview:right23];
    right23.text = @"收益明细";


    UILabel *line = [UILabel new];
    line.backgroundColor = [kLineColor colorWithAlphaComponent:0.5];
    [view2 addSubview:line];

    

    UIView *bgCtView1 = [[UIView alloc] init];
    [view2 addSubview:bgCtView1];

    lab1.whc_TopSpace(kScaleWidth(16)).whc_LeftSpace(kScaleWidth(16));
    lab2.whc_TopSpaceToView(kScaleWidth(8), lab1).whc_LeftSpaceEqualView(lab1);
    right23.whc_RightSpace(kMargin16).whc_CenterYToView(0, lab1);
    line.whc_TopSpace(kScaleWidth(70)).whc_Height(1).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16);

    bgCtView1.whc_TopSpaceToView(5, line).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(100));

    NSArray *titls = @[@"今日收益\n0.00",@"本周收益\n0.00",@"上周收益\n0.00"];
    NSMutableArray *arr = [NSMutableArray array];
    [titls enumerateObjectsUsingBlock:^(NSString *obj, NSUInteger idx, BOOL * _Nonnull stop) {

        UIButton *defaultBtn = [[UIButton alloc] init];
        defaultBtn.tag = idx;
        [defaultBtn setTitleColor:kWhiteColor forState:(UIControlStateNormal)];
        defaultBtn.titleLabel.numberOfLines = 0;
        defaultBtn.titleLabel.textAlignment = NSTextAlignmentCenter;
        [defaultBtn.titleLabel setFont:kGlobelMediumFont(16)];
        [arr addObject:defaultBtn];
        [bgCtView1 addSubview:defaultBtn];
    }];
    self.coinBtnArray = arr;

    [bgCtView1.subviews mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:kScaleWidth(0) leadSpacing:kScaleWidth(0) tailSpacing:kScaleWidth(0)];
    [bgCtView1.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(bgCtView1);
    }];

    UILabel *line1 = [UILabel new];
    line1.backgroundColor = [kBackgroundColor colorWithAlphaComponent:0.5];
    [bgCtView1 addSubview:line1];
    UILabel *line12 = [UILabel new];
    line12.backgroundColor = [kBackgroundColor colorWithAlphaComponent:0.5];
    [bgCtView1 addSubview:line12];
    line1.whc_Size(1, kScaleWidth(20)).whc_CenterY(0).whc_RightSpaceToView(0, [bgCtView1 viewWithTag:1]);
    line12.whc_Size(1, kScaleWidth(20)).whc_CenterY(0).whc_LeftSpaceToView(0, [bgCtView1 viewWithTag:1]);

    
    return view2;
}
- (UIView *)backBossView {
    UIView *view2 = [UIView new];
    
    UILabel *lab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    lab1.text = @"我的老板";
    [view2 addSubview:lab1];

    UIImageView *right23 = [[UIImageView alloc]initWithImage:[kIMAGEMake(kHMD("right_new")) imageChangeColor:kWhiteColor]];
    [view2 addSubview:right23];

    
    UILabel *line = [UILabel new];
    line.backgroundColor = [kLineColor colorWithAlphaComponent:0.5];
    [view2 addSubview:line];

    UIView *bgCtView1 = [[UIView alloc] init];
    [view2 addSubview:bgCtView1];

    lab1.whc_TopSpace(kScaleWidth(11)).whc_LeftSpace(kScaleWidth(16));
    right23.whc_RightSpace(kMargin16).whc_CenterYToView(0, lab1).whc_SizeWH(kScaleWidth(12));
    line.whc_TopSpace(kScaleWidth(36)).whc_Height(1).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16);

    bgCtView1.whc_TopSpaceToView(0, line).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(90));
  
    NSArray *titls = @[@"服务老板总数\n0",@"本周服务老板\n0",@"本周新增老板\n0"];
    NSMutableArray *arr = [NSMutableArray array];
    [titls enumerateObjectsUsingBlock:^(NSString *obj, NSUInteger idx, BOOL * _Nonnull stop) {

        UIButton *defaultBtn = [[UIButton alloc] init];
        defaultBtn.tag = idx;
        [defaultBtn setTitleColor:kWhiteColor forState:(UIControlStateNormal)];
        defaultBtn.titleLabel.numberOfLines = 0;
        defaultBtn.titleLabel.textAlignment = NSTextAlignmentCenter;
        [defaultBtn.titleLabel setFont:kGlobelMediumFont(16)];
        [arr addObject:defaultBtn];
        [bgCtView1 addSubview:defaultBtn];
    }];
    self.boosBtnArray = arr;

    [bgCtView1.subviews mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:kScaleWidth(0) leadSpacing:kScaleWidth(0) tailSpacing:kScaleWidth(0)];
    [bgCtView1.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(bgCtView1);
    }];

    UILabel *line1 = [UILabel new];
    line1.backgroundColor = [kBackgroundColor colorWithAlphaComponent:0.5];
    [bgCtView1 addSubview:line1];
    UILabel *line12 = [UILabel new];
    line12.backgroundColor = [kBackgroundColor colorWithAlphaComponent:0.5];
    [bgCtView1 addSubview:line12];
    line1.whc_Size(1, kScaleWidth(20)).whc_CenterY(0).whc_RightSpaceToView(0, [bgCtView1 viewWithTag:1]);
    line12.whc_Size(1, kScaleWidth(20)).whc_CenterY(0).whc_LeftSpaceToView(0, [bgCtView1 viewWithTag:1]);

    
    return view2;
}

- (void)refreshView {
    self.qyParm_totalCoinLab.text = [NSString stringWithFormat:kHMD("%.2lf"),self.qyParm_infoModel.user_technician_total_dot];

    [self qyFunc_setButtonArributedWithButton:self.coinBtnArray[0] totalString:@"今日收益" rangeString:[NSString stringWithFormat:@"%.2lf",self.qyParm_infoModel.today_dot]];
    [self qyFunc_setButtonArributedWithButton:self.coinBtnArray[1] totalString:@"本周收益" rangeString:[NSString stringWithFormat:@"%.2lf",self.qyParm_infoModel.week_dot]];
    [self qyFunc_setButtonArributedWithButton:self.coinBtnArray[2] totalString:@"上周收益" rangeString:[NSString stringWithFormat:@"%.2lf",self.qyParm_infoModel.last_week_dot]];
    
    

    [self qyFunc_setButtonArributedWithButton:self.boosBtnArray[0] totalString:@"服务老板总数" rangeString:self.qyParm_infoModel.total_service];
    [self qyFunc_setButtonArributedWithButton:self.boosBtnArray[1] totalString:@"本周服务老板" rangeString:self.qyParm_infoModel.week_service];
    [self qyFunc_setButtonArributedWithButton:self.boosBtnArray[2] totalString:@"本周新增老板" rangeString:self.qyParm_infoModel.week_add];
    
    self.qyParm_leftImgView.image = [UIImage imageNamed:[self.qyParm_infoModel.technician_user_level.technician_user_level qyFunc_returnSkillLevelImageName]];

    
    UIScrollView *scrv = [self.view viewWithTag:999];
    UIView *last = [scrv viewWithTag:888];
    
    if (self.qyParm_infoModel.url_list.count > 0) {
        UIView *view2 = [UIView new];
        view2.backgroundColor = kWhiteColor;
        view2.layer.cornerRadius = 12;
        [scrv addSubview:view2];
        view2.tag = 87987897;
        
        CGFloat y = 0;
        CGFloat heig = kScaleWidth(50);
        MJWeakSelf
        for (int i = 0; i<self.qyParm_infoModel.url_list.count; i++) {
            NSDictionary *dic = self.qyParm_infoModel.url_list[i];
            UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kRegularF14];
            lab1.text = [dic objectForKey:kHMD("title")];

            UIImageView *img2 = [UIImageView qyFunc_markImageByName:kHMD("icon_right")];
            UIView *view1 = [UIView new];
            [view1 addSubview:lab1];
            [view1 addSubview:img2];
            img2.whc_CenterY(0).whc_RightSpace(kMargin15);
            lab1.whc_LeftSpace(kMargin16).whc_CenterY(0);
            [view2 addSubview:view1];
            view1.whc_TopSpace(y).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(heig);
            y+=heig;
            view1.userInteractionEnabled = true;
            [view1 addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
                [weakSelf pushWeb:[dic objectForKey:kHMD("url")]];

            }]];
        }
        view2.whc_Height(y).whc_Width(kWidth- kScaleWidth(32)).whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(8), last);
    }
    
}

- (void)pushWeb:(NSString *)url {
    if (url.isNotBlank) {
        [QYCLA_YZEGlobalTool qyFunc_pushWebVC: url];

    }
}


- (void)qyFunc_getBannerData {
    
    [QYCLA_CommonRequestManager qyFunc_getBannerwithType:kHMD("skill") qySucHandler:^(NSArray<YZEBasicBannerModel *> * _Nonnull qyParm_bannerArray) {


        [self.arr addObjectsFromArray:qyParm_bannerArray];
        NSMutableArray *arr = @[].mutableCopy;
        [qyParm_bannerArray enumerateObjectsUsingBlock:^(YZEBasicBannerModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            [arr addObject:obj.carousel_url];
        }];
        
        self.qyParm_adView.imageURLStringsGroup = arr;
        if (arr.count > 0) {
            self.qyParm_adView.whc_TopSpace(kScaleWidth(8)).whc_Height(kScaleWidth(80));
        }
        self.qyParm_adView.hidden = arr.count <= 0;
    }];

}
- (void)dealloc{
    
}

- (SDCycleScrollView *)qyParm_adView {
    if (!_qyParm_adView) {
        SDCycleScrollView *qyParm_cycleView = [[SDCycleScrollView alloc] init];
        qyParm_cycleView.hidden = true;
        qyParm_cycleView.currentPageDotImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_current_dot")];

        qyParm_cycleView.pageDotImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_other_dot")];

        qyParm_cycleView.layer.masksToBounds = true;
        qyParm_cycleView.layer.cornerRadius = kScaleWidth(12);
        qyParm_cycleView.delegate = self;
        _qyParm_adView = qyParm_cycleView;
    }
    return _qyParm_adView;
}

- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index{
    YZEBasicBannerModel *model = self.arr[index];
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC:  model.carousel_href];

}


- (void)qyFunc_setButtonArributedWithButton:(UIButton *)button totalString:(NSString *)totalString rangeString:(NSString *)rangeString {
    
    NSMutableAttributedString *title = [[NSMutableAttributedString alloc] initWithString:totalString];

    title.yy_font = kGlobelRegularFont(12);
    
    NSMutableAttributedString *time = [[NSMutableAttributedString alloc] initWithString:rangeString];
    time.yy_font = kGlobelMediumFont(16);
    
    [title yy_appendString:@"\n"];



    [title appendAttributedString:time];
    title.yy_lineSpacing = 7;
    title.yy_color = kWhiteColor;
    title.yy_alignment = NSTextAlignmentCenter;
    [button setAttributedTitle:title forState:UIControlStateNormal];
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
        _tableView.scrollEnabled = false;
        _tableView.backgroundColor = [UIColor clearColor];
        
        [_tableView registerClass:[QYCLA_TaskBaseCell class] forCellReuseIdentifier:kHMD("XZTaskBaseCell")];

        
        [_tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:kHMD("UITableViewCell")];


    }
    return _tableView;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
}





- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_TaskBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("XZTaskBaseCell")];
    cell.infoModel = self.dataSource[indexPath.row];
    cell.isTitle = indexPath.row;
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(80);
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSource.count ;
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


- (NSMutableArray *)dataSource{
    if (!_dataSource) {
        _dataSource = @[].mutableCopy;
    }
    return _dataSource;
}


@end
