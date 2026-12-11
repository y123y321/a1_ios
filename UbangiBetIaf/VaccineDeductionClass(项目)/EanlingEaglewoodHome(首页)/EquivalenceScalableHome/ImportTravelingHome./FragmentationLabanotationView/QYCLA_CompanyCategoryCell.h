
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class WSkillHomeModel,WSkillHomeCategoryModel;
@interface QYCLA_CompanyCategoryCell : UICollectionViewCell

- (void)setModel:(WSkillHomeModel *)model :(BOOL)qyParm_bgImg;

- (void)setModel2:(WSkillHomeCategoryModel *)model :(BOOL)qyParm_bgImg;


@property(nonatomic, strong) UILabel *qyParm_titleLab;
@property(nonatomic, strong) UILabel *qyParm_subTitleLab;

@property(nonatomic, strong) UIImageView *qyParm_bgImg;
@property(nonatomic, strong) UIColor *qyParm_bgColor;

@property(nonatomic, strong) UIView *botView;

- (void)clickRomm;
@end

NS_ASSUME_NONNULL_END
