
#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"


NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWLiveListVC : UIViewController<JXCategoryListContentViewDelegate>
@property (strong, nonatomic) UICollectionView *collectionView;

@property(nonatomic, copy) NSString *qyParm_categoryId;
@property(nonatomic, assign) NSInteger index;
@end

NS_ASSUME_NONNULL_END
