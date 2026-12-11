
#import "QYCLA_DefaultPageController.h"
#import "QYCLA_UserRoomCell.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_UserRoomController : QYCLA_DefaultPageController<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableDictionary *parameters;
@property (nonatomic, assign) BOOL qyParm_donotNeedFirstRequest;
@property (nonatomic, assign) BOOL qyParm_cannotRefresh;

- (NSString *)qyFunc_userRoomType;
@property (nonatomic, copy) NSString *url;

- (void)qyFunc_getData;

- (void)qyFunc_endRefresh;

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status;
@end

NS_ASSUME_NONNULL_END
