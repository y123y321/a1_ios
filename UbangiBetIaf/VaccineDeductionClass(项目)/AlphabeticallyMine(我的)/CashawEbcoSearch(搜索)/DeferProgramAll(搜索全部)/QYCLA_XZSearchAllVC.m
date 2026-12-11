
#import "QYCLA_XZSearchAllVC.h"
#import "QYCLA_AllModel.h"
#import "QYCLA_XZSearchUserCell.h"
#import "QYCLA_XZBaseTagCell.h"
#import "QYCLA_XZBasePlayCell.h"
#import "QYCLA_UserRoomCell.h"
#import "QYCLA_XZAllheaderSectionView.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_YZESkillSharingUserDetailController.h"
#import "QYCLA_XZZoneTagMainVC.h"
#import "UIScrollView+EmptyDataSet.h"

@interface QYCLA_XZSearchAllVC ()<UITableViewDataSource, UITableViewDelegate,DZNEmptyDataSetSource, DZNEmptyDataSetDelegate>

@property (nonatomic, strong) NSMutableDictionary *parameters;

@property (nonatomic, strong) NSMutableArray *datas;

@property (nonatomic, strong) NSMutableArray *titles;

@property (nonatomic, strong) NSMutableArray *qyParm_indexs;

@property (nonatomic, weak) UITableView *tableView;

@end

@implementation QYCLA_XZSearchAllVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self qyFunc_setUpView];
}



- (void)qyFunc_searchWithSearchString:(NSString *)qyParm_searchString {
    self.parameters[kHMD("keyword")] = qyParm_searchString;

    [self qyFunc_getData];
}

- (void)qyFunc_setUpView {
    
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.rowHeight = kScaleWidth(100);
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.emptyDataSetSource = self;
    tableView.emptyDataSetDelegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.sectionHeaderHeight = 44;
    tableView.backgroundColor = kColor(0xffffff);
    [tableView registerClass:[QYCLA_XZSearchUserCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZSearchUserCell")];


    [tableView registerClass:[QYCLA_XZBasePlayCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZBasePlayCell")];


    [tableView registerClass:[QYCLA_XZBaseTagCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZBaseTagCell")];


    [tableView registerClass:[QYCLA_XZAllheaderSectionView class] forHeaderFooterViewReuseIdentifier:kHMD("NewTT_XZAllheaderSectionView")];

    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
}

- (void)qyFunc_getData {
    self.parameters[@"page"] = @(1);


    NSString *url = kHMD("app/basic/search");

    self.parameters[@"type"] = @(0);

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:self.parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];




        QYCLA_AllModel *model = [QYCLA_AllModel yy_modelWithDictionary:data];
        [self.datas removeAllObjects];
        [self.titles removeAllObjects];
        [self.qyParm_indexs removeAllObjects];
        if (model.user.count > 0) {
            [self.datas addObject:model.user];
            [self.titles addObject:@"相关用户"];
            [self.qyParm_indexs addObject:@"1"];




        }
        if (model.technician.count > 0) {
            [self.datas addObject:model.technician];
            [self.titles addObject:@"相关陪练"];
            [self.qyParm_indexs addObject:@"2"];




        }
        if (model.room.count > 0) {
            [self.datas addObject:model.room];
            [self.titles addObject:@"相关房间"];
            [self.qyParm_indexs addObject:@"3"];




        }
        if (model.posts.count > 0) {
            [self.datas addObject:model.posts];
            [self.titles addObject:@"相关标签"];
            [self.qyParm_indexs addObject:@"4"];




        }
        [self.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:YES];
    
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.datas.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NSArray *arr = self.datas[section];
    return arr.count;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    
    MJWeakSelf;
    QYCLA_XZAllheaderSectionView *view = [tableView dequeueReusableHeaderFooterViewWithIdentifier:kHMD("NewTT_XZAllheaderSectionView")];

    [view setLeftString:self.titles[section] showLine:section != 0 ? false : true moreAction:^(id  _Nonnull action) {
        if (weakSelf.qyParm_callBack) {
            weakSelf.qyParm_callBack(weakSelf.qyParm_indexs[section]);
        }
    }];
    return view;
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    id model = self.datas[indexPath.section][indexPath.row];
    
    if ([model isKindOfClass:[QYCLA_SearchUserLayout class]]) {
        QYCLA_XZSearchUserCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZSearchUserCell")];


        cell.selectionStyle =  UITableViewCellSelectionStyleNone;

        QYCLA_SearchUserLayout *layout = model;
        cell.qyParm_baseModel = layout.qyParm_baseModel;
        
        [cell qyFunc_serarchStr:self.parameters[kHMD("keyword")]];

        
        return cell;
    } else if ([model isKindOfClass:[YZESkillSharingCategoryUserModel class]]) {
        
        QYCLA_XZBasePlayCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZBasePlayCell")];


        cell.selectionStyle =  UITableViewCellSelectionStyleNone;

        cell.qyParm_userModel = model;
        [cell qyFunc_serarchStr:self.parameters[kHMD("keyword")]];

        return cell;
        
    } else if ([model isKindOfClass:[QYCLA_UserRoomLayout class]]) {
        QYCLA_UserRoomCell *cell = [QYCLA_UserRoomCell qyFunc_cellWithTableView:tableView];
        cell.selectionStyle =  UITableViewCellSelectionStyleNone;

        QYCLA_UserRoomLayout *layout = model;
        
        [cell qyFunc_setCellDataWithLayout:layout];
        
        [cell qyFunc_serarchStr:self.parameters[kHMD("keyword")]];

        
        return cell;
        
    } else if ([model isKindOfClass:[XZTagModel class]]) {
        QYCLA_XZBaseTagCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZBaseTagCell")];


        cell.selectionStyle =  UITableViewCellSelectionStyleNone;
        cell.qyParm_tagModel = model;
        [cell qyFunc_serarchStr:self.parameters[kHMD("keyword")]];

        return cell;
    }
    return [UITableViewCell new];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    id model = self.datas[indexPath.section][indexPath.row];
    
    if ([model isKindOfClass:[QYCLA_SearchUserLayout class]]) {
        
        QYCLA_SearchUserLayout *layout = model;
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: layout.qyParm_baseModel.user_id];

        
    } else if ([model isKindOfClass:[YZESkillSharingCategoryUserModel class]]) {
    
        QYCLA_YZESkillSharingUserDetailController *detailVC = [[QYCLA_YZESkillSharingUserDetailController alloc] init];
        detailVC.model = model;
        [self.navigationController pushViewController:detailVC animated:YES];
        
    } else if ([model isKindOfClass:[QYCLA_UserRoomLayout class]]) {
        
        QYCLA_UserRoomLayout *layout = model;
        NSString *room_id = layout.model.room_id;
        
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




            
        }];
        
    } else if ([model isKindOfClass:[XZTagModel class]]) {
        XZTagModel *qyParm_tagModel = model;
        QYCLA_XZZoneTagMainVC *vc = [[QYCLA_XZZoneTagMainVC alloc] init];
        vc.qyParm_tag_id = qyParm_tagModel.short_posts_tag_id;
        [self.navigationController pushViewController:vc animated:true];
    }
}

- (NSMutableDictionary *)parameters {
    
    if (!_parameters) {
        _parameters = [NSMutableDictionary dictionary];
        _datas = @[].mutableCopy;
        _titles = @[].mutableCopy;
        _qyParm_indexs = @[].mutableCopy;
    }
    return _parameters;
}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"空空的没有数据哦~";
    UIFont *font = kGlobelRegularFont(12);
    NSMutableDictionary *qyParm_attributedString = [[NSMutableDictionary alloc]init];
    [qyParm_attributedString setObject:font forKey:NSFontAttributeName];
    return [[NSAttributedString alloc]initWithString:text attributes:qyParm_attributedString];
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return [UIImage imageNamed:@"user_seach"];

}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -64.f;
}

@end
