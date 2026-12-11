//
//  QYCLA_APPCollectInfoDetailVC.m
//  QYPUCT
//
//  Created by wqw on 2022/5/7.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_APPCollectInfoDetailVC.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_SettingBaseCell.h"
#import "QYCLA_APPCollectInfoCell.h"


@implementation QYCLA_APPCollectInfoModel

@end

@implementation QYCLA_APPCollectInfoDetail2Model

@end

@implementation QYCLA_APPCollectInfoDetailModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"collect_info_scene":[QYCLA_APPCollectInfoDetail2Model class]};
}

@end




@interface QYCLA_APPCollectInfoDetailVC ()<UITableViewDelegate, UITableViewDataSource>

@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@property(nonatomic, strong) QYCLA_SettingBaseModel *topModel;


@end

@implementation QYCLA_APPCollectInfoDetailVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"APP收集个人信息清单";
    
    
    
    
    self.tableView.backgroundColor =kBackgroundColor;
    self.view.backgroundColor = kBackgroundColor;
    [self qyFunc_setUpView];
    
}

- (void)getData {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"app/basic/collectInfoListing" pamameters:@{@"category_id":self.collID,@"time_range":self.topModel.detail} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_APPCollectInfoDetailModel class] json:responseObject[@"d"][@"list"]];
        [weakSelf.dataSourceArray removeAllObjects];
        [weakSelf.dataSourceArray  addObjectsFromArray:arr];;
        [weakSelf.tableView reloadData];
//        weakSelf.timeArray = responseObject[@"d"][@"time_range"];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
    

}

- (void)setCollID:(NSString *)collID{
    _collID = collID;
    
    [self getData];
}

- (void)setTimeArray:(NSArray *)timeArray{
    _timeArray = timeArray;
    self.topModel.detail = timeArray[0];
}

- (void)showSelectDay {
    MJWeakSelf
    [QYCLA_YZEGlobalTool qyFunc_showSheet:self.timeArray blockArray:@[^{[weakSelf getDay:1];},^{[weakSelf getDay:2];},^{[weakSelf getDay:3];},^{[weakSelf getDay:4];}]];
}

- (void)getDay:(NSInteger)type{

    self.topModel.detail = self.timeArray[type-1];
    [self.tableView reloadSection:0 withRowAnimation:(UITableViewRowAnimationNone)];
    [self getData];
}



- (void)qyFunc_setUpView {
    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorColor = kLineColor;
    [tableView registerClass:[QYCLA_APPCollectInfoCell class] forCellReuseIdentifier:@"cell"];
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    [tableView whc_AutoSize:0 top:0 right:0 bottom:0];
    
    
    tableView.tableFooterView = [UIView new];
    
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 2;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) {
        return 1;
    }
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    if (indexPath.section == 0) {
        QYCLA_SettingBaseCell *cell = [QYCLA_SettingBaseCell qyFunc_cellWithTableView:tableView];
        QYCLA_SettingBaseLayout *clearCachelayout = [[QYCLA_SettingBaseLayout alloc] init];
        [clearCachelayout qyFunc_setLayoutWithModel:self.topModel];
        [cell qyFunc_setCellDataWithLayout:clearCachelayout];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        return cell;

    }else{
        QYCLA_APPCollectInfoCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cell"];;
        cell.index = indexPath;
        
        QYCLA_APPCollectInfoDetailModel *model = self.dataSourceArray[indexPath.row];
        [cell ksetDataModel:model];

        MJWeakSelf
        [cell setClickZK:^{
            model.isZk = !model.isZk;
            [tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        }];
        [cell setClickDetail:^(NSIndexPath * _Nonnull index2) {
            [QYCLA_YZEGlobalTool qyFunc_pushWebVC:[NSString stringWithFormat:@"%@/%@/%@",weakSelf.collUrl,[QYCLA_UserDefaults qyFunc_getUserModel].user_id,model.collect_info_id]];
        }];
        
        return cell;
    }
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        [self showSelectDay];
    }
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        return kScaleWidth(49);
    }
    return [QYCLA_APPCollectInfoCell whc_CellHeightForIndexPath:indexPath tableView:tableView];
}


- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    if (section == 0) {
        return 1;
    }
    return kScaleWidth(40);
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    if (section == 0) {
        return [UIView new];
    }
    UIView *qyParm_headerView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, tableView.bounds.size.width, kScaleWidth(16))] ;
    qyParm_headerView.backgroundColor = [UIColor clearColor];
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(14)];
    lab1.text = @"用户基本信息";
    [qyParm_headerView addSubview:lab1];
    lab1.whc_LeftSpace(kMargin16).whc_CenterY(0);
    
    return qyParm_headerView;
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section{
    return 0;
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    
    return _dataSourceArray;
    
}


- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
         CGFloat radius = 10.f;
         cell.backgroundColor = UIColor.clearColor;
         CAShapeLayer *normalLayer = [[CAShapeLayer alloc] init];
         CAShapeLayer *selectLayer = [[CAShapeLayer alloc] init];
         CGRect bounds = CGRectInset(cell.bounds, 0, 0);
         NSInteger rowNum = [tableView numberOfRowsInSection:indexPath.section];
         UIBezierPath *bezierPath = nil;
      if (rowNum == 1) {
          bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                             byRoundingCorners:UIRectCornerAllCorners
                                                   cornerRadii:CGSizeMake(radius, radius)];
      } else {
          if (indexPath.row == 0) {
              bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                                 byRoundingCorners:(UIRectCornerTopLeft|UIRectCornerTopRight)
                                                       cornerRadii:CGSizeMake(radius, radius)];
              
          } else if (indexPath.row == rowNum - 1) {
              bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                                 byRoundingCorners:(UIRectCornerBottomLeft|UIRectCornerBottomRight)
                                                       cornerRadii:CGSizeMake(radius, radius)];
          } else {
              bezierPath = [UIBezierPath bezierPathWithRect:bounds];
          }
      }
      normalLayer.path = bezierPath.CGPath;
      selectLayer.path = bezierPath.CGPath;
      
      
      UIView *nomarBgView = [[UIView alloc] initWithFrame:bounds];
      normalLayer.fillColor = [UIColor whiteColor].CGColor;
      [nomarBgView.layer insertSublayer:normalLayer atIndex:0];
    nomarBgView.backgroundColor = kBackgroundColor;
      cell.backgroundView = nomarBgView;
      
}

- (QYCLA_SettingBaseModel *)topModel{
    if (!_topModel) {
        QYCLA_SettingBaseModel *clearCache = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"时间段"];
        clearCache.detail = @"";
        _topModel = clearCache;
    }
    return _topModel;
}


@end
