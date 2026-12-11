
#import <UIKit/UIKit.h>
#import "QYCLA_WHPUserIconView.h"

NS_ASSUME_NONNULL_BEGIN

@protocol BtwCellDelegate <NSObject>

- (void)cellClickDelete:(NSInteger)row;

@end


@class QYCLA_WHPBtwInfoModel;
@interface QYCLA_WHomePageBtwCell : UICollectionViewCell

@property(nonatomic, assign) NSInteger index;
@property(nonatomic, assign) BOOL isEdit;
@property(nonatomic,weak)id<BtwCellDelegate> delegate;
@property(nonatomic, strong) QYCLA_WHPBtwInfoModel *infoModel;
@property(nonatomic, weak) QYCLA_WHPUserIconView *iconView;

- (void)showEmptView;

@end

NS_ASSUME_NONNULL_END
