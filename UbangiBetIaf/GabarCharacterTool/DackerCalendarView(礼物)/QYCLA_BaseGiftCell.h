
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_BaseGiftDetailModel;

@interface QYCLA_BaseGiftCell : UICollectionViewCell
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *qyParm_nameLabel;
@property (nonatomic, weak) UILabel *detailLabel;

@property (nonatomic, weak) UIImageView *qyParm_lockImgView;


@property (nonatomic, weak) UILabel *qyParm_drawTipLabel;



- (void)qyFunc_setUpCell;

- (void)qyFunc_setCellDataWithModel:(QYCLA_BaseGiftDetailModel *)model;
@end

NS_ASSUME_NONNULL_END
