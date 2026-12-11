//
//  QYCLA_HNZoneTopicListCell.h
//  QYPUCT
//
//  Created by xgy on 16/12/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class XZTagModel;

@interface QYCLA_HNZoneTopicListCell : UITableViewCell


+ (instancetype)qyFunc_createCellWithTableView:(UITableView *)tableView;

@property (strong, nonatomic) XZTagModel *model;

@end

NS_ASSUME_NONNULL_END
