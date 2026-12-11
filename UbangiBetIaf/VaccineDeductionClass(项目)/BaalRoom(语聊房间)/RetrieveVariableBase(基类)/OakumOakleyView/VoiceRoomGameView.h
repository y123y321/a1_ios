//
//  VoiceRoomGameView.h
//  QYPUCT
//
//  Created by panda on 12/5/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomBaseController;

@interface VoiceRoomGameView : UIView
- (instancetype)initWithGameFrame:(CGRect)frame qyParm_baseModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel gameArray:(NSArray *)gameArray;
@end

NS_ASSUME_NONNULL_END
