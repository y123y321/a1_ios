
#import "QYCLA_WQWPartyListVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWMainPartyCell.h"
#import "QYCLA_HomeCategoryModel.h"
#import "QYCLA_VoiceRoomTool.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_WQWMainPartyHeadCell.h"
#import "QYCLA_HomeCategoryTypeModel.h"
//#import "QYCLA_HomeNewbieGuidanceView.h"
#import "QYCLA_GradientView.h"
#import "SDCycleScrollView.h"
#import "UIViewController+Extension.h"
#import "StokenAnimatedCell.h"


@interface QYCLA_WQWPartyListVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);
@property (nonatomic, strong) BaseTableView *tableView;

@end

@implementation QYCLA_WQWPartyListVC


- (NSString *)voicepp_pointUpLoadPage_id {
    if (self.cateModel.party_category_id == nil) {
        return kHMD("party_-1");

    }
    if ([self.cateModel.party_category_id isEqualToString:kHMD("hot")]) {


        return kHMD("party_-1");

    }
    return kstrForMat(kHMD("party_"), self.cateModel.party_category_id);

}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
    
}
- (void)setupUI {

    self.view.backgroundColor = [UIColor clearColor];
    BaseTableView *tableView = [[BaseTableView alloc] init];
    tableView.delegate = self;
    tableView.dataSource = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.showsVerticalScrollIndicator = false;
    [tableView registerClass:[QYCLA_WQWMainPartyCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_WQWMainPartyCell")];
    
    tableView.backgroundColor = [UIColor clearColor];

    tableView.emptyTitle = @"哎呀，还没有房间开播哦~";
    
    self.tableView = tableView;
    [self.view addSubview:tableView];
    [tableView whc_AutoSize:0 top:0 right:0 bottom:kTabbarHeight];
    MJWeakSelf
    [tableView addHeaderRefreshingBlock:^{
            weakSelf.page = 1;
            [weakSelf getData];
        }];
    [tableView addFooterRefreshingBlock:^{
            weakSelf.page++;
            [weakSelf getData];
    }];
    
//    self.tableView.tabAnimated = [TABTableAnimated animatedWithCellClass:[StokenAnimatedCell class] cellHeight:100];
//    [self.tableView tab_startAnimation];
    
    self.page = 1;
  
}
-(void)requestData{
    self.page = 1;
    [self getData];
}

- (void)getData {
    MJWeakSelf
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("location")] = self.cateModel.location;
    parameters[@"page"] = @(self.page);
    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);
    
    if (self.cateModel.party_category_id.intValue > 0) {
        parameters[kHMD("party_category_id")] = self.cateModel.party_category_id;
    }
    parameters[kHMD("recommend_list_flg")] = @"Y";

    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOHomeCategory pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSArray *list = [data valueForKey:@"list"];
        
        NSArray *recommend_list = [NSArray yy_modelArrayWithClass:[QYCLA_HomeCategoryModel class] json:[[data valueForKey:kHMD("recommend_list")] yy_modelToJSONString]];
        
        if (weakSelf.page == 1) {
            [weakSelf.dataSourceArray removeAllObjects];
            weakSelf.tableView.mj_footer.hidden = NO;
        }
        
        
        if (list.count <= 0 || list.count < qyParm_MCOListMaxcount) {
            weakSelf.tableView.mj_footer.hidden = YES;
        }
        
        for (NSDictionary *dic in list) {
           //先去重
           QYCLA_HomeCategoryModel *model = [QYCLA_HomeCategoryModel qyFunc_modelWithJson:dic];
           BOOL isAdd = true;
           if (recommend_list.count > 0) {
               for (QYCLA_HomeCategoryModel *model123 in recommend_list) {
                   if ([model123.room_id isEqualToString:model.room_id]) {
                       isAdd = false;
                       break;
                   }
               }
           }
            
           if (isAdd) { //添加
               for (QYCLA_HomeCategoryTypeModel *cateModel in weakSelf.categoryArr) {
                   if ([model.room_party_category_id isEqualToString:@"0"] && [cateModel.party_name isEqualToString:@"交友"]) {
                       model.room_category = cateModel.party_name;
                       model.party_tag_bg = cateModel.party_tag_bg;
                   }else if ([model.room_party_category_id isEqualToString:cateModel.party_category_id]){
                       model.room_category = cateModel.party_name;
                       model.party_tag_bg = cateModel.party_tag_bg;
                   }
               }
               [weakSelf.dataSourceArray addObject:model];
           }
        }
        
        weakSelf.tableView.emptyViewStatus = EmptyViewStatusEmpty;
        [weakSelf.tableView reloadData];

    } qyFiaHandler:^(NSError * _Nonnull error) {
        weakSelf.tableView.emptyViewStatus = EmptyViewStatusError;
        [weakSelf.tableView reloadData];
    } qyParm_endRefresh:^{
        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];
        [weakSelf.qyParm_pagingView.mainTableView.mj_header endRefreshing];
        [weakSelf.tableView tab_endAnimationEaseOut];
    } showLoading:NO];
}





- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_HomeCategoryModel *model = [self.dataSourceArray ls_objectAtIndex:indexPath.row];

    QYCLA_WQWMainPartyCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_WQWMainPartyCell")];
    [cell setDataModel:model];
    cell.backgroundColor = [UIColor clearColor];
    return cell;

}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_HomeCategoryModel *model = self.dataSourceArray[indexPath.row];

    [QYCLA_BuriedPointTool insertPointRoomType:PointRoomTable];
    NSString *room_id = model.room_id;
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {
    }];
}
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_HomeCategoryModel *model = [self.dataSourceArray ls_objectAtIndex:indexPath.row];
    return kScaleWidth(115);
}










- (NSMutableArray *)dataSourceArray{
    if (!_dataSourceArray) {
        _dataSourceArray = @[].mutableCopy;
    }
    return _dataSourceArray;
}

- (UIView *)listView{
    return self.view;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    
    if (scrollView == self.tableView) {
        if (self.scrollCallback) {
            self.scrollCallback(scrollView);
        }
    }
}

- (UIScrollView *)listScrollView {
    return self.tableView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))qyParm_callback {
    self.scrollCallback = qyParm_callback;
}



@end

