
#import <UIKit/UIKit.h>
#import "QYCLA_LeadModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZLeadChorusCell : UITableViewCell

@property (assign, nonatomic) NSInteger index;

@property (strong, nonatomic) QYCLA_LeadModel *qyParm_leadModel;

@property (copy, nonatomic) void(^addAction)(QYCLA_LeadModel *qyParm_leadModel);

@end

NS_ASSUME_NONNULL_END
