
#import "QYCLA_UserRoomController.h"
#import "JXCategoryView.h"
#import "QYCLA_SearchNavigationBar.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SearchRoomController : UIViewController<JXCategoryListContentViewDelegate>
@property (nonatomic, copy) NSString *user_id;

- (void)qyFunc_searchWithSearchString:(NSString *)qyParm_searchString;
-(void)refreshSearchBar:(QYCLA_SearchNavigationBar *)searchBar;

@end

NS_ASSUME_NONNULL_END
