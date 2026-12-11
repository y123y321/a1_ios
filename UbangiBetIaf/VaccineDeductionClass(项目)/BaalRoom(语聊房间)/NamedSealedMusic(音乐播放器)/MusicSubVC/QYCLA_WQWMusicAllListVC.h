
#import <UIKit/UIKit.h>
#import <JXCategoryView.h>
#import "QYCLA_SearchNavigationBar.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWMusicAllListVC : UIViewController<JXCategoryListContentViewDelegate>

@property(nonatomic, assign) BOOL isSearch;

@property(nonatomic, strong) QYCLA_SearchNavigationBar *qyParm_search;

@end

NS_ASSUME_NONNULL_END
