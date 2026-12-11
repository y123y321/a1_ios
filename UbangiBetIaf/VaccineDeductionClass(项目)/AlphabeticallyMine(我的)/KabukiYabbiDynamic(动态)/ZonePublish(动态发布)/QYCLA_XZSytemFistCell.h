
#import <UIKit/UIKit.h>

@class QYCLA_SystemBaseLayout,XZSystemModel;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZSytemFistCell : UITableViewCell

@property (copy, nonatomic) void(^ttvoice_sweet_newtt_callBack)(XZSystemModel *model);

- (void)ttvoiceFc_setCellDataWithLayout:(QYCLA_SystemBaseLayout *)layout;

@end

NS_ASSUME_NONNULL_END
