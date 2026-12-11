//
//  QYCLA_BeckTipsView.h
//  QYPUCT
//
//  Created by wqw on 2022/3/24.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_BeckTipsView : UIView


- (instancetype)initBottom;


- (void)kSetTitle :(NSString *)title withContent:(NSString *)cont content2:(NSString *)cont2 withBotString:(NSString *)botStr imageName:(NSString *)img click:(void(^)(void))block;

+ (void)showSheet:(UIView *)view ;
+ (void)showSheet:(UIView *)view clickClose:(BOOL)isClose ;




+ (void)showViewByTitle:(NSString *)title content:(NSString *)content leftTitle:(NSString *)leftTitl leftAction:(void (^)(void))leftAction rightRititle:(NSString *)rightRititle rightAction:(void (^)(void))rightAction;

@end

NS_ASSUME_NONNULL_END
