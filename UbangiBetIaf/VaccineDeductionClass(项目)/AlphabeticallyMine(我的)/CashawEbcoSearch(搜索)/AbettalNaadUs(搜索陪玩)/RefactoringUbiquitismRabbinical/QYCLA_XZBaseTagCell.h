
#import <UIKit/UIKit.h>

@class XZTagModel;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZBaseTagCell : UITableViewCell

@property (strong, nonatomic) XZTagModel *qyParm_tagModel;

- (void)qyFunc_serarchStr:(NSString *)searchStr;
@end

NS_ASSUME_NONNULL_END
