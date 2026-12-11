
#import "QYCLA_Home3SubVC.h"
#import "WHome3ViewModel.h"
#import "WHC_AutoLayout.h"
#import "GHDropMenuModel.h"
#import "QYCLA_GHDropMenu.h"
#import "QYCLA_SkillSharingHomeModel.h"
#import "QYCLA_CompanyCell.h"
#import "QYCLA_VoiceRoomTool.h"
#import "UIScrollView+EmptyDataSet.h"


@interface QYCLA_Home3SubVC ()<GHDropMenuDelegate,UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource>
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;

@property (nonatomic, copy) NSString *qyParm_level_category;

@property (nonatomic, copy) NSString *qyParm_gender_category;
@property (nonatomic, copy) NSString *qyParm_other_parm;
@property (nonatomic, strong) UITableView *tableView;
@property(nonatomic, strong) UIView *qyParm_topView;

@property(nonatomic, strong) NSArray *qyParm_levelArr;

@property (nonatomic, strong) QYCLA_GHDropMenu *qyParm_dropMenu;
@property (nonatomic, strong) GHDropMenuModel *configuration;

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@property (nonatomic, strong) NSIndexPath *qyParm_playIndexPath;

@end

@implementation QYCLA_Home3SubVC

- (void)viewDidLoad {
    [super viewDidLoad];

    UIView *view = [UIView new];
    [self.view addSubview:view];
    self.qyParm_topView = view;
    view.whc_LeftSpace(0).whc_TopSpace(0).whc_RightSpace(0).whc_Height(49);

    
    
    MJWeakSelf
    [self.view addSubview:self.tableView];
    self.tableView.whc_TopSpaceToView(- kScaleWidth(8), view).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
    [self.qyParm_topView addSubview:self.qyParm_dropMenu];

    
    
    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        weakSelf.page++;
        [weakSelf getListData];
    }];
    [self qyFunc_getData];
    [self getPriceData];
    
    
    
    UIButton *but = [[UIButton alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(80), 49)];
    [but.titleLabel setFont:kGlobelRegularFont(12)];
    [but setTitle:@"热门" forState:UIControlStateNormal];
    [but setTitleColor:kTitleColor222 forState:UIControlStateSelected];
    [but setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [self.qyParm_topView addSubview:but];
    [but setBackgroundColor:[UIColor whiteColor]];
    but.selected = true;
    

    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(UIButton  *sender) {
        if (sender.selected) {
            [weakSelf viewToTop];
        }else{
            sender.selected = true;
            [weakSelf setLevelData];

            weakSelf.qyParm_gender_category = @"";



            weakSelf.qyParm_level_category = @"";



            weakSelf.qyParm_other_parm = @"";



            weakSelf.page = 1;
            [weakSelf getListData];
        }
    }];
    but.tag = 888;
}
- (void)setLevelData {
    GHDropMenuModel *configuration = [[GHDropMenuModel alloc]init];
    configuration.recordSeleted = YES;
    configuration.titles = [self creaDropMenuData];
    
    self.configuration = configuration;
    [self.qyParm_dropMenu setConfiguration:self.configuration];
}


- (void)qyFunc_getData {
    self.page = 1;
    [self getListData];
}

- (void)getPriceData {
    kWeakObj(self);
    [WHome3ViewModel getPriceDataSuccessHandler:^(id  _Nonnull result) {
        kStrongObj(self);
        NSArray *list = [NSArray yy_modelArrayWithClass:[YZESkillSharingCategoryFilterCondition class] json:[[[result valueForKey:@"d"] valueForKey:@"list"] yy_modelToJSONString]];



        self.qyParm_levelArr = list;
        [self setLevelData];
    }];
}


- (void)getListData {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(self.page);

    parameters[kHMD("location")] = kHMD("recommend");

    parameters[kHMD("gender_category")] = self.qyParm_gender_category.isNotBlank?self.qyParm_gender_category:@"";



    parameters[kHMD("level")] = self.qyParm_level_category.isNotBlank?self.qyParm_level_category:@"0";



    parameters[kHMD("other")] = self.qyParm_other_parm.isNotBlank?self.qyParm_other_parm:kHMD("all");



    kWeakObj(self);

    [WHome3ViewModel getHomeListPage:parameters qySucHandler:^(id  _Nonnull result) {
        kStrongObj(self);

        NSDictionary *data = [result valueForKey:@"d"];



        
        NSArray *list = [data valueForKey:@"list"];



        if (self.page == 1) {
            self.tableView.mj_footer.hidden = false;
            [self.dataSourceArray removeAllObjects];
        }
        [self.dataSourceArray addObjectsFromArray:[NSArray yy_modelArrayWithClass:[YZESkillSharingCategoryUserModel class] json:[list yy_modelToJSONString]]];
        [self.tableView reloadData];
        
        NSString *next = [data valueForKey:kHMD("next_page")];

        if ([next isEqualToString:@"N"]) {



            self.tableView.mj_footer.hidden = true;
        }
    } qyParm_endRefresh:^{
        if (self.qyParm_refreshEndBlock) {
            self.qyParm_refreshEndBlock();
        }
    } tableView:self.tableView];
}


- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return  self.dataSourceArray.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(132);
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *identifier = @"WQWCompanyCellcell";
    QYCLA_CompanyCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[QYCLA_CompanyCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    
    MJWeakSelf
    cell.qyParm_playVoiceHandler = ^{
        [weakSelf qyFunc_didTouchToPlayVoiceWithIndexPath:indexPath];
    };

    
    [cell setDataModel2:self.dataSourceArray[indexPath.row]];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    YZESkillSharingCategoryUserModel *model  = self.dataSourceArray[indexPath.row];
    if ([model.show_flg isEqualToString:kHMD("technician")]) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: model.user_id];
    }else{
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:model.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {



        }];
    }
}

- (UITableView *)tableView{
    if (!_tableView) {
        _tableView = [[UITableView alloc]init];
        _tableView.delegate = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.dataSource = self;
        _tableView.showsVerticalScrollIndicator = false;
        _tableView.emptyDataSetSource = self;

    }
    return _tableView;;
}

- (void)qyFunc_didTouchToPlayVoiceWithIndexPath:(NSIndexPath *)indexPath {
    if (self.qyParm_playIndexPath == nil || self.qyParm_playIndexPath == indexPath) {
        self.qyParm_playIndexPath = indexPath;
        return;
    }
    QYCLA_CompanyCell *cell = (QYCLA_CompanyCell *)[self.tableView cellForRowAtIndexPath:self.qyParm_playIndexPath];
    [cell qyFunc_changgeVoiceViewPlaying:false];
    self.qyParm_playIndexPath = indexPath;
}







- (NSMutableArray *)dataSourceArray{
    if (!_dataSourceArray) {
        _dataSourceArray = [@[] mutableCopy];
    }
    return _dataSourceArray;
}


- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.scrollCallback) {
        self.scrollCallback(scrollView);
        
    }
}

- (UIScrollView *)listScrollView {
    return self.tableView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))qyParm_callback {
    self.scrollCallback = qyParm_callback;
}

- (UIView *)listView{
    return self.view;
}

- (void)viewToTop {
    [self.tableView scrollToTop];
}


- (QYCLA_GHDropMenu *)qyParm_dropMenu{
    if (!_qyParm_dropMenu) {
        


        GHDropMenuModel *configuration = [[GHDropMenuModel alloc]init];
        


        configuration.recordSeleted = YES;
        


        configuration.titles = [self creaDropMenuData];
        self.configuration = configuration;
        


        weakself(self);
        QYCLA_GHDropMenu *qyParm_dropMenu = [QYCLA_GHDropMenu creatDropMenuWithConfiguration:configuration frame:CGRectMake(kScaleWidth(80), 0,kWidth-kScaleWidth(80), 49) qyParm_dropMenuTitleBlock:^(GHDropMenuModel * _Nonnull qyParm_dropMenuModel) {
        } qyParm_dropMenuTagArrayBlock:^(NSArray * _Nonnull tagArray) {
            
        } :^{
                CGRect rec = [self.tableView convertRect:self.tableView.bounds toView:[UIApplication sharedApplication].delegate.window];
                [self.qyParm_dropMenu setTableY:rec.origin.y];
            UIButton *but = [self.view viewWithTag:888];
            but.selected = false;
        }];
        qyParm_dropMenu.cellHeight = 48;
        qyParm_dropMenu.delegate = self;
        qyParm_dropMenu.qyParm_durationTime = 0.2;
        
        
        
        _qyParm_dropMenu = qyParm_dropMenu;
    }
    return _qyParm_dropMenu;;
}





- (void)qyParm_dropMenu:(QYCLA_GHDropMenu *)qyParm_dropMenu dropMenuTitleModel:(GHDropMenuModel *)dropMenuTitleModel{
    if (qyParm_dropMenu.currentIndex == 0) {
        self.qyParm_level_category = dropMenuTitleModel.parameter;
    }else if (qyParm_dropMenu.currentIndex == 1){
        self.qyParm_gender_category = dropMenuTitleModel.parameter;
    }else if (qyParm_dropMenu.currentIndex == 2){
        self.qyParm_other_parm = dropMenuTitleModel.parameter;
    }
    [self qyFunc_getData];
}
- (void)qyParm_dropMenu:(QYCLA_GHDropMenu *)qyParm_dropMenu qyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel index:(NSInteger)index{
    kLog(@"%@-----%ld",qyParm_dropMenuModel.title,(long)index);
}
- (void)qyParm_dropMenu:(QYCLA_GHDropMenu *)qyParm_dropMenu tagArray:(NSArray *)tagArray{
}


- (NSArray *)creaDropMenuData {


    NSMutableArray *dataArray1 = [NSMutableArray array];
    for (NSInteger index = 0 ; index < self.qyParm_levelArr.count; index++) {
        YZESkillSharingCategoryFilterCondition *modle = self.qyParm_levelArr[index];
        
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        qyParm_dropMenuModel.title = [NSString stringWithFormat:@"Lv%@%@",modle.technician_level_level,modle.technician_level_name];
        qyParm_dropMenuModel.parameter = modle.technician_level_level;
        
        qyParm_dropMenuModel.optionSeletedColor = kTitleColor222;
        qyParm_dropMenuModel.optionNormalColor = kTitleColor999;

        [dataArray1 addObject:qyParm_dropMenuModel];
    }
    GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
    qyParm_dropMenuModel.title = @"不限";
    qyParm_dropMenuModel.parameter = @"0";



    qyParm_dropMenuModel.cellSeleted = true;
    qyParm_dropMenuModel.optionSeletedColor = kTitleColor222;
    qyParm_dropMenuModel.optionNormalColor = kTitleColor999;
    [dataArray1 addObject:qyParm_dropMenuModel];


    NSArray *line2 = @[@"只看男生",@"只看女生",@"不限"];
    NSArray *line2p = @[kMale,kFemale,@""];




    NSMutableArray *dataArray2 = [NSMutableArray array];
    for (NSInteger index = 0 ; index < line2.count; index++) {
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        qyParm_dropMenuModel.title = [line2 by_ObjectAtIndex:index];
        qyParm_dropMenuModel.parameter = [line2p by_ObjectAtIndex:index];
        if (index == 2)
            qyParm_dropMenuModel.cellSeleted = true;
        
        qyParm_dropMenuModel.optionSeletedColor = kTitleColor222;
        qyParm_dropMenuModel.optionNormalColor = kTitleColor999;

        [dataArray2 addObject:qyParm_dropMenuModel];
    }

    NSArray *line23 = @[@"只看在线",@"5分钟响应",@"不限"];
    NSArray *line23p = @[kHMD("online"),kHMD("five_response"),kHMD("all")];




    NSMutableArray *dataArray23 = [NSMutableArray array];
    for (NSInteger index = 0 ; index < line23.count; index++) {
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        qyParm_dropMenuModel.title = [line23 by_ObjectAtIndex:index];
        qyParm_dropMenuModel.parameter = [line23p by_ObjectAtIndex:index];
        if (index == 2)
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



    NSArray *titles = @[@"等级",@"性别",@"其他"];

    for (NSInteger index = 0 ; index < titles.count; index++) {
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        qyParm_dropMenuModel.title = titles[index];
        qyParm_dropMenuModel.titleFont = kGlobelRegularFont(10);
        NSNumber *typeNum = types[index];
        qyParm_dropMenuModel.dropMenuType = typeNum.integerValue;
        if (index == 0) {
            qyParm_dropMenuModel.dataArray = dataArray1;
        } else if (index == 1) {
            qyParm_dropMenuModel.dataArray = dataArray2;
        } else if (index == 2) {
            qyParm_dropMenuModel.dataArray = dataArray23;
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


@end
