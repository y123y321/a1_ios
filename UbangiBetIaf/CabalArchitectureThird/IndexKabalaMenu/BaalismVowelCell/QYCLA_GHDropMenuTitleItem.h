
#import <UIKit/UIKit.h>

@class GHDropMenuModel,QYCLA_GHDropMenuTitleItem;

@protocol GHDropMenuTitleItemDelegate <NSObject>



- (void)dropMenuTitleItem: (QYCLA_GHDropMenuTitleItem *)item
            qyParm_dropMenuModel: (GHDropMenuModel *)qyParm_dropMenuModel;

@end

NS_ASSUME_NONNULL_BEGIN




@interface QYCLA_GHDropMenuTitleItem : UICollectionViewCell



@property (nonatomic , strong) GHDropMenuModel *qyParm_dropMenuModel;



@property (nonatomic , weak) id <GHDropMenuTitleItemDelegate> delegate;

@end

NS_ASSUME_NONNULL_END
