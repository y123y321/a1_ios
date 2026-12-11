
#import "QYCLA_PrivateChatDetailBubbleCell.h"
#import "QYCLA_PrivateChatDetailVoiceLayout.h"

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_PrivateChatDetailVoiceCell;
@protocol YZEPrivateChatDetailVoiceCellDelegate <YZEPrivateChatDetailBaseCellDelegate>

- (void)qyFunc_cell:(QYCLA_PrivateChatDetailVoiceCell *)cell didTouchToListenVoiceWithLayout:(QYCLA_PrivateChatDetailVoiceLayout *)layout indexPath:(NSIndexPath *)indexPath;

@end

@interface QYCLA_PrivateChatDetailVoiceCell : QYCLA_PrivateChatDetailBubbleCell

@property (nonatomic, weak) id<YZEPrivateChatDetailVoiceCellDelegate> delegate;

- (void)qyFunc_changePlayingStatus:(BOOL)isPlaying;


@end

NS_ASSUME_NONNULL_END
