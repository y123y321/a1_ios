
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class GHDropMenuModel,QYCLA_GHDropMenuFilterSectionHeader;

@protocol GHDropMenuFilterSectionHeaderDelegate <NSObject>
- (void)dropMenuFilterSectionHeader: (QYCLA_GHDropMenuFilterSectionHeader *)header qyParm_dropMenuModel: (GHDropMenuModel *)qyParm_dropMenuModel;

@end

@interface QYCLA_GHDropMenuFilterSectionHeader : UICollectionReusableView
@property (nonatomic , strong) GHDropMenuModel *qyParm_dropMenuModel;

@property (nonatomic , weak) id <GHDropMenuFilterSectionHeaderDelegate> delegate;

@end

NS_ASSUME_NONNULL_END
