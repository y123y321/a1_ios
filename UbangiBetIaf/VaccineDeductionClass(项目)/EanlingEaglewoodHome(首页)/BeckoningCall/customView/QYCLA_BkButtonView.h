//
//  QYCLA_BkButtonView.h
//  QYPUCT
//
//  Created by wqw on 2022/3/24.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef enum : NSUInteger {
    xdlmTypeJxdd,
    xdlmTypeJxth,
    xdlmTypeSl,
    xdlmTypeXzlk,
} XDLMBtnType;

@interface QYCLA_BkButtonView : UIView

- (instancetype)initByLm:(BOOL)isXdlm;

- (instancetype)initByLk;

@property(nonatomic, assign) XDLMBtnType btnType;

- (void)ksetContent:(NSString *)cont;

@property(nonatomic, assign) BOOL isJsfw;

@end

NS_ASSUME_NONNULL_END
