//
//  QYCLA_BeckoningCallView.h
//  QYPUCT
//
//  Created by wqw on 2022/3/24.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_XdlmCardConfigModel;
@interface QYCLA_BeckoningCallView : UIView

@property(nonatomic, assign) BOOL isBoss;

@property(nonatomic, assign) BOOL isXdlm;
@property(nonatomic, strong) QYCLA_XdlmCardConfigModel *configModel;

@property(nonatomic, strong) NSString *order_id;


- (void)sucMatch:(QYCLA_UserModel *)userModel ;

@end

NS_ASSUME_NONNULL_END
