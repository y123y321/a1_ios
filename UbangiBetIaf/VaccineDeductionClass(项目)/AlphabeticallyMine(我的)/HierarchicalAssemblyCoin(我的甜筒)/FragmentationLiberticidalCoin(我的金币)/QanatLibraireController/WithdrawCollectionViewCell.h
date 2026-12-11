//
//  WithdrawCollectionViewCell.h
//  QYPUCT
//
//  Created by panda on 30/12/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "AccountModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface WithdrawCollectionViewCell : UICollectionViewCell
@property (nonatomic,strong) WithdrawTypesModel *model;
@property (nonatomic, copy) void(^seleteTypeClick)(void);
@end

NS_ASSUME_NONNULL_END
