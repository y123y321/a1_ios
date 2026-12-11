
#import "QYCLA_PrivateChatDetailBaseCell.h"
#import "QYCLA_PrivateChatDetailOrderLayout.h"

NS_ASSUME_NONNULL_BEGIN


@class QYCLA_PrivateChatDetailOrderCell;
@protocol YZEPrivateChatDetailOrderCellDelegate <YZEPrivateChatDetailBaseCellDelegate>

- (void)qyFunc_cell:(QYCLA_PrivateChatDetailOrderCell *)cell didTouchToAgreeWithLayout:(QYCLA_PrivateChatDetailOrderLayout *)layout indexPath:(NSIndexPath *)indexPath;

@end

@interface QYCLA_PrivateChatDetailOrderCell : QYCLA_PrivateChatDetailBaseCell

@property (nonatomic, weak) id<YZEPrivateChatDetailOrderCellDelegate> orderCellDelegate;

@property (nonatomic, assign) BOOL qyParm_orderStatus;

@property (nonatomic, assign) BOOL bottomClick;

@property (nonatomic, assign) BOOL qyParm_isTechnician;

@end

NS_ASSUME_NONNULL_END
