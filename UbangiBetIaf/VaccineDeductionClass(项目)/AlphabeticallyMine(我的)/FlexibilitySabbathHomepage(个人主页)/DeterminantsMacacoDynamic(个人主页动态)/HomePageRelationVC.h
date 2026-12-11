//
//  HomePageRelationVC.h
//  QYPUCT
//
//  Created by panda on 3/7/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "JXPagerView.h"
#import "QYCLA_HomePageBaseModel.h"
#import "WHomePageHeaderView.h"

NS_ASSUME_NONNULL_BEGIN

@interface HomePageRelationVC : UIViewController<JXPagerViewListViewDelegate>
@property (nonatomic, strong) QYCLA_HomePageBaseModel *qyParm_baseModel;
@property (nonatomic, copy) NSString *user_id;
- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler;

@end

NS_ASSUME_NONNULL_END
