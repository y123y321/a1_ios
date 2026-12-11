
#import "QYCLA_GXCardView.h"

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceCardModel, GXCardViewCell;

@protocol YZEVoiceCardCellDelegate <NSObject>

- (void)qyFunc_didTouchAvatarWithCell:(GXCardViewCell *)cell ;

@end

@interface QYCLA_VoiceCardCell : GXCardViewCell
@property (nonatomic, weak) id<YZEVoiceCardCellDelegate> delegate;

- (void)qyFunc_setCellDataWithModel:(QYCLA_VoiceCardModel *)model;


- (void)qyFunc_voiceStatus;

- (void)qyFunc_pauseVoice;

- (void)qyFunc_stopVoice;

@end

NS_ASSUME_NONNULL_END
