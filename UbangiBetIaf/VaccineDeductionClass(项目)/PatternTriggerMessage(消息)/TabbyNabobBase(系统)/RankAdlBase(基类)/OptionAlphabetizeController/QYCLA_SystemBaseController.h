
#import "QYCLA_DefaultPageController.h"
#import "QYCLA_SystemBaseModel.h"
#import "QYCLA_SystemBaseLayout.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SystemBaseController : QYCLA_DefaultPageController <UITableViewDelegate>
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, weak) UITableView *tableView;

- (NSString *)qyFunc_requestPath;
@property (nonatomic, copy) void (^qyParm_backHandler)(void);
@end

NS_ASSUME_NONNULL_END
