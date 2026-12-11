
#import "QYCLA_HNZoneBasePageController.h"

@interface QYCLA_HNZoneBasePageController ()

@end

@implementation QYCLA_HNZoneBasePageController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self hn_createView];
}

- (void)hn_createView {
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kHeight - kNavigationBarHeight - (kScaleWidth(49) + kSafeAreaBottomHeight))];
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.rowHeight = kScaleWidth(72);
    tableView.backgroundColor = kBackgroundColor;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.qyParm_associatedScollView = tableView;
    [self.view addSubview:tableView];
    self.tableView = tableView;
    tableView.tableFooterView = [UIView new];
}

- (void)qyFunc_beginHeaderRefresh {
    
}


- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    !self.qyParm_listScrollViewScrollCallback ? : self.qyParm_listScrollViewScrollCallback(scrollView);
}

- (UIView *)listView{
    return self.view;
}

- (UIScrollView *)listScrollView {
    return self.tableView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))qyParm_callback {
    self.qyParm_listScrollViewScrollCallback = qyParm_callback;
}



@end
