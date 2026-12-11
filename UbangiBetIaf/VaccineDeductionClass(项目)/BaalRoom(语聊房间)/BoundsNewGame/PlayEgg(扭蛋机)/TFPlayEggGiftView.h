//
//  TFRabbitGiftView.h
//  QYPUCT
//
//  Created by panda on 8/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class PlayEggModel;
@interface TFPlayEggGiftView : UIView
- (void)qyFunc_setViewDataWithArray:(NSArray <PlayEggModel *>*)array;
@end

NS_ASSUME_NONNULL_END
