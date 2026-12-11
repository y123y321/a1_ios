//
//  QYCLA_HNZoneTopicListVC.h
//  QYPUCT
//
//  Created by xgy on 16/12/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_DefaultPageController.h"
#import "JXCategoryView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNZoneTopicListVC : QYCLA_DefaultPageController<UITableViewDelegate, UITableViewDataSource,JXCategoryListContentViewDelegate>


- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler;

@end

NS_ASSUME_NONNULL_END
