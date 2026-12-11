
#import "HNZoneModel.h"
#import "JXPagerView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^SendGiftBlock)(HNZoneModel *model);

@class QYCLA_HomePageBaseModel;
@interface QYCLA_HomePageZoneVC : UIViewController<UITableViewDelegate, UITableViewDataSource,JXPagerViewListViewDelegate>
@property (nonatomic, copy) SendGiftBlock qyParm_giftBlock;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, weak) BaseTableView *tableView;
@property (nonatomic, assign) BOOL qyParm_cannotClickPerson;
@property (nonatomic, copy) NSString *position;
@property (nonatomic, copy) NSString *qyParm_user_voice_flg;
@property (nonatomic, strong) NSMutableArray *qyParm_zoneModels;

@property (nonatomic, strong) QYCLA_HomePageBaseModel *qyParm_baseModel;


- (void)qyFunc_viewWillDissappear;

- (void)qyFunc_viewWillAppear;

- (void)qyFunc_getData;

- (void)qyFunc_endRefresh;


- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler;






@end

NS_ASSUME_NONNULL_END
