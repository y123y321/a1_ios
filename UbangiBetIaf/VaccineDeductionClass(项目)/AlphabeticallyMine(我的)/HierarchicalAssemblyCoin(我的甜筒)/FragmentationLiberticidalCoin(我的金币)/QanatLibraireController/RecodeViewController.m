//
//  RecodeViewController.m
//  QYPUCT
//
//  Created by panda on 26/7/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "RecodeViewController.h"
#import "RecodeModel.h"
#import "RecodeModelTableViewCell.h"
#import "UIScrollView+EmptyDataSet.h"


@interface RecodeViewController ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>
@property (weak, nonatomic) IBOutlet UITableView *tableView;
@property (nonatomic,strong) NSArray *listArray;
@end

@implementation RecodeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    self.gk_navTitle = @"提现记录";
    
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.emptyDataSetSource = self;
    self.tableView.emptyDataSetDelegate = self;
    
    self.tableView.estimatedRowHeight = 200;
    [self.tableView registerNib:[UINib nibWithNibName:@"RecodeModelTableViewCell" bundle:nil] forCellReuseIdentifier:@"RecodeModelTableViewCell"];
    
    [self requestData];
}

-(void)requestData{
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/withdraw/log" pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *dic = [NSDictionary dictionaryWithDictionary:responseObject[@"d"]];
        if (dic[@"list"] != nil){
            self.listArray = [NSArray yy_modelArrayWithClass:[RecodeModel class] json:dic[@"list"]];
            
            [self.tableView reloadData];
        }
    
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        }];
}

-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.listArray.count;
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return UITableViewAutomaticDimension;
}
-(CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section{
    return 0.0000000001;
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    RecodeModelTableViewCell * cell = [tableView dequeueReusableCellWithIdentifier:@"RecodeModelTableViewCell" forIndexPath:indexPath];
    cell.model = [self.listArray ls_objectAtIndex:indexPath.row];
    return cell;
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"暂时没有提现记录哦";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(14);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListImage;
}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -30;
}

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return true;
}

@end
