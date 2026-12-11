
#import "QYCLA_PrivateChatDetailBaseCell.h"
#import "QYCLA_PrivateChatDetailVideoLayout.h"
NS_ASSUME_NONNULL_BEGIN


@class QYCLA_PrivateChatDetailVideoCell;
@protocol YZEPrivateChatDetailVideoCellDelegate <YZEPrivateChatDetailBaseCellDelegate>

- (void)qyFunc_cell:(QYCLA_PrivateChatDetailVideoCell *)cell didTouchToBrowseVideoWithLayout:(QYCLA_PrivateChatDetailVideoLayout *)layout indexPath:(NSIndexPath *)indexPath;

@end

@interface QYCLA_PrivateChatDetailVideoCell : QYCLA_PrivateChatDetailBaseCell

@property (nonatomic, weak) id<YZEPrivateChatDetailVideoCellDelegate> delegate;

@end

NS_ASSUME_NONNULL_END
