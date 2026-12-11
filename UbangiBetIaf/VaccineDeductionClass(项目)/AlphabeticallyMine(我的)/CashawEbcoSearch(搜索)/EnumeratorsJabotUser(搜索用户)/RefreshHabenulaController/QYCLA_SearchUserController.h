
#import "QYCLA_UserRelationRefreshBaseController.h"
#import "JXCategoryView.h"
#import "QYCLA_SearchNavigationBar.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SearchUserController : UIViewController<JXCategoryListContentViewDelegate>

- (void)qyFunc_searchWithSearchString:(NSString *)qyParm_searchString;

-(void)refreshSearchBar:(QYCLA_SearchNavigationBar *)searchBar;
@end

NS_ASSUME_NONNULL_END
