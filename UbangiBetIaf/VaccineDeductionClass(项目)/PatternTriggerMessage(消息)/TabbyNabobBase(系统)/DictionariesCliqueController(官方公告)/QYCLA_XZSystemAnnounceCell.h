
#import <UIKit/UIKit.h>

@class QYCLA_SystemBaseLayout;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZSystemAnnounceCell : UITableViewCell

- (void)qyFunc_setCellDataWithLayout:(QYCLA_SystemBaseLayout *)layout;


@property (copy, nonatomic)void(^qyParm_upDateHeghit)(QYCLA_SystemBaseLayout *layout);

@end

NS_ASSUME_NONNULL_END
