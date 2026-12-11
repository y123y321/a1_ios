
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_GHDropMenuFilterSingleInputItem,GHDropMenuModel;

@protocol GHDropMenuFilterSingleInputItemDelegate <NSObject>
- (void)dropMenuFilterSingleInputItem: (QYCLA_GHDropMenuFilterSingleInputItem *)item
                        qyParm_dropMenuModel: (GHDropMenuModel *)qyParm_dropMenuModel;
@end

@interface QYCLA_GHDropMenuFilterSingleInputItem : UICollectionViewCell
@property (nonatomic , strong) GHDropMenuModel *qyParm_dropMenuModel;
@property (nonatomic , weak) id <GHDropMenuFilterSingleInputItemDelegate> delegate;
@end

NS_ASSUME_NONNULL_END
