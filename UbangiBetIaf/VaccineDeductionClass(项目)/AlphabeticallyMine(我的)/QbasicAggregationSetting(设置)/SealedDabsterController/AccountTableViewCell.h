//
//  AccountTableViewCell.h
//  QYPUCT
//
//  Created by panda on 9/9/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "QYCLA_UserModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface AccountTableViewCell : UITableViewCell
@property (nonatomic,strong) QYCLA_UserModel * model;
@property(nonatomic, copy) void (^deleteClick)(void);

@end

NS_ASSUME_NONNULL_END

