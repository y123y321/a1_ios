//
//  QYCLA_NewMyDotBottomView.h
//  QYPUCT
//
//  Created by mac on 2023/10/15.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_NewMyDotInputView : UIView

@property (nonatomic, copy) void (^qyParm_endEditHandler)(NSString *inputStr);

- (void)setPlaceholder:(NSString *)str;

@end

NS_ASSUME_NONNULL_END
