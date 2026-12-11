//
//  WithdrawModel.h
//  QYPUCT
//
//  Created by panda on 30/12/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface WithdrawModel : NSObject
@property (nonatomic, copy) NSString *service_charge;
@property (nonatomic, copy) NSString *notice;
@property (nonatomic, copy) NSString *month_limit_notice;
@property (nonatomic, copy) NSString *withdraw_cash;

@end

NS_ASSUME_NONNULL_END

