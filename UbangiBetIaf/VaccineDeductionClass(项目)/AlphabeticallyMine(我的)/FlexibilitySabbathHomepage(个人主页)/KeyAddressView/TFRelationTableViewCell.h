//
//  TFRelationTableViewCell.h
//  QYPUCT
//
//  Created by panda on 6/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "TFBtwRelationModel.h"
#import "QYCLA_UserModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface TFRelationTableViewCell : UITableViewCell

-(void)initData:(TFBtwRelationModel *)model user:(QYCLA_UserModel *)user;
@end

NS_ASSUME_NONNULL_END
