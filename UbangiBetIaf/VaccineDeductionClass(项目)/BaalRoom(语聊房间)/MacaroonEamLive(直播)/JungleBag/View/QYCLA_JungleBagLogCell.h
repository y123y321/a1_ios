//
//  QYCLA_JungleBagLogCell.h
//  QYPUCT
//
//  Created by wqw on 2022/4/20.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_JungleBagLogModel;
@interface QYCLA_JungleBagLogCell : UITableViewCell

- (void)ksetDataModel:(QYCLA_JungleBagLogModel *)model :(BOOL)ismyLive;

@end

NS_ASSUME_NONNULL_END
