//
//  TFBtwRelationView.h
//  QYPUCT
//
//  Created by panda on 12/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "TFBtwRelationModel.h"
#import "IntimacyCategoryModel.h"
#import "QYCLA_UserModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface TFBtwRelationView : UIView

-(void)initData:(TFBtwRelationModel *)model cateModel:(IntimacyCategoryModel *)cateModel user:(QYCLA_UserModel *)user;
@end

NS_ASSUME_NONNULL_END
