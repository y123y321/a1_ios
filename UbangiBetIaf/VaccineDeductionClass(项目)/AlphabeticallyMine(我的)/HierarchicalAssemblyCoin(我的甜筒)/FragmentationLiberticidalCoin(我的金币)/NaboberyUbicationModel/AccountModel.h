//
//  AccountModel.h
//  QYPUCT
//
//  Created by panda on 17/7/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface AccountModel : NSObject


@property (nonatomic, copy) NSString * account;
@property (nonatomic, copy) NSString * real_name;
@property (nonatomic, copy) NSString * account_phone;
@property (nonatomic, strong) NSArray * withdrawTypes;

@end


@interface WithdrawTypesModel : NSObject


@property (nonatomic, copy) NSString * recommended;
@property (nonatomic, copy) NSString * withdraw_id;
@property (nonatomic, copy) NSString * name;
@property (nonatomic, copy) NSString * des;
@property (nonatomic, assign) BOOL isSelete;

@end

NS_ASSUME_NONNULL_END

