
#import "QYCLA_SkillSubVC.h"
#import "QYCLA_CompanyCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_SkillSharingHomeModel.h"


#import "QYCLA_GHDropMenu.h"
#import "GHDropMenuModel.h"
#import "QYCLA_YZESkillSharingUserDetailController.h"

#import "WHome3ViewModel.h"
#import "WSkillHomeModel.h"
#import "UIScrollView+EmptyDataSet.h"

#import "QYCLA_HomePageBaseController.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_AllSkillVC.h"



@interface QYCLA_SkillSubVC ()<GHDropMenuDelegate,DZNEmptyDataSetSource,UICollectionViewDataSource, UICollectionViewDelegate>
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *topdataSourceArray;


@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;

@property (nonatomic, strong) UITableView *tableView;
@property(nonatomic, strong) UIView *qyParm_topView;



@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@property (nonatomic, strong) NSIndexPath *qyParm_playIndexPath;

@end

@implementation QYCLA_SkillSubVC

- (void)viewDidLoad {
    [super viewDidLoad];

    
    self.view.backgroundColor = kWhiteColor;
    
    [self setupView];

    
    MJWeakSelf
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        [weakSelf qyFunc_getData];
    }];
    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        weakSelf.page++;
        [weakSelf getListData];
    }];

    [self qyFunc_getData];
//    [QYCLA_YZEGlobalTool qyFunc_startTabAnimated:self.tableView cell:[QYCLA_CompanyCell class] cellHeight:kScaleWidth(130) adjustBlock:^(TABTableAnimated * _Nonnull ani) {
//    }];
}


- (void)setSkill_id:(NSString *)skill_id{
    _skill_id = skill_id;
}

- (void)qyFunc_getData {
    self.page = 1;
    [self getListData];
}




- (void)getListData {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(self.page);


    parameters[@"pageSize"] = @(qyParm_MCOListMaxcount);

    parameters[kHMD("skill_id")] = self.skill_id;

    if ([self.skill_id isEqualToString:@"0"]) {

        parameters[kHMD("location")] = kHMD("recommend");
    }else{
        parameters[kHMD("location")] = kHMD("skill");

    }
    parameters[kHMD("gender_category")] = self.qyParm_gender_category.isNotBlank?self.qyParm_gender_category:@"";

    parameters[kHMD("level")] = self.qyParm_level_category.isNotBlank?self.qyParm_level_category:@"0";

    parameters[kHMD("other")] = self.qyParm_other_parm.isNotBlank?self.qyParm_other_parm:kHMD("all");


    MJWeakSelf
    [WHome3ViewModel getHomeListPage:parameters qySucHandler:^(id  _Nonnull result) {
        NSDictionary *data = [result valueForKey:@"d"];

        WSkillHomeCategoryModel *model = [WSkillHomeCategoryModel yy_modelWithDictionary:[[result valueForKey:@"d"] valueForKey:kHMD("skill_info")]];

        if (weakSelf.qyParm_backSkillInfoBlock) {
            weakSelf.qyParm_backSkillInfoBlock(model);
        }
        
        NSArray *list = [data valueForKey:@"list"];

        if (weakSelf.page == 1) {
            weakSelf.tableView.mj_footer.hidden = false;
            [weakSelf.dataSourceArray removeAllObjects];
        }
        [weakSelf.dataSourceArray addObjectsFromArray:[NSArray yy_modelArrayWithClass:[YZESkillSharingCategoryUserModel class] json:[list yy_modelToJSONString]]];
        [weakSelf.tableView reloadData];
        if (list.count < qyParm_MCOListMaxcount) {
            weakSelf.tableView.mj_footer.hidden = true;
        }
    } qyParm_endRefresh:^{
        if (weakSelf.qyParm_refreshEndBlock) {
            weakSelf.qyParm_refreshEndBlock();
        }
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [weakSelf.tableView tab_endAnimation];
        });
    } tableView:self.tableView];
}


- (void)setupView {
    

    
    
    
    
    
    [self.view addSubview:self.tableView];
    self.tableView.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);

}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return  self.dataSourceArray.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(130);
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *identifier = @"WQWCompanyCellcell";
    QYCLA_CompanyCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[QYCLA_CompanyCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    
    kWeakObj(self);
    cell.qyParm_playVoiceHandler = ^{
        kStrongObj(self);
        [self qyFunc_didTouchToPlayVoiceWithIndexPath:indexPath];
    };
    [cell setDataModel:self.dataSourceArray[indexPath.row]:[self.skill_id isEqualToString:@"0"]];

    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    YZESkillSharingCategoryUserModel *model = self.dataSourceArray[indexPath.row];
    QYCLA_HomePageBaseController *hompage = [[QYCLA_HomePageBaseController alloc] init];
    hompage.user_id = model.user_id;
    hompage.tentId = model.technician_id;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:hompage animated:YES];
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

