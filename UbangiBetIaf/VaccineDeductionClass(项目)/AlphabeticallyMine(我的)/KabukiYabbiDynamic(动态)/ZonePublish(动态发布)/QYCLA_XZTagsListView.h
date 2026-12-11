
#import "HWPanModal.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZTagsListView : QYCLA_HWPanModalContentView

@property(nonatomic,strong)NSMutableArray *selectedArr;

@property (copy, nonatomic) void(^addAction)(NSString *strings);

@end

NS_ASSUME_NONNULL_END
