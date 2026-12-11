//
//  QYCLA_CYSkillListSubVC.m
//  QYPUCT
//
//  Created by xgy on 21/10/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_CYSkillListSubVC.h"
#import "WHC_AutoLayout.h"
#import "JXCategoryView.h"

#import "QYCLA_SkillSharingHomeModel.h"
#import "WHome3ViewModel.h"
#import "WSkillHomeModel.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_CYSkillUserCell.h"
#import "QYCLA_VoiceRoomTool.h"
#import "StokenAnimatedCell.h"


@interface QYCLA_CYSkillListSubVC ()<JXCategoryListContentViewDelegate,UITableViewDelegate, UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property (nonatomic, strong) BaseTableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@end

@implementation QYCLA_CYSkillListSubVC


- (void)viewDidLoad {
    [super viewDidLoad];
    self.dataSourceArray = [NSMutableArray array];
    self.tableView.alpha = 1;

}

- (void)qyFunc_getData {
    self.page = 1;
    [self getListData];
}

- (void)getListData {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(self.page);
    parameters[@"pageSize"] = @(qyParm_MCOListMaxcount);
    
    if ([self.skill_id isEqualToString:@"0"]) {
        parameters[@"recommend_flg"] = @"Y";
    }else{
        parameters[kHMD("skill_id")] = self.skill_id;
    }
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSKillCategoryUserList pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSArray *list = [data valueForKey:@"list"];
        if (weakSelf.page == 1) {
            weakSelf.tableView.mj_footer.hidden = false;
            [weakSelf.dataSourceArray removeAllObjects];
        }
        [weakSelf.dataSourceArray addObjectsFromArray:[NSArray yy_modelArrayWithClass:[YZESkillSharingCategoryUserModel class] json:[list yy_modelToJSONString]]];
        if (list.count < qyParm_MCOListMaxcount) {
            weakSelf.tableView.mj_footer.hidden = true;
        }
        weakSelf.tableView.emptyViewStatus = EmptyViewStatusEmpty;
        [weakSelf.tableView reloadData];

    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        weakSelf.tableView.emptyViewStatus = EmptyViewStatusError;
        [weakSelf.tableView reloadData];
    } qyParm_endRefresh:^{
        [weakSelf.tableView endHeaderRefresh];
        [weakSelf.tableView endFooterRefresh];
    } showLoading:false];

}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}
    
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return  self.dataSourceArray.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(105);
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
 
    QYCLA_CYSkillUserCell *cell = [tableView dequeueReusableCellWithIdentifier:@"QYCLA_CYSkillUserCell" forIndexPath:indexPath];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    [cell setDataModel2:self.dataSourceArray[indexPath.row]];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    YZESkillSharingCategoryUserModel *model = self.dataSourceArray[indexPath.row];
    
    if([model.user_enter_room_show_flg isEqualToString:@"Y"] && (model.user_enter_room_id.isNotBlank && ![model.user_enter_room_id isEqualToString:@"0"])){
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:model.user_enter_room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {
        }];

    }else{
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:model.user_id];

    }
}





- (BaseTableView *)tableView{
    if (!_tableView) {
        _tableView = [[BaseTableView alloc]init];
        _tableView.delegate = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.dataSource = self;
        _tableView.showsVerticalScrollIndicator = false;
        
        [_tableView registerClass:[QYCLA_CYSkillUserCell class] forCellReuseIdentifier:@"QYCLA_CYSkillUserCell"];
        [self.view addSubview:_tableView];
        [_tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.top.right.bottom.equalTo(self.view);
        }];
        _tableView.backgroundColor = [UIColor clearColor];
        MJWeakSelf
        
        [_tableView addHeaderRefreshingBlock:^{
            [weakSelf qyFunc_getData];
        }];
        
        [_tableView addFooterRefreshingBlock:^{
            weakSelf.page++;
            [weakSelf getListData];
        }];
    }
    return _tableView;;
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

