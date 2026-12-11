//
//  SaleResultView.h
//  QYPUCT
//
//  Created by panda on 29/10/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BindInfoModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface SaleResultView : UIView


-(void)initWithType:(NSString *)type model:(BindInfoModel *)model;

@end

NS_ASSUME_NONNULL_END
