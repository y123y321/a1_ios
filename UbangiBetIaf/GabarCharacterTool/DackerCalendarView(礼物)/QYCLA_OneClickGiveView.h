//
//  QYCLA_OneClickGiveView.h
//  QYPUCT
//
//  Created by mac on 2023/9/18.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "QYCLA_BaseGiftModel.h"
#import "QYCLA_BaseGiftRecieveUserView.h"
#import "QYCLA_OneClickGiftPackView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_OneClickGiveView : UIView

@property (nonatomic, weak) UIButton *allSelectedBtn;
@property (nonatomic, weak) QYCLA_BaseGiftRecieveUserView *qyParm_recieveUserView;
@property (nonatomic, strong) QYCLA_OneClickGiftPackView *qyParm_packView;

@property (nonatomic, copy) void (^qyParm_sendHandler)(NSArray *giftArrs);

- (void)checkButtonStatus;

@end

NS_ASSUME_NONNULL_END
