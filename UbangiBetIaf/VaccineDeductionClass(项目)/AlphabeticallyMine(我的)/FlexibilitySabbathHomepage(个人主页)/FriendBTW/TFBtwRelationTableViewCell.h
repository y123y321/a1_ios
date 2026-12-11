//
//  TFBtwRelationTableViewCell.h
//  QYPUCT
//
//  Created by panda on 5/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "ListByCategoryIdModel.h"
#import "IntimacyCategoryModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface TFBtwRelationTableViewCell : UITableViewCell

-(void)initData:(ListByCategoryIdModel *)model cateModel:(IntimacyCategoryModel *)cateModel user:(QYCLA_UserModel *)user;

@property (nonatomic,copy) void(^deleteRelation)(void);
@end

NS_ASSUME_NONNULL_END
