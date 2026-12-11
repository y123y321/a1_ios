//
//  TFBtwMySubRelationViewController.h
//  QYPUCT
//
//  Created by panda on 5/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "JXCategoryView.h"
#import "IntimacyCategoryModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface TFBtwMySubRelationViewController : UIViewController<JXCategoryListContentViewDelegate>
@property (nonatomic,strong) IntimacyCategoryModel *cateModel;
@property (nonatomic,strong) QYCLA_UserModel *user;
-(void)reFreshManager;
@end

NS_ASSUME_NONNULL_END
