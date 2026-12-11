
#import "QYCLA_BaseBottomTitleView.h"

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_RoomSettingBackgroundModel;

@interface QYCLA_LiveEditBgCell : UICollectionViewCell

- (void)setDataModel:(QYCLA_RoomSettingBackgroundModel *)model;

@end





@interface QYCLA_LiveEditBgView : QYCLA_BaseBottomTitleView
@property(nonatomic, weak) UIScrollView *contentView;
@property(nonatomic, strong) NSArray *qyParm_roomBgBtnArr;

@end

NS_ASSUME_NONNULL_END
