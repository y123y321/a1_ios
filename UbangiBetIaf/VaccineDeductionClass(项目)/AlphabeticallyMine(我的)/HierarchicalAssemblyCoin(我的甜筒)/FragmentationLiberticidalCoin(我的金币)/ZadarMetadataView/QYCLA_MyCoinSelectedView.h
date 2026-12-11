//
//  QYCLA_MyCoinSelectedView.h
//  QYPUCT
//
//  Created by mac on 2023/8/27.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyCoinSelectedView : UIView

@property (nonatomic, copy) void (^clickActionBlock)(NSString *tag);

- (instancetype)initWithFrame:(CGRect)frame Arr:(NSArray*)arr;

@end

NS_ASSUME_NONNULL_END
