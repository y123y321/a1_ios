//
//  SearchRoomTableViewCell.h
//  QYPUCT
//
//  Created by panda on 5/7/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "QYCLA_HomeCategoryModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface SearchRoomTableViewCell : UITableViewCell
- (void)qyFunc_serarchStr:(NSString *)searchStr;
@property (nonatomic,strong) QYCLA_HomeCategoryModel * model;

@property (nonatomic, copy) BlockPVoid collecClick;

@end

NS_ASSUME_NONNULL_END
