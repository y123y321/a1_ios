
#import "QYCLA_DefaultPageController.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_UserRelationBaseController : QYCLA_DefaultPageController<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, assign) BOOL qyParm_doNotNeedRequestFirstTime;
@property (nonatomic, assign) BOOL qyParm_doNotneedShowDefaultPage;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) NSArray *qyParm_listArray;
@property (nonatomic, strong) NSMutableDictionary *parameters;

@property (nonatomic, copy) NSString *url;

- (void)qyFunc_getData;
- (void)qyFunc_setData;
- (void)qyFunc_setUpView;

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status;
@end

NS_ASSUME_NONNULL_END
