
#import <UIKit/UIKit.h>
#import "JXPagerView.h"


NS_ASSUME_NONNULL_BEGIN
@class WSkillHomeCategoryModel;
@interface QYCLA_SkillSubVC : UIViewController<JXPagerViewListViewDelegate,UITableViewDataSource,UITableViewDelegate>

- (void)qyFunc_getData ;



@property(nonatomic, copy) void (^qyParm_refreshEndBlock)(void);
@property(nonatomic, copy) NSString *tt_id;
@property(nonatomic, copy) void (^qyParm_backSkillInfoBlock)(WSkillHomeCategoryModel *);




@property (nonatomic, copy) NSString *qyParm_level_category;
@property (nonatomic, copy) NSString *qyParm_gender_category;
@property (nonatomic, copy) NSString *qyParm_other_parm;
@property(nonatomic, copy) NSString *skill_id;

@end

NS_ASSUME_NONNULL_END
