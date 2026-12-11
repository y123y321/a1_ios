//
//  QYCLA_VoiceRoomGameCell.h
//  QYPUCT
//
//  Created by panda on 2/10/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "QYCLA_VoiceRoomMessageCommonCell.h"
#import "QYCLA_VoiceRoomGameLayout.h"

NS_ASSUME_NONNULL_BEGIN



@interface YZEGameImageCell : UICollectionViewCell
@property (nonatomic,strong) UIImageView *imageView;
@end

@interface QYCLA_VoiceRoomGameCell : QYCLA_VoiceRoomMessageCommonCell
- (void)qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomGameLayout *)layout;

@end

NS_ASSUME_NONNULL_END
