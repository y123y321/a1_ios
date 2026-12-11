//
//  TFRabbitPersonView.m
//  QYPUCT
//
//  Created by panda on 7/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//


#import "TFPlayEggRecodeView.h"
#import "TFRecodeViewTableViewCell.h"
#import "TFRecodeViewCell.h"
#import "PlayEggRecode.h"


@interface TFPlayEggRecodeView ()<UITableViewDelegate,UITableViewDataSource>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSArray *dataSourceArray;
@property (nonatomic, strong) UIView *containerView;

@end


@implementation TFPlayEggRecodeView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self initView];
        [self qyFunc_showView];
        [self requestData];
    }
    return self;
}

-(void)initView{
    
    kWeakSelf
    UIView *alphaView = [[UIView alloc] initWithFrame:self.bounds];
    alphaView.userInteractionEnabled = true;
    [self addSubview:alphaView];
    [alphaView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf qyFunc_hideView];
    }]];
    
    [self addSubview:self.containerView];

    UIImageView *imageView = [[UIImageView alloc] init];
    imageView.contentMode = UIViewContentModeScaleToFill;
    imageView.image = [UIImage imageNamed:@"playegg_gift_recode_bg"];
    [self.containerView addSubview:imageView];
    [imageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.bottom.equalTo(self.containerView);
    }];
    
    
    UIButton *deleteBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [deleteBtn setImage:[UIImage imageNamed:@"playegg_delete"] forState:UIControlStateNormal];
    [self.containerView addSubview:deleteBtn];
    [deleteBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(66));
        make.right.offset(-kScaleWidth(10));
    }];
    [deleteBtn addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    
    
    [self.containerView addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(120));
        make.left.offset(kScaleWidth(21));
        make.right.offset(-kScaleWidth(21));
        make.bottom.offset(-kScaleWidth(30));
    }];
}

-(void)requestData{
    
    kWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/capsule_toys/ajaxRewardList") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];
        weakSelf.dataSourceArray = [NSArray yy_modelArrayWithClass:[PlayEggRecode class] json:[data valueForKey:@"list"]];
        [weakSelf.tableView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}


-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.dataSourceArray.count;
}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{

    PlayEggRecode *model  = [self.dataSourceArray ls_objectAtIndex:indexPath.row];
    
    NSUInteger count = 0;
    if ( model.capsule_toys_start_result.count % 4 == 0) {
        count = model.capsule_toys_start_result.count / 4;
    }else{
        count = model.capsule_toys_start_result.count / 4 +1;
    }
    
    return kScaleWidth(74) * count + kScaleWidth(36);

}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    TFRecodeViewTableViewCell * cell = [tableView dequeueReusableCellWithIdentifier:@"TFRecodeViewTableViewCell" forIndexPath:indexPath];
    PlayEggRecode *model = [self.dataSourceArray ls_objectAtIndex:indexPath.row];
    cell.model = model;
    return cell;
}

#pragma mark 懒加载
-(UITableView *)tableView{
    if (!_tableView){
        _tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.dataSource = self;
        _tableView.delegate = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.estimatedRowHeight =  kScaleWidth(80);
        _tableView.contentInset = UIEdgeInsetsMake(6, 0, 6, 0);
        _tableView.backgroundColor = [UIColor clearColor];
        [_tableView registerClass:[TFRecodeViewTableViewCell class] forCellReuseIdentifier:@"TFRecodeViewTableViewCell"];

        [_tableView qyFunc_contentInsetAdjustmentBehavior];
    
    }
    return _tableView;
}
-(UIView *)containerView{
    if (!_containerView) {
        CGFloat height = kScaleWidth(475) + kScaleWidth(70);
        _containerView = [[UIView alloc] initWithFrame:CGRectMake(0,kHeight, kWidth, height)];
        _containerView.backgroundColor = [UIColor clearColor];
    
    }
    return _containerView;
}

- (void)qyFunc_hideView {
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (void)qyFunc_showView {
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
    }];
}

@end
