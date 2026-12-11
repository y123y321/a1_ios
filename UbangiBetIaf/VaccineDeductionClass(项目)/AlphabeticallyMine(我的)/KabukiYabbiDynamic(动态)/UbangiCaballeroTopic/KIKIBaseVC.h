
#import <UIKit/UIKit.h>
#import <MJRefresh.h>

NS_ASSUME_NONNULL_BEGIN

@interface KIKIBaseVC : UIViewController<UITableViewDelegate,UITableViewDataSource>

- (instancetype)initTableView;

- (void)setupUI;

- (BOOL)isHiderNac;

@property (nonatomic, strong) UITableView *tableView;


@property(nonatomic, strong) QYCLA_YZERefreshGifHeader *qyParm_ffPF_headRefresh;
@property(nonatomic, strong) MJRefreshAutoNormalFooter *qyParm_ffPF_foodRefresh;
@property(nonatomic, strong) NSMutableArray *dataSource;
@property (nonatomic, assign) NSInteger page;

@end

@interface KIKIBaseVC (UISubclassingHooks)

- (void)initDataSource;
- (void)FFPf_didSelectCell:(NSIndexPath *)indexPath;

@end


NS_ASSUME_NONNULL_END
