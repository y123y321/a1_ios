
#import <UIKit/UIKit.h>
#import "QYCLA_LeadModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZSeletedSingerVC : UIViewController

@property (strong, nonatomic) QYCLA_LeadModel *qyParm_leadModel;

@property (copy, nonatomic) void(^qyParm_callBackAction)();

@property (copy, nonatomic) void(^qyParm_delAction)(QYCLA_LeadModel *qyParm_leadModel);

@property (copy, nonatomic) void(^qyParm_upDateAction)(QYCLA_LeadModel *qyParm_leadModel);

@property (assign, nonatomic) BOOL qyParm_isChange;



@end

NS_ASSUME_NONNULL_END
