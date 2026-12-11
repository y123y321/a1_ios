//
//  QYCLA_CYSkillListSubVC.h
//  QYPUCT
//
//  Created by xgy on 21/10/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "JXCategoryView.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_CYSkillListSubVC : UIViewController<JXCategoryListContentViewDelegate>
@property(nonatomic, copy) NSString *skill_id;

@end

NS_ASSUME_NONNULL_END
