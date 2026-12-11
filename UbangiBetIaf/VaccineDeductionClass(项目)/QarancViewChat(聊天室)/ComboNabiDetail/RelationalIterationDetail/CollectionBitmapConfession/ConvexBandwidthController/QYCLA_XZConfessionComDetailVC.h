
#import "QYCLA_DefaultPageController.h"
@class QYCLA_XZConDetailCommentLayout;



NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZConfessionComDetailVC : QYCLA_DefaultPageController

@property (copy, nonatomic) NSString *qyParm_love_wall_id;

@property (nonatomic, strong) QYCLA_XZConDetailCommentLayout *qyParm_zLayout; 

@property (nonatomic, copy) void (^qyParm_returnHandler)(QYCLA_XZConDetailCommentLayout *qyParm_zLayout);


@end

NS_ASSUME_NONNULL_END
