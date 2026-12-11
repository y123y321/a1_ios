
#import "QYCLA_DefaultPageController.h"

#import "HNZoneModel.h"
#import "JXCategoryView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^SendGiftBlock)(HNZoneModel *model);

@interface QYCLA_HNZoneCategoryController : QYCLA_DefaultPageController<UITableViewDelegate, UITableViewDataSource,JXCategoryListContentViewDelegate>
@property (nonatomic, copy) SendGiftBlock qyParm_giftBlock;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, assign) BOOL qyParm_cannotClickPerson;

//@""
@property (nonatomic, copy) NSString *position;

@property (nonatomic, copy) NSString *qyParm_tag_id;
@property (nonatomic, copy) NSString *qyParm_search_key;

@property (nonatomic, copy) void(^qyParm_topAction)(void);

- (void)qyFunc_updateNewestData;

- (void)qyFunc_viewWillDissappear;

- (void)qyFunc_viewWillAppear;

- (void)qyFunc_getData;

- (void)qyFunc_endRefresh;


- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler;



@end

NS_ASSUME_NONNULL_END
