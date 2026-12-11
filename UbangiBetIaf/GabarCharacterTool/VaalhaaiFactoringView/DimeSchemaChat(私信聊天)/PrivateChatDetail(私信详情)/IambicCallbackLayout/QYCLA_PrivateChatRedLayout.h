//
//  QYCLA_PrivateChatRedLayout.h
//  QYPUCT
//
//  Created by xgy on 31/10/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_PrivateChatDetailBaseLayout.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PrivateChatRedLayout : QYCLA_PrivateChatDetailBaseLayout

@property (nonatomic, assign, readonly) CGRect qyParm_redpViewLayout;

@property (nonatomic, assign, readonly) CGRect qyParm_giftLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_expLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_giftImageViewLayout;


@property (nonatomic, copy, readonly) NSString *qyParm_giftString;
@property (nonatomic, copy, readonly) NSString *qyParm_expString;

@end

NS_ASSUME_NONNULL_END
