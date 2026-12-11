//
//  QYCLA_LoveRankTableCell.h
//  QYPUCT
//
//  Created by mac on 2023/9/21.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomLoveRankModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_LoveRankTableCell : UITableViewCell

@property(nonatomic,strong)QYCLA_VoiceRoomLoveRankModel *dataModel;

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
