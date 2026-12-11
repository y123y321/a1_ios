
#import "QYCLA_SkillOnePeVC.h"
#import "WHC_AutoLayout.h"
#import "UITableViewCell+WHC_AutoHeightForCell.h"

#import "QYCLA_SkillOnePeCell.h"

#import "QYCLA_GHDropMenu.h"
#import "GHDropMenuModel.h"
#import "UIScrollView+EmptyDataSet.h"

#import "QYCLA_SkillNewMarketModel.h"
#import "QYCLA_SkillOnePeOrderView.h"
#import "HWPanModal.h"


@interface QYCLA_SkillOnePeVC ()<UITableViewDelegate,UITableViewDataSource,GHDropMenuDelegate,DZNEmptyDataSetSource>

@property(nonatomic, weak) UITableView *tableView;


@property (nonatomic, strong) QYCLA_GHDropMenu *qyParm_dropMenu;
@property (nonatomic, strong) GHDropMenuModel *configuration;
@property (nonatomic, strong) NSIndexPath *qyParm_playIndexPath;

@property (nonatomic, strong) NSArray *skillDataArray;

@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property(nonatomic, assign) NSInteger page;

@property(nonatomic, copy) NSString *qyParm_skill_id;
@property(nonatomic, copy) NSString *qyParm_gender_category;

@end

@implementation QYCLA_SkillOnePeVC

- (void)viewDidLoad {
    [super viewDidLoad];

    [self setupView];
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    self.gk_backStyle = GKNavigationBarBackStyleWhite;

    MJWeakSelf
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        weakSelf.page = 1;
        [weakSelf qyFunc_getData];
    }];
    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        weakSelf.page ++;
        [weakSelf qyFunc_getData];
    }];
    self.page = 1;
    [self qyFunc_getData];
}


- (void)qyFunc_getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_newMarketUserListWithParameters:@{@"page":@(self.page),kHMD("pagesize"):@(qyParm_MCOListMaxcount),kHMD("skill_id"):self.qyParm_skill_id.isNotBlank?self.qyParm_skill_id:@"0",kHMD("gender"):self.qyParm_gender_category.isNotBlank?self.qyParm_gender_category:kHMD("all")} qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_SkillNewMarketModel class] json:[[responseObject objectForKey:@"list"]yy_modelToJSONString]];

        if (weakSelf.page == 1) {
            [weakSelf.dataSourceArray removeAllObjects];
        }
        [weakSelf.dataSourceArray addObjectsFromArray:arr];
        [weakSelf.tableView reloadData];
    } tableView:self.tableView];

}

- (void)getSkilldata {
    if (self.skillDataArray) {
        return;
    }
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:qyParm_MCOTechnicianSkillAll pamameters:@{@"category":kHMD("new_market")} qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *arr1 = responseObject[@"d"][@"list"];

        weakSelf.skillDataArray = arr1;
        
        GHDropMenuModel *configuration = [[GHDropMenuModel alloc]init];
        configuration.recordSeleted = YES;
        configuration.titles = [weakSelf creaDropMenuData];
        weakSelf.configuration = configuration;
        [weakSelf.qyParm_dropMenu setConfiguration:weakSelf.configuration];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


- (void)qyFunc_back {
    [self.navigationController popViewControllerAnimated:true];
}

- (void)setupView {

    UIView *view1 = [UIView new];
    view1.backgroundColor = kColor(0x21204a);
    [self.view addSubview:view1];
    view1.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(500);

    UIImageView *img = [UIImageView qyFunc_markImageByName:kHMD("mxjs_bg")];

    [self.view addSubview:img];
    
    img.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(0).whc_Height(kScaleWidth(260));

    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.emptyDataSetSource = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.tableView = tableView;
    [self.view addSubview:tableView];
    
    [tableView whc_AutoSize:0 top:kNavigationBarHeight + kScaleWidth(107 + 40) right:0 bottom:0];
    
    
    [tableView registerClass:[QYCLA_SkillOnePeCell class] forCellReuseIdentifier:identifier];

    [tableView registerClass:[UITableViewHeaderFooterView class] forHeaderFooterViewReuseIdentifier:kHMD("headView")];

    
    
    UIView *headview = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(107 + 42))];
    UILabel *lab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelSemiboldFont(22)];
    lab1.text = @"萌新集市";
    [headview addSubview:lab1];
    lab1.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(28));
    
    UILabel *lab12 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    lab12.text = @"新人专享，一元约玩";
    [headview addSubview:lab12];
    lab12.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(70));
    [self.view addSubview:headview];
    
    
    headview.whc_TopSpace(kNavigationBarHeight).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(107 + 42));
    
    
    UIImageView *bg1img = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kWhiteColor;
        corner.radius = QQRadiusMake(kScaleWidth(18), kScaleWidth(18), 0, 0);
    } size:CGSizeMake(kWidth, kScaleWidth(42))]];
    [headview addSubview:bg1img];
    bg1img.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0);
    [headview addSubview:self.qyParm_dropMenu];
    self.qyParm_dropMenu.whc_BottomSpace(0).whc_LeftSpace(kScaleWidth(32)).whc_RightSpace(kScaleWidth(32)).whc_Height(kScaleWidth(42));
}


- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return 0;
    return kScaleWidth(42);
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return [QYCLA_SkillOnePeCell whc_CellHeightForIndexPath:indexPath tableView:tableView];
}
static NSString *identifier = @"cell";
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_SkillOnePeCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[QYCLA_SkillOnePeCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    cell.selectionStyle = UITableViewCellSelectionStyleNone;

    MJWeakSelf
    cell.qyParm_playVoiceHandler = ^{
        [weakSelf qyFunc_didTouchToPlayVoiceWithIndexPath:indexPath];
    };

    [cell setDataModel:self.dataSourceArray[indexPath.row]];
    [cell setClickOrder:^(QYCLA_SkillNewMarketModel * _Nonnull order, NSInteger index) {
        [weakSelf showOrder:order byIndex:index];
    }];

    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
}

- (void)qyFunc_didTouchToPlayVoiceWithIndexPath:(NSIndexPath *)indexPath {
    if (self.qyParm_playIndexPath == nil || self.qyParm_playIndexPath == indexPath) {
        self.qyParm_playIndexPath = indexPath;
        return;
    }
    QYCLA_SkillOnePeCell *cell = (QYCLA_SkillOnePeCell *)[self.tableView cellForRowAtIndexPath:self.qyParm_playIndexPath];
    [cell qyFunc_changgeVoiceViewPlaying:false];
    self.qyParm_playIndexPath = indexPath;
}

- (void)showOrder:(QYCLA_SkillNewMarketModel *)model byIndex:(NSInteger)index {
    NewMarketSkillList *modle = model.skill_list[index];

    QYCLA_SkillOnePeOrderView *view = [QYCLA_SkillOnePeOrderView new];
    [view setInfoModel:modle];
    [self presentPanModal:view];
    
    view.skillModel = model;
}



- (void)scrollViewDidScroll:(UIScrollView *)scrollView{

}

- (QYCLA_GHDropMenu *)qyParm_dropMenu{
    if (!_qyParm_dropMenu) {

        GHDropMenuModel *configuration = [[GHDropMenuModel alloc]init];
        configuration.recordSeleted = YES;
        configuration.titles = [self creaDropMenuData];
        self.configuration = configuration;
        MJWeakSelf
        QYCLA_GHDropMenu *qyParm_dropMenu = [QYCLA_GHDropMenu creatDropMenuWithConfiguration:configuration frame:CGRectMake(kScaleWidth(80), 0,kWidth-kScaleWidth(80), 42) qyParm_dropMenuTitleBlock:^(GHDropMenuModel * _Nonnull qyParm_dropMenuModel) {
        } qyParm_dropMenuTagArrayBlock:^(NSArray * _Nonnull tagArray) {
        } :^{
                [self.qyParm_dropMenu setTableY:kNavigationBarHeight + kScaleWidth(107 + 40)];
        }];
        qyParm_dropMenu.cellHeight = 42;
        qyParm_dropMenu.delegate = self;
        qyParm_dropMenu.qyParm_durationTime = 0.2;
        _qyParm_dropMenu = qyParm_dropMenu;
    }
    return _qyParm_dropMenu;;
}




- (void)qyParm_dropMenu:(QYCLA_GHDropMenu *)qyParm_dropMenu dropMenuTitleModel:(GHDropMenuModel *)dropMenuTitleModel{
    if (qyParm_dropMenu.currentIndex == 0) {
        self.qyParm_skill_id = dropMenuTitleModel.parameter;
    }else if (qyParm_dropMenu.currentIndex == 1){
        self.qyParm_gender_category = dropMenuTitleModel.parameter;
    }
    self.page = 1;
    [self qyFunc_getData];
}
- (void)qyParm_dropMenu:(QYCLA_GHDropMenu *)qyParm_dropMenu qyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel index:(NSInteger)index{
    kLog(@"%@-----%ld",qyParm_dropMenuModel.title,(long)index);
}
- (void)qyParm_dropMenu:(QYCLA_GHDropMenu *)qyParm_dropMenu tagArray:(NSArray *)tagArray{
}

- (NSArray *)creaDropMenuData {

    NSMutableArray *dataArray1 = [NSMutableArray array];




    NSArray *line2 = @[@"不限",@"只看男生",@"只看女生"];
    NSArray *line2p = @[kHMD("all"),kMale,kFemale];



    NSMutableArray *dataArray2 = [NSMutableArray array];
    for (NSInteger index = 0 ; index < line2.count; index++) {
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        qyParm_dropMenuModel.title = [line2 by_ObjectAtIndex:index];
        qyParm_dropMenuModel.parameter = [line2p by_ObjectAtIndex:index];
        if (index == 0)
            qyParm_dropMenuModel.cellSeleted = true;
        qyParm_dropMenuModel.optionSeletedColor = kTitleColor222;
        qyParm_dropMenuModel.optionNormalColor = kTitleColor999;

        [dataArray2 addObject:qyParm_dropMenuModel];
    }
    
    NSMutableArray *line23 = @[@"全部技能"].mutableCopy;
    NSMutableArray *line23p = @[@"0"].mutableCopy;

    
    if (self.skillDataArray && self.skillDataArray.count > 0) {
        for (NSDictionary *dic in self.skillDataArray) {
            [line23p addObject:dic[kHMD("skill_id")]];

            [line23 addObject:dic[kHMD("skill_name")]];

        }
    }
    
    NSMutableArray *dataArray23 = [NSMutableArray array];
    for (NSInteger index = 0 ; index < line23.count; index++) {
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        qyParm_dropMenuModel.title = [line23 by_ObjectAtIndex:index];
        qyParm_dropMenuModel.parameter = [line23p by_ObjectAtIndex:index];
        if (index == 0)
            qyParm_dropMenuModel.cellSeleted = true;
        
        qyParm_dropMenuModel.optionSeletedColor = kTitleColor222;
        qyParm_dropMenuModel.optionNormalColor = kTitleColor999;

        [dataArray23 addObject:qyParm_dropMenuModel];
    }



    NSMutableArray *titlesArray = [NSMutableArray array];
    NSArray *types = @[
                       @(GHDropMenuTypeTitle),
                       @(GHDropMenuTypeTitle),
                       @(GHDropMenuTypeTitle)
                       ];



    NSArray *titles = @[@"技能",@"性别"];

    for (NSInteger index = 0 ; index < titles.count; index++) {
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        qyParm_dropMenuModel.title = titles[index];
        qyParm_dropMenuModel.titleFont = kGlobelRegularFont(10);
        NSNumber *typeNum = types[index];
        qyParm_dropMenuModel.dropMenuType = typeNum.integerValue;
        if (index == 0) {
            qyParm_dropMenuModel.dataArray = dataArray23;
        } else if (index == 1) {
            qyParm_dropMenuModel.dataArray = dataArray2;
        }
        qyParm_dropMenuModel.identifier = index;
        [titlesArray addObject:qyParm_dropMenuModel];
    }
    
    for (GHDropMenuModel *model  in titlesArray) {
        model.titleSeletedImageName = kHMD("menu_title_seleted");
        model.titleNormalImageName = kHMD("menu_title_normal");
        model.titleFont = kGlobelRegularFont(12);
        model.titleSeletedColor = kTitleColor222;
        model.titleNormalColor = kTitleColor999;
        model.optionFont = kGlobelRegularFont(12);
        model.optionSeletedColor = kTitleColor222;
        model.optionNormalColor = kTitleColor999;
    }

    
    return titlesArray;
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"暂时没有内容哦";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(14);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListImage;

}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [self getSkilldata];
}

- (NSMutableArray *)dataSourceArray{
    if (!_dataSourceArray) {
        _dataSourceArray = @[].mutableCopy;
    }
    return _dataSourceArray;
}


@end
