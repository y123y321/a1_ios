
#import <UIKit/UIKit.h>
#import "JXCategoryView.h"
NS_ASSUME_NONNULL_BEGIN
@class QYCLA_HomePageBaseModel;

@interface WUserGiftWallVC : UIViewController<JXCategoryListContentViewDelegate>
@property(nonatomic, copy) NSString *user_id;
@property(nonatomic, assign) BOOL isLight;

@property (nonatomic, strong) UICollectionView *qyParm_colletionView;
@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler;
@end

NS_ASSUME_NONNULL_END
