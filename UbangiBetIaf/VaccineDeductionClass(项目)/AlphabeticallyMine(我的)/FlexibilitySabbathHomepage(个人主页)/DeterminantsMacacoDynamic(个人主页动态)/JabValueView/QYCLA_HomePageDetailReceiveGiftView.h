
#define ITEM_HEIGHT         kScaleWidth(113)
#define MIN_LINE_SPACE      kScaleWidth(5)
#define MAX_COLUMN          3
#define COLLECTIONVIEW_Y    0 
#define GIFT_DEFAULT_HEIGHT kScaleWidth(30)
#import <UIKit/UIKit.h>
#import "QYCLA_GradientButton.h"

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_HomePageBaseModel,YZEHomePageBaseGiftListModel;

@interface YZEHomePageDetailReceiveGiftCell : UICollectionViewCell

@property (nonatomic, strong) UIButton *qyParm_typeBtn;

@property (nonatomic, weak) UIImageView *qyParm_bgView;

@property (nonatomic, weak) UILabel *qyParm_giftNameLabel;

@property (nonatomic, weak) UIImageView *giftImageView;

@property (nonatomic, weak) UILabel *qyParm_countLabel;

@property (nonatomic, weak) UIImageView *seleteImageView;

@property (nonatomic, weak) UIImageView *avatarImg;

@property (nonatomic, weak) UILabel *qyParm_nameLabel;

@property (nonatomic, weak) UIView *lockView;

- (void)qyFunc_setCellDataWithModel:(YZEHomePageBaseGiftListModel *)qyParm_giftModel ;
@end


@interface QYCLA_HomePageDetailReceiveGiftView : UIView
@property (nonatomic, weak) UICollectionView *qyParm_colletionView;


- (void)qyFunc_setViewDataWithModel:(QYCLA_HomePageBaseModel *)qyParm_baseModel;

@end

NS_ASSUME_NONNULL_END
