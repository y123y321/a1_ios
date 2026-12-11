
#import "QYCLA_PrivateChatDetailBaseCell.h"

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_PrivateChatDetailBtwLayout;
@protocol QYCLA_PrivateChatDetailBtwCellDelegate <YZEPrivateChatDetailBaseCellDelegate>

- (void)qyFunc_cellDidTouchToAgreeWithLayout:(QYCLA_PrivateChatDetailBtwLayout *)layout indexPath:(NSIndexPath *)indexPath isAgree:(BOOL)isAgree;

- (void)qyFunc_cellDidTouchToSpiltWithLayout:(QYCLA_PrivateChatDetailBtwLayout *)layout indexPath:(NSIndexPath *)indexPath isAgree:(BOOL)isAgree;

@end


@interface QYCLA_PrivateChatDetailBtwCell : QYCLA_PrivateChatDetailBaseCell
@property (nonatomic, weak) id<QYCLA_PrivateChatDetailBtwCellDelegate> btwCellDelegate;

@end

NS_ASSUME_NONNULL_END
