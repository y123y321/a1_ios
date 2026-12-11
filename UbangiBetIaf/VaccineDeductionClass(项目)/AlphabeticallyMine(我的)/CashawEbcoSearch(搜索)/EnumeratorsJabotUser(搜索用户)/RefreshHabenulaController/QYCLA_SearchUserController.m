
#import "QYCLA_SearchUserController.h"
#import "QYCLA_SearchSectionView.h"
#import "QYCLA_SearchUserCell.h"
#import "QYCLA_SearchUserLayout.h"
#import "QYCLA_SearchTool.h"
#import "QYCLA_SearchHistoryView.h"
#import "QYCLA_UserRelationBaseModel.h"
#import "RequestManager.h"

@interface QYCLA_SearchUserController ()<YZESearchHistoryViewDelagete,YZESearchNavigationBarDelegate,UITableViewDelegate,UITableViewDataSource>

@property (nonatomic, copy) NSString *qyParm_searchString;
@property (nonatomic, weak) QYCLA_SearchHistoryView *qyParm_historyView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@property (nonatomic, strong) BaseTableView *tableView;
@property (nonatomic, strong) QYCLA_SearchNavigationBar *searchBar;

@end

@implementation QYCLA_SearchUserController

- (UIView *)listView{
    return self.view;
}
- (void)listWillDisappear{
    [self.searchBar.qyParm_searchTF resignFirstResponder];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.qyParm_searchString = @"";
    self.dataSourceArray = [NSMutableArray array];
    self.view.backgroundColor = kBackgroundColor;
    self.tableView.backgroundColor = kBackgroundColor;
    
    
    QYCLA_SearchHistoryView *qyParm_historyView = [[QYCLA_SearchHistoryView alloc] init];
    qyParm_historyView.backgroundColor = UIColor.clearColor;
    qyParm_historyView.delegate = self;
    [self.view addSubview:qyParm_historyView];
    self.qyParm_historyView = qyParm_historyView;
    qyParm_historyView.frame = CGRectMake(0, 0, kWidth, 0);
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(qyParm_historyView.mas_bottom);
        make.left.right.bottom.equalTo(self.view);
    }];
    self.tableView.hidden = true;

}

-(void)refreshSearchBar:(QYCLA_SearchNavigationBar *)searchBar {
    self.searchBar = searchBar;
    self.searchBar.delegate = self;
}
- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("keyword")] = self.qyParm_searchString;
    
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/user/searchUser" pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        [weakSelf.dataSourceArray removeAllObjects];
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSArray *list = [data valueForKey:@"list"];
      
        [weakSelf.dataSourceArray addObjectsFromArray:[NSArray yy_modelArrayWithClass:[QYCLA_UserRelationBaseModel class] json:[list yy_modelToJSONString]]];
       
        weakSelf.tableView.emptyViewStatus = EmptyViewStatusEmpty;
        [weakSelf.tableView reloadData];

    } otherCodeHandler:^(id  _Nonnull responseObject) {
        weakSelf.tableView.emptyViewStatus = EmptyViewStatusEmpty;
        [weakSelf.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        weakSelf.tableView.emptyViewStatus = EmptyViewStatusError;
        [weakSelf.tableView reloadData];
    } qyParm_endRefresh:^{
        [weakSelf.tableView endHeaderRefresh];
        [weakSelf.tableView endFooterRefresh];
    } showLoading:false];

}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    
    
    if (self.dataSourceArray.count <= 0) {
        return nil;
    }
    
    QYCLA_SearchSectionView *sectionView = [[QYCLA_SearchSectionView alloc] init];
    
    return sectionView;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    
    if (self.dataSourceArray.count <= 0) {
        return 0;
    }
    return kScaleWidth(48);
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}
    
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return  self.dataSourceArray.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(80);
}



- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
 
    QYCLA_SearchUserCell *cell = [tableView dequeueReusableCellWithIdentifier:@"QYCLA_SearchUserCell" forIndexPath:indexPath];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    QYCLA_UserRelationBaseModel * model = [self.dataSourceArray ls_objectAtIndex:indexPath.row];
    cell.model = model;
    
    kWeakObj(self)
    cell.collecClick = ^{
        kStrongObj(self)
        
        if ([model.user_follow_flg isEqualToString:@"N"]) {
            [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/user/setFollow") pamameters:@{kHMD("to_user_id"):model.user_id,kHMD("remove_flg"):@"N"} qySucHandler:^(id  _Nonnull responseObject) {
                model.user_follow_flg = @"Y";
                [self.tableView reloadData];
            } qyFiaHandler:^(NSError * _Nonnull error) {
            }];
        }else{
            [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/user/setFollow") pamameters:@{kHMD("to_user_id"):model.user_id,kHMD("remove_flg"):@"Y"} qySucHandler:^(id  _Nonnull responseObject) {
                model.user_follow_flg = @"N";
                [self.tableView reloadData];
            } qyFiaHandler:^(NSError * _Nonnull error) {
            }];
        }
  
        
      
    };
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_UserRelationBaseModel * model = [self.dataSourceArray ls_objectAtIndex:indexPath.row];
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:model.user_id];
}
- (BaseTableView *)tableView{
    if (!_tableView) {
        _tableView = [[BaseTableView alloc]init];
        _tableView.delegate = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.dataSource = self;
        _tableView.showsVerticalScrollIndicator = false;
        
        [_tableView registerClass:[QYCLA_SearchUserCell class] forCellReuseIdentifier:@"QYCLA_SearchUserCell"];
        [self.view addSubview:_tableView];
      
        _tableView.backgroundColor = [UIColor clearColor];
    }
    return _tableView;;
}


- (void)qyFunc_searchWithSearchString:(NSString *)qyParm_searchString {
    
    
    if (!qyParm_searchString.isNotBlank) {
        return;
    }
    if ([self.qyParm_searchString isEqualToString:qyParm_searchString]) {
        return;
    }
    [QYCLA_SearchTool qyFunc_storeHistory:qyParm_searchString];
    self.qyParm_searchString = qyParm_searchString;
    self.tableView.hidden = false;
    [self.qyParm_historyView qyFunc_updateHistory];
    [self qyFunc_getData];
}


- (void)qyFunc_searchBar:(QYCLA_SearchNavigationBar *)searchBar didClickToSearch:(NSString *)qyParm_searchString {
    
    [self qyFunc_searchWithSearchString:qyParm_searchString];

}

- (void)qyFunc_searchBar:(QYCLA_SearchNavigationBar *)searchBar textDidChanged:(NSString *)qyParm_searchString {
    
}

- (void)qyParm_historyView:(QYCLA_SearchHistoryView *)qyParm_historyView didClickToSearch:(NSString *)qyParm_searchString {
    
    self.searchBar.qyParm_searchTF.text = qyParm_searchString;
    
    [self qyFunc_searchBar:self.searchBar didClickToSearch:qyParm_searchString];
}

- (void)qyFunc_deleteData{
}

@end
