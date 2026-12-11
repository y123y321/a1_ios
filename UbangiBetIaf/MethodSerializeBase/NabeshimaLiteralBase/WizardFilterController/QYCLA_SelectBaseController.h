
#import <UIKit/UIKit.h>


NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SelectBaseController : UIViewController<UICollectionViewDataSource, UICollectionViewDelegate>

@property (nonatomic, copy) void (^qyParm_selectHandler)(void);
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

- (NSString *)qyFunc_selectType;

- (NSString *)qyParm_titleString;

- (NSInteger)maxSelectCount;

- (NSString *)qyFunc_selectString;
@end

NS_ASSUME_NONNULL_END
