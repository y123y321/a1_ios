
#import <UIKit/UIKit.h>
#import "QYCLA_DefaultPageController.h"
#import "JXPagerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_YZESkillSharingCategoryListVC : QYCLA_DefaultPageController <JXPagerViewListViewDelegate>

@property (nonatomic, assign) BOOL qyParm_byHome;

@property (nonatomic, copy) NSString *qyParm_skill_id;

@property (nonatomic, copy) NSString *titleName;

- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler;
- (void)reloadData ;


@property (nonatomic, copy) NSString *gender_category;
@property (nonatomic, copy) NSString *sort_category;
@property (nonatomic, copy) NSString *min_price;
@property (nonatomic, copy) NSString *max_price;

@end

NS_ASSUME_NONNULL_END
