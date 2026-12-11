
#import <UIKit/UIKit.h>
#import <JXCategoryView.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWMiningJackpotListVC : UIViewController<JXCategoryListContentViewDelegate>

@property(nonatomic, assign) BOOL isDream;

@property (nonatomic, strong) NSArray *qyParm_modelArr;
@end

NS_ASSUME_NONNULL_END
