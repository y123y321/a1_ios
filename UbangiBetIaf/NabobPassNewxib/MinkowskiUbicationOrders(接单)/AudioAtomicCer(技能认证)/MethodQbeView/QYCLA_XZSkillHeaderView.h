
#import <UIKit/UIKit.h>

@class XZSkillMyInfoModel,YZEBasicBannerModel;
NS_ASSUME_NONNULL_BEGIN

typedef enum : NSUInteger {
    XZSkillHeaderViewTypeNormel,
    XZSkillHeaderViewTypeSkill,
    XZSkillHeaderViewTypeJd,
    XZSkillHeaderViewTypeCount,
    XZSkillHeaderViewTypeSource
} XZSkillHeaderViewType;

@interface QYCLA_XZSkillHeaderView : UIView

- (instancetype)initWithHeaderType:(XZSkillHeaderViewType)type;

@property(strong, nonatomic) XZSkillMyInfoModel *model;

@property(strong, nonatomic) NSArray<YZEBasicBannerModel *> *qyParm_bannerArr;

@end

NS_ASSUME_NONNULL_END
