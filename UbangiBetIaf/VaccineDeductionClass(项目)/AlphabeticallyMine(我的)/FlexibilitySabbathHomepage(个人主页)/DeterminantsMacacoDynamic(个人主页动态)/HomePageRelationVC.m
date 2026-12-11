//
//  HomePageRelationVC.m
//  QYPUCT
//
//  Created by panda on 3/7/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import "HomePageRelationVC.h"
#import "WHomePageHeaderView.h"
#import "TFBtwRelationModel.h"
#import "QYCLA_HomeCategoryModel.h"

@interface HomePageRelationVC ()<UITableViewDelegate,UITableViewDataSource>
@property (nonatomic, strong) BaseTableView *tableView;
@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);
@property (nonatomic, assign) CGFloat qyParm_originHeaderHeight;
@property (nonatomic, strong) WHomePageHeaderView *qyParm_headerView;
@property (nonatomic, copy) void (^qyParm_refreshEndHandler)(void);

@end

@implementation HomePageRelationVC

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    self.view.backgroundColor = kBackgroundColor;
    self.qyParm_headerView.frame = CGRectMake(0, 0, self.view.width, self.qyParm_headerView.height);
    [self.tableView reloadData];

   
    [self getIntData];
}

- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler {
    self.qyParm_refreshEndHandler = qyParm_refreshEndHandler;
    [self getIntData];
}



-(void)setQyParm_baseModel:(QYCLA_HomePageBaseModel *)qyParm_baseModel{
    _qyParm_baseModel = qyParm_baseModel;
    [self.qyParm_headerView setQyParm_baseModel:self.qyParm_baseModel];
    
//    if (self.qyParm_baseModel.room_count.intValue>0) {
//        [self getRoomData];
//    }
}

- (void)getIntData {
    
    NSMutableDictionary * dic = [NSMutableDictionary dictionary];
    [dic setValue:self.user_id forKey:@"to_user_id"];
    
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/user/getUserIntimacyListDistinctTop" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *dicD = [NSDictionary dictionaryWithDictionary:responseObject[@"d"]];
        NSArray *arr = [NSArray yy_modelArrayWithClass:[TFBtwRelationModel class] json:[dicD valueForKey:@"list"]];
        [weakSelf.qyParm_headerView btwSetArray:arr];
        
        if (self.qyParm_refreshEndHandler) {
            self.qyParm_refreshEndHandler();
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        if (self.qyParm_refreshEndHandler) {
            self.qyParm_refreshEndHandler();
        }
    }];
}

- (void)getRoomData {
    
    MJWeakSelf
    NSDictionary *par = @{@"page":@"1",kHMD("pagesize"):kHMD("999"),kHMD("location"):kHMD("user"),kHMD("to_user_id"):self.user_id};
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOHomeCategory pamameters:par qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSArray *list = [NSArray yy_modelArrayWithClass:[QYCLA_HomeCategoryModel class] json:[[data valueForKey:@"list"] yy_modelToJSONString]];
        [weakSelf.qyParm_headerView setQyParm_roomArray:list];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:NO];
    
}


- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 1;
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 1;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
  
    UITableViewCell *tacell = [tableView dequeueReusableCellWithIdentifier:kHMD("tablecell")];
    tacell.selectionStyle = UITableViewCellSelectionStyleNone;
    if (tacell.contentView.subviews.count > 0) {
        
    }else{
        [tacell.contentView addSubview:self.qyParm_headerView];
    }
    return tacell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return self.qyParm_headerView.height;
}

#pragma mark 懒加载
- (WHomePageHeaderView *)qyParm_headerView{
    if (!_qyParm_headerView) {
        WHomePageHeaderView *qyParm_headView = [[WHomePageHeaderView alloc] initwithImg:nil];
        _qyParm_headerView = qyParm_headView;
        [qyParm_headView setQyParm_roomArray:@[]];
        [qyParm_headView setQyParm_skillArray:@[]];

        MJWeakSelf
        [qyParm_headView setQyParm_changeHeight:^(CGFloat height) {
                height += 70;
            weakSelf.qyParm_headerView.frame = CGRectMake(0, 0, kWidth, height);
            if (weakSelf.qyParm_originHeaderHeight == height) {
                return ;
            } else {
                weakSelf.qyParm_originHeaderHeight = height;
                [weakSelf.tableView reloadData];
            }
        }];
    }
    return _qyParm_headerView;
}

-(BaseTableView *)tableView{
    if (!_tableView) {
        _tableView = [[BaseTableView alloc] initWithFrame:CGRectZero];
        [_tableView qyFunc_contentInsetAdjustmentBehavior];
        _tableView.dataSource = self;
        _tableView.delegate = self;
        _tableView.backgroundColor = UIColor.clearColor;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        [_tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:kHMD("tablecell")];

        [self.view addSubview:_tableView];
        [_tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.view);
        }];
    }
    return _tableView;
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

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
