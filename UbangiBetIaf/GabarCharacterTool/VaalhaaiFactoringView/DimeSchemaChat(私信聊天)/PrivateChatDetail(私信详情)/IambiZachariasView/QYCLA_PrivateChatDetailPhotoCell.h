
#import "QYCLA_PrivateChatDetailBaseCell.h"
#import "QYCLA_PrivateChatDetailPhotoLayout.h"

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_PrivateChatDetailPhotoCell;
@protocol YZEPrivateChatDetailPhotoCellDelegate <YZEPrivateChatDetailBaseCellDelegate>

- (void)qyFunc_cell:(QYCLA_PrivateChatDetailPhotoCell *)cell didTouchToBrowsePhotoWithLayout:(QYCLA_PrivateChatDetailPhotoLayout *)layout indexPath:(NSIndexPath *)indexPath;

@end
@interface QYCLA_PrivateChatDetailPhotoCell : QYCLA_PrivateChatDetailBaseCell

@property (nonatomic, weak) id<YZEPrivateChatDetailPhotoCellDelegate> delegate;
@property (nonatomic, weak) UIImageView *qyParm_photoImageView;
@end

NS_ASSUME_NONNULL_END
