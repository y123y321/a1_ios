//
//  QYCLA_GuardRankTableCell.h
//  QYPUCT
//
//  Created by mac on 2023/9/21.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomGuardRankModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_GuardRankTableCell : UITableViewCell

@property(nonatomic,strong)QYCLA_VoiceRoomGuardRankModel *dataModel;

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
