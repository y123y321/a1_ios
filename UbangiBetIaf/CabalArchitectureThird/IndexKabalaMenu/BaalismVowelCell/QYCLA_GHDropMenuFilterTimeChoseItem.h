
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
typedef NS_ENUM (NSUInteger,GHDropMenuFilterTimeChoseItemType) {
    GHDropMenuFilterTimeChoseItemTypeBeginTime = 0 ,
    GHDropMenuFilterTimeChoseItemTypeEndTime ,

};
@class QYCLA_GHDropMenuFilterTimeChoseItem,GHDropMenuModel;
@protocol GHDropMenuFilterTimeChoseItemDelegate <NSObject>
@optional

- (void)dropMenuFilterTimeChoseItem: (QYCLA_GHDropMenuFilterTimeChoseItem *)item type:(GHDropMenuFilterTimeChoseItemType)type qyParm_dropMenuModel: (GHDropMenuModel *)qyParm_dropMenuModel;

@end
@interface QYCLA_GHDropMenuFilterTimeChoseItem : UICollectionViewCell
@property (nonatomic , strong) GHDropMenuModel *qyParm_dropMenuModel;
@property (nonatomic , weak)id <GHDropMenuFilterTimeChoseItemDelegate>delegate;

@end

NS_ASSUME_NONNULL_END
