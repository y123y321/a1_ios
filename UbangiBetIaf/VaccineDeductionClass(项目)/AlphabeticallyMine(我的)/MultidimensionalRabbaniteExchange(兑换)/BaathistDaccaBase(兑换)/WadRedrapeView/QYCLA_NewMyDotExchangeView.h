//
//  QYCLA_NewMyDotExchangeView.h
//  QYPUCT
//
//  Created by mac on 2023/10/15.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_NewMyDotExchangeView : UIView

@property (nonatomic, copy) void (^qyParm_toRecordHandler)(void);

@property (nonatomic, copy) void (^qyParm_pushHandler)(NSString *earning);


@property (nonatomic,assign) BOOL isGetCoin;

- (void)qyFunc_updateShareEarningWithEarning:(NSString *)earning;

@end

NS_ASSUME_NONNULL_END
