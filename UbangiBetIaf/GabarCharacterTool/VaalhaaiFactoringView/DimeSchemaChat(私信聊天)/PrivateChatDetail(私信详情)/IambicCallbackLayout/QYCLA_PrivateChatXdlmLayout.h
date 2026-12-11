//
//  QYCLA_PrivateChatXdlmLayout.h
//  QYPUCT
//
//  Created by wqw on 2022/3/29.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_PrivateChatDetailBaseLayout.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PrivateChatXdlmLayout : QYCLA_PrivateChatDetailBaseLayout

@property (nonatomic, assign, readonly) CGRect qyParm_bubbleLayout;
@property (nonatomic, strong) UIImage *qyParm_bubbleImage;


@property (nonatomic, assign, readonly) CGRect qyParm_contentLabelLayout;
@property (nonatomic, strong) YYTextLayout *qyParm_contentTextLayout;

@end

NS_ASSUME_NONNULL_END
