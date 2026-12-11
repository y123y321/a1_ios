
#import <UIKit/UIKit.h>

@class QYCLA_GiftListModel;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZRankBaseCell : UITableViewCell

@property (strong, nonatomic) QYCLA_GiftListModel *qyParm_rankModel;

@property (assign, nonatomic) NSInteger index;

@property (strong, nonatomic) UIImageView *qyParm_avtarView;

@property (strong, nonatomic) UIImageView *qyParm_crownImgView;

@property (strong, nonatomic) UIImageView *qyParm_giftImgView;

@property (strong, nonatomic) UILabel *qyParm_nameLabel;
@property (strong, nonatomic) UILabel *qyParm_numlabel;
@property (strong, nonatomic) UILabel *qyParm_moenyLabel;

- (void)initUI;

@end

@interface XZMyGiftFoodView : UIView

@property (strong, nonatomic) QYCLA_GiftListModel *qyParm_rankModel;

@property (strong, nonatomic) UIImageView *qyParm_avtarView;

@property (strong, nonatomic) UILabel *qyParm_nameLabel;
@property (strong, nonatomic) UILabel *qyParm_numlabel;
@property (strong, nonatomic) UILabel *qyParm_moenyLabel;
@property (strong, nonatomic) UIButton *qyParm_sendeGiftBtn;

@property (strong, nonatomic) UIView *qyParm_lineview;

@property (copy, nonatomic) void(^qyParm_callBack)();

- (void)initUI;

@end

NS_ASSUME_NONNULL_END
