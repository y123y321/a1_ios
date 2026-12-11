//
//  QYCLA_VoiceRoomTotalHourDetailCell.h
//  QYPUCT
//
//  Created by xgy on 7/12/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomTotalDetailHourModel;

@interface QYCLA_VoiceRoomTotalHourDetailCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_VoiceRoomTotalDetailHourModel *)model;

@end

NS_ASSUME_NONNULL_END
