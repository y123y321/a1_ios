
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_GHDropMenuFilterTagItem,GHDropMenuModel;

@protocol GHDropMenuFilterTagItemDelegate <NSObject>
- (void)dropMenuFilterTagItem: (QYCLA_GHDropMenuFilterTagItem *)item qyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel;

@end

@interface QYCLA_GHDropMenuFilterTagItem : UICollectionViewCell
@property (nonatomic , strong) GHDropMenuModel *qyParm_dropMenuModel;
@property (nonatomic , weak) id <GHDropMenuFilterTagItemDelegate> delegate;
@end

NS_ASSUME_NONNULL_END
