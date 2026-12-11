//
//  QYCLA_MyTixianDetailCell.h
//  QYPUCT
//
//  Created by xgy on 7/11/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "QYCLA_MyGiftEarningModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyTixianDetailCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;
- (void)qyFunc_setCellDataWithModel:(QYCLA_MyGiftEarningTixianModel *)model;


@end

NS_ASSUME_NONNULL_END
