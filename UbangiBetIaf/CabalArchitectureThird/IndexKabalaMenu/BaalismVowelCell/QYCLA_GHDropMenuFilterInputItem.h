
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_GHDropMenuFilterInputItem,GHDropMenuModel;
@protocol GHDropMenuFilterInputItemDelegate <NSObject>
- (void)dropMenuFilterInputItem: (QYCLA_GHDropMenuFilterInputItem *)item qyParm_dropMenuModel: (GHDropMenuModel *)qyParm_dropMenuModel;
- (void)dropMenuFilterEndInputItem: (QYCLA_GHDropMenuFilterInputItem *)item qyParm_dropMenuModel: (GHDropMenuModel *)qyParm_dropMenuModel;

@end

@interface QYCLA_GHDropMenuFilterInputItem : UICollectionViewCell
@property (nonatomic , strong) GHDropMenuModel *qyParm_dropMenuModel;
@property (nonatomic , weak) id <GHDropMenuFilterInputItemDelegate> delegate;
@end

NS_ASSUME_NONNULL_END
