//
//  QYCLA_APPCollectInfoVC.m
//  QYPUCT
//
//  Created by wqw on 2022/5/7.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_APPCollectInfoVC.h"
#import "WHC_AutoLayout.h"
//#import "QYCLA_SettingBaseLayout.h"

#import "QYCLA_APPCollectInfoDetailVC.h"

@interface QYCLA_APPCollectInfoVC ()

@property(nonatomic, strong) NSArray *timeArray;
@property(nonatomic, copy) NSString *colUrl;

@end

@implementation QYCLA_APPCollectInfoVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.tableView.backgroundColor =kBackgroundColor;
    self.gk_navTitle = @"APP收集个人信息清单";
    self.gk_navBackgroundColor = [UIColor clearColor];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
    [self getData];
}


- (void)getData {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"app/basic/collectInfoCategory" pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_APPCollectInfoModel class] json:responseObject[@"d"][@"list"]];
        [weakSelf.dataSourceArray removeAllObjects];
        [weakSelf.dataSourceArray  addObjectsFromArray:arr];;
        [weakSelf qyFunc_setUpItems];
        weakSelf.timeArray = responseObject[@"d"][@"time_range"];
        weakSelf.colUrl = responseObject[@"d"][@"content_url"];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
    
}

- (void)qyFunc_setUpItems {
    [super qyFunc_setUpItems];
    
    
    if (self.dataSourceArray.count > 0) {
        
        NSArray *arrr = self.dataSourceArray.mutableCopy;
        
        NSMutableArray *arrrr2 = @[].mutableCopy;
        
        MJWeakSelf
        for (QYCLA_APPCollectInfoModel *model in arrr) {
            QYCLA_SettingBaseModel *about = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:model.collect_info_title];
            QYCLA_SettingBaseLayout *aboutlayout = [[QYCLA_SettingBaseLayout alloc] init];
            [aboutlayout qyFunc_setLayoutWithModel:about];


            about.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {

                QYCLA_APPCollectInfoDetailVC *black = [[QYCLA_APPCollectInfoDetailVC alloc] init];
                black.collUrl = weakSelf.colUrl;
                black.timeArray = weakSelf.timeArray;
                black.collID = model.collect_info_id;
                [weakSelf.navigationController pushViewController:black animated:YES];

        //        [QYCLA_YZEGlobalTool qyFunc_pushWebVC:[qyParm_MCOCollectInfoPtotocol qyFunc_returnWebUrl]];
            };

            [arrrr2 addObject:aboutlayout];
        }
        QYCLA_SectionModel *section1 = [[QYCLA_SectionModel alloc] init];
        section1.items = arrrr2;
    //    section1.headHeight = kScaleWidth(16);

        [self.dataSourceArray removeAllObjects];
        [self.dataSourceArray addObject:section1];

        [self.tableView reloadData];
    }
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


@end
