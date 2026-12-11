//
//  TFGameView.h
//  QYPUCT
//
//  Created by panda on 11/10/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "GameModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface TFGameView : UIView

- (instancetype)initWithFrame:(CGRect)frame roomId:(NSString *)roomId gameModel:(GameModel *)gameModel;


@end

NS_ASSUME_NONNULL_END
