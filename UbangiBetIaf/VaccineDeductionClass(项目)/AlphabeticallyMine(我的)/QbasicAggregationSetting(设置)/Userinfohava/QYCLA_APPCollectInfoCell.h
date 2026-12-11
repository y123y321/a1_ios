//
//  QYCLA_APPCollectInfoCell.h
//  QYPUCT
//
//  Created by wqw on 2022/5/7.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_APPCollectInfoDetailModel;
@interface QYCLA_APPCollectInfoCell : UITableViewCell

@property(nonatomic, strong) NSIndexPath *index;

-(void)ksetDataModel:(QYCLA_APPCollectInfoDetailModel *)model;

@property(nonatomic, copy) void (^clickZK)(void);

@property(nonatomic, copy) void (^clickDetail)(NSIndexPath *);

@end

NS_ASSUME_NONNULL_END
