
#import <UIKit/UIKit.h>
#import "QYCLA_SonRankSegmentTitleModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_RankCategoryController : UIViewController
@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, strong) NSArray <QYCLA_SonRankSegmentTitleModel *> *qyParm_segmentArrays;

@end

NS_ASSUME_NONNULL_END
