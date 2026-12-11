
#import "QYCLA_VoiceRoomMessageCommonCell.h"
#import "QYCLA_VoiceRoomMessageChatLayout.h"
NS_ASSUME_NONNULL_BEGIN


@protocol YZEVoiceRoomMessageRedBagCellDelegate <NSObject>

- (void)qyFunc_clickRedBag:(QYCLA_VoiceRoomMessageChatLayout *)layout;
 
@end

@interface QYCLA_VoiceRoomMessageRedBagCell : QYCLA_VoiceRoomMessageCommonCell

@property(nonatomic,weak) id<YZEVoiceRoomMessageRedBagCellDelegate> delegate;

- (void)qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageChatLayout *)layout;

@end

NS_ASSUME_NONNULL_END
