
#import <UIKit/UIKit.h>
#import "qyta-Swift.h"
#define HEADERVIEW_HEIGHT kScaleWidth(200)

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SonRankController : UIViewController<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) NSString *category;
@property (nonatomic, weak) BaseTableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

- (void)qyFunc_getData;

@end

NS_ASSUME_NONNULL_END
