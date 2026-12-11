
#import "QYCLA_HomepageFasnRankVC.h"
#import "QYCLA_FansteamRankCell.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_FansVM.h"
#import "QYCLA_FansteamModel.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_FansteamPeopleView.h"
#import "QYCLA_FansTeamLevelView.h"
#import "WQWFansteamRankHeadSubView.h"


#import "QYCLA_FansteamPeopleView.h"
#import "QYCLA_LiveFansMainView.h"






@interface QYCLA_HomepageFasnRankVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource>

@property(nonatomic, strong) UIView *tableHeadView;
@property(nonatomic, strong) UITableView *tableView;
@property(nonatomic, assign) NSInteger page;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;


@property (nonatomic, weak) UIButton *qyParm_hideButton;

@property(nonatomic, strong) QYCLA_FansteamPeopleView *footView;


@property(nonatomic, strong) WQWFansteamRankModel *rankModel;

@end

@implementation QYCLA_HomepageFasnRankVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.page = 1;
    self.gk_navTitle = @"粉丝亲密度排行榜";
    [self setupUI];
    
    self.view.backgroundColor = kLineColor;
    UIButton *hideBtn = [UIButton newBtnByPram:kTitleColor999 font:kGlobelRegularFont(14) title:@"  隐身"];
    [hideBtn setImage:kIMAGEMake(kHMD("fansteam_hide")) forState:UIControlStateNormal];

    [hideBtn setImage:kIMAGEMake(kHMD("fansteam_inhide")) forState:UIControlStateSelected];

    UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, 60, kNoStatusNavigationBarHeight)];
    [view addSubview:hideBtn];
    hideBtn.frame = CGRectMake(0, 0, 60, kNoStatusNavigationBarHeight);
    self.gk_navRightBarButtonItems = @[[[UIBarButtonItem alloc]initWithCustomView:view]];
    
    [hideBtn addTarget:self action:@selector(setRankHidden:) forControlEvents:UIControlEventTouchUpInside];
    self.qyParm_hideButton = hideBtn;
    [self reloadData];
}


- (void)setupUI {
    UITableView *tableView = [[UITableView alloc] init];
    tableView.backgroundColor = [UIColor whiteColor];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.emptyDataSetSource = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    [tableView registerClass:[QYCLA_FansteamRankCell class] forCellReuseIdentifier:kHMD("TTXQCLSA_FansteamRankCell")];

    MJWeakSelf
    tableView.mj_footer = [MJRefreshAutoNormalFooter footerWithRefreshingBlock:^{
        weakSelf.page ++;
        [weakSelf reloadData];
    }];
    tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        weakSelf.page = 1;
        [weakSelf reloadData];
    }];
    [self.view addSubview:tableView];
    self.tableView = tableView;

    
    self.tableView.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_TopSpace(8 + kNavigationBarHeight).whc_BottomSpace(MIN(kSafeAreaBottomHeight, 15) + 10);;


    QYCLA_FansteamPeopleView *fview = [QYCLA_FansteamPeopleView new];
    if (![self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        self.tableView.whc_BottomSpace(kScaleWidth(80)+MIN(kSafeAreaBottomHeight, 15));

        fview.backgroundColor = kWhiteColor;
        fview.userLab.textColor = kTitleColor222;
        [fview viewsetMyDataModel:nil];
        [fview setClickRight:^{
            QYCLA_LiveFansMainView *qyParm_faceView = [[QYCLA_LiveFansMainView alloc] initWithFrame:weakSelf.view.bounds];
            [qyParm_faceView qyFunc_setIconandId:weakSelf.avatar userid:weakSelf.user_id];
            [weakSelf.view addSubview:qyParm_faceView];
            [qyParm_faceView qyFunc_showView];
            [qyParm_faceView setHideBlock:^{
                [weakSelf reloadData];
            }];
        }];
        [self.view addSubview:fview];
        fview.whc_BottomSpace(5).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_Height(kScaleWidth(72));
    }
    self.footView = fview;

    
    
    
    UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(200))];
    tableView.tableHeaderView = view;
    self.tableHeadView = view;
    for (int i = 0; i<3; i++) {
        WQWFansteamRankHeadSubView *view2 = [[WQWFansteamRankHeadSubView alloc]initWithIndex:i];
        view2.tag = i+10;
        [view addSubview:view2];
        view2.whc_TopSpace(0).whc_BottomSpace(0).whc_Width(kWidth/3);
        if (i == 0) {
            view2.whc_CenterX(0);
        }else if (i == 1){
            view2.whc_CenterX(-kScaleWidth(110));
        }else{
            view2.whc_CenterX(kScaleWidth(110));
        }

    }
    
    kCornerViewBorderRadius(tableView, kScaleWidth(12), 0, kWhiteColor);
    kCornerViewBorderRadius(fview, kScaleWidth(12), 0, kWhiteColor);
}




- (void)reloadData {
    NSDictionary *parm = @{kHMD("to_user_id"):self.user_id,

                           @"category":@"all",
                           @"page":@(self.page),
                           @"pagesize":@(qyParm_MCOListMaxcount)};
    MJWeakSelf
    [QYCLA_FansVM getFansRankListPage:parm qySucHandler:^(id  _Nonnull result) {
        NSDictionary *d = [result valueForKey:@"d"];


        NSArray *list = [NSArray yy_modelArrayWithClass:[WQWFansListModel class] json:[[d objectForKey:@"list"] yy_modelToJSONString]];


        
        if (weakSelf.page == 1) {
            [weakSelf.dataSourceArray removeAllObjects];
        }
        weakSelf.rankModel = [WQWFansteamRankModel yy_modelWithDictionary:d];
        [weakSelf reloadView];
        [weakSelf.dataSourceArray addObjectsFromArray:list];
        [weakSelf.tableView reloadData];
        for (int i = 0; i < weakSelf.dataSourceArray.count; i++) {
            if (i>2) {
                return;
            }
            WQWFansteamRankHeadSubView *view232 = [weakSelf.tableHeadView viewWithTag:i+10];
            [view232 viewsetDataModel:weakSelf.dataSourceArray[i]];
        }
    } qyParm_endRefresh:^{
    } tableView:self.tableView];
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (self.dataSourceArray.count > 3) {
        return self.dataSourceArray.count -3;
    }
    return 0;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_FansteamRankCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("TTXQCLSA_FansteamRankCell")];
    cell.mainView.rankLab.textColor = kTitleColor222;
    cell.mainView.userLab.textColor = kTitleColor222;
    [cell cellSetDataModel:self.dataSourceArray[indexPath.row+3] withIndex:indexPath.row+3];
    cell.backgroundColor = [UIColor clearColor];;
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    return kScaleWidth(72);
    
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    WQWFansListModel *qyParm_richModel = self.dataSourceArray[indexPath.row+3];
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:qyParm_richModel.user_id];
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView{
    
    if (self.rankModel == nil){
        return nil;
    }
    if (![self.rankModel.fans_group_show isEqualToString:@"Y"]) {

        NSString *text = @"团长隐藏了粉丝团成员";
        NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
        string.yy_color = kTitleColor999;
        string.yy_font = kGlobelRegularFont(16);
        return string;
    }
    return nil;
   
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    
    if (self.rankModel == nil){
        return nil;
    }
    if (![self.rankModel.fans_group_show isEqualToString:@"Y"]){
        return kListNullImage;
    }
   
    return nil;

}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return 30;
}

- (void)reloadView {
    self.qyParm_hideButton.hidden = true;
    if ([self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
    }else{
        if ([self.rankModel.my_exists_flg isEqualToString:@"Y"]) {

            
            self.qyParm_hideButton.hidden = false;
            self.qyParm_hideButton.selected = ![self.rankModel.my_show isEqualToString:@"Y"];

        }
        [self.footView viewsetMyDataModel:self.rankModel];
    }
}

- (void)setRankHidden:(UIButton *)sender {
    [QYCLA_FansVM fansSetHideInfoSuc:self.user_id qySucHandler:^(id  _Nonnull result) {
        [self reloadData];
    }];
}



- (NSMutableArray *)dataSourceArray {
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}




@end
