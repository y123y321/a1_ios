
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZAllheaderSectionView : UITableViewHeaderFooterView

@property (copy, nonatomic) void(^qyParm_callBack)(id sender);

- (void)setLeftString:(NSString *)leftString showLine:(BOOL)showLine moreAction:(void(^)(id action))moreAction;

@end

NS_ASSUME_NONNULL_END
