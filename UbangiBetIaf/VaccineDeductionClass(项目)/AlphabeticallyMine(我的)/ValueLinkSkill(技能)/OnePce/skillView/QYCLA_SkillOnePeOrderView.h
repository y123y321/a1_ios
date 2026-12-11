
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN


@class NewMarketSkillList,QYCLA_SkillNewMarketModel;
@interface QYCLA_SkillOnePeOrderView : UIViewController
@property(nonatomic, strong) QYCLA_SkillNewMarketModel *skillModel;
@property(nonatomic, strong) NewMarketSkillList *infoModel;
@property(nonatomic, copy) void (^orderSuc)(void);

@end

NS_ASSUME_NONNULL_END
