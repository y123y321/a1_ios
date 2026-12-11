//
//  QYCLA_LoveRankViewController.h
//  QYPUCT
//
//  Created by mac on 2023/9/21.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_LoveRankViewController : UIViewController<JXCategoryListContentViewDelegate>

@property (nonatomic, copy) NSString *room_id;

@end

NS_ASSUME_NONNULL_END
