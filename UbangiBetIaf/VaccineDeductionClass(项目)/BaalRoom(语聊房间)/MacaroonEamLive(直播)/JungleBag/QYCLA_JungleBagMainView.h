//
//  QYCLA_JungleBagMainView.h
//  QYPUCT
//
//  Created by wqw on 2022/4/20.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_JungleBagMainView : UIView

- (instancetype)initWithFrame:(CGRect)frame withIsMyLive:(BOOL)ismyLive;

@property(nonatomic, copy) NSString *to_user_id;

@end

NS_ASSUME_NONNULL_END
