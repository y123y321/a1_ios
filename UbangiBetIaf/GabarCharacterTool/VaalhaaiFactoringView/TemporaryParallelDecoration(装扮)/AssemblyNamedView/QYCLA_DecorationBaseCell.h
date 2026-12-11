
#import <UIKit/UIKit.h>
#import "QYCLA_DecorationBaseModel.h"
#import "QYCLA_GradientLabel.h"

NS_ASSUME_NONNULL_BEGIN
@interface QYCLA_DecorationBaseCell : UICollectionViewCell
@property (nonatomic, weak) UILabel *qyParm_nameLabel;
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UIView *containerView;

@property (nonatomic, weak) UIImageView *qyParm_cardImageView;
@property (nonatomic, weak) UIImageView *qyParm_playImageView;
@property (nonatomic, weak) QYCLA_GradientLabel *qyParm_timeLabel;



- (void)qyFunc_setCellDataWithModel:(QYCLA_DecorationBaseModel *)model;

- (void)qyFunc_setUpView;
@end

NS_ASSUME_NONNULL_END
