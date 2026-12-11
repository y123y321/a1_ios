



#import "QYCLA_SegmentTitleModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SonRankSegmentTitleModel : QYCLA_SegmentTitleModel
@property (nonatomic, copy) NSString *category;
@property (nonatomic, copy) NSString *categoryName;
@property (nonatomic, copy) NSArray<QYCLA_SonRankSegmentTitleModel *> *subcategories;
@property (nonatomic, readonly) NSArray<QYCLA_SonRankSegmentTitleModel *> *allCategories;
@end

NS_ASSUME_NONNULL_END
