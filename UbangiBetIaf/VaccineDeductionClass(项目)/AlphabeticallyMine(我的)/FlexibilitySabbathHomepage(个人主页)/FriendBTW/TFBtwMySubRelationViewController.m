//
//  TFBtwMySubRelationViewController.m
//  QYPUCT
//
//  Created by panda on 5/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFBtwMySubRelationViewController.h"
#import "TFBtwRelationTableViewCell.h"
#import "ListByCategoryIdModel.h"

@interface TFBtwMySubRelationViewController ()<UITableViewDelegate,UITableViewDataSource>
@property (nonatomic,strong)  BaseTableView *tableView;
@property (nonatomic,strong) NSMutableArray *listArray;
@end

@implementation TFBtwMySubRelationViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    self.listArray = [NSMutableArray array];
    [self.tableView registerClass:[TFBtwRelationTableViewCell class] forCellReuseIdentifier:@"TFBtwRelationTableViewCell"];
}

-(void)requestData{
    
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    [dic setValue:self.cateModel.intimacy_category_id forKey:@"intimacy_category_id"];
    [dic setValue:self.user.user_id forKey:@"to_user_id"];
    kWeakObj(self);
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"user/user/getUserIntimacyListByCategoryId" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        kStrongObj(self);
        self.listArray = (NSMutableArray *)[NSArray yy_modelArrayWithClass:[ListByCategoryIdModel class] json:responseObject[@"d"][@"list"]];
        
        [self.tableView endHeaderRefresh];
        self.tableView.emptyViewStatus = EmptyViewStatusEmpty;
        [self.tableView reloadData];

    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self.tableView endHeaderRefresh];
        self.tableView.emptyViewStatus = EmptyViewStatusError;
        [self.tableView reloadData];
    } showLoading:false];
}


-(void)reFreshManager{
    
    for (ListByCategoryIdModel * model in self.listArray) {
        model.selete = !model.selete;
    }
    [self.tableView reloadData];
}

-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.listArray.count;
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(144);
}
-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return 0.000001;
}
-(CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section{
    return 0.000001;
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    TFBtwRelationTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"TFBtwRelationTableViewCell" forIndexPath:indexPath];
    [cell initData:[self.listArray ls_objectAtIndex:indexPath.row] cateModel:self.cateModel user:self.user];
    
    cell.deleteRelation = ^{
        [self requestData];
    };
    return cell;
}
-(UIView *)listView{
    return self.view;
}

- (BaseTableView *)tableView{
    if (!_tableView) {
        _tableView = [[BaseTableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
        _tableView.delegate = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.dataSource = self;
        _tableView.showsVerticalScrollIndicator = false;
        _tableView.backgroundColor = [UIColor clearColor];
        
        [self.view addSubview:_tableView];
        [_tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.view);
        }];
        [_tableView addHeaderRefreshingBlock:^{
            [self requestData];
        }];
    }
    return _tableView;;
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
