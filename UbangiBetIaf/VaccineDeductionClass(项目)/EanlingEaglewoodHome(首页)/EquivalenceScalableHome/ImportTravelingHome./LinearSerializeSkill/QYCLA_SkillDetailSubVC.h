


NS_ASSUME_NONNULL_BEGIN
@class WSkillHomeCategoryModel;
@interface QYCLA_SkillDetailSubVC : UIViewController
@property(nonatomic, copy) NSString *skill_id;

@property(nonatomic, strong) WSkillHomeCategoryModel *qyParm_skillModel;


@property(nonatomic, strong) UILabel *qyParm_titleLab;
@property(nonatomic, strong) UILabel *qyParm_contentLab;
@property(nonatomic, strong) UIImageView *qyParm_contentImg;
@end

NS_ASSUME_NONNULL_END
