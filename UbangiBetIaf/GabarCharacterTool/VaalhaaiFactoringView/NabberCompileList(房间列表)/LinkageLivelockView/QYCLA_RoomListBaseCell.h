
#import <UIKit/UIKit.h>
#import "QYCLA_HomeCategoryModel.h"
#import "QYCLA_AmplitudeView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_RoomListBaseCell : UICollectionViewCell

@property (nonatomic, strong) QYCLA_HomeCategoryModel *model;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_coverImageView;
@property (nonatomic, weak) UIButton *qyParm_maskImageView;
@property (nonatomic, weak) UILabel *roomNameLabel;
@property (nonatomic, weak) UILabel *qyParm_typeLabel;
@property (nonatomic, weak) UILabel *qyParm_onlineLabel;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;

@property (nonatomic, strong) UILabel *qyParm_numLabel;
@property (nonatomic, weak) UIImageView *qyParm_lockImageView;
@property (nonatomic, weak) QYCLA_AmplitudeView *qyParm_amplitudeView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_HomeCategoryModel *)model;

- (void)qyFunc_config;


@end

NS_ASSUME_NONNULL_END
