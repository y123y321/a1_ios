
#import <UIKit/UIKit.h>
#import "QYCLA_LeadModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZLeaderSearchCell : UITableViewCell

@property (strong, nonatomic) QYCLA_LeadModel *qyParm_leadModel;

- (void)qyFunc_serarchStr:(NSString *)searchStr;

@end

NS_ASSUME_NONNULL_END
