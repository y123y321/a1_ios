

#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_LiveRankSonVC : UIViewController<JXCategoryListContentViewDelegate>
@property(nonatomic, copy) NSString *room_id;

@property(nonatomic, copy) NSString *category;

@end

NS_ASSUME_NONNULL_END
