//
//  QYCLA_NewMyDotViewController.h
//  QYPUCT
//
//  Created by mac on 2023/10/15.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "QYCLA_DefaultPageController.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_NewMyDotViewController : QYCLA_DefaultPageController

@property (nonatomic, copy) void (^qyParm_updateHandler)(void);

@end

NS_ASSUME_NONNULL_END
