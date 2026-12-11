
#define ROW_HEIGHT  kScaleWidth(85)
#define INSET_HEIGHT kScaleWidth(8)

#import "QYCLA_SonRankController.h"

@interface QYCLA_SonRankController ()

@property (nonatomic, weak) UIView *containerView;

@end

@implementation QYCLA_SonRankController

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];    
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];
    
    [self eiliao_setUpTableView];
    
}

- (void)eiliao_setUpTableView{
    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = UIColor.whiteColor;
    containerView.clipsToBounds = true;
    CGFloat height = kHeight - kScaleWidth(420) + kScaleWidth(70);
    containerView.size = CGSizeMake(kWidth, height);
    [containerView qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:kScaleWidth(24)];
    [self.view addSubview:containerView];
    
    self.containerView = containerView;
    [containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.left.right.offset(0);
        make.height.offset(height);
    }];
    
    
    BaseTableView *tableView = [[BaseTableView alloc] init];
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.rowHeight = ROW_HEIGHT;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.backgroundColor = [UIColor clearColor];
    [containerView addSubview:tableView];
    self.tableView = tableView;
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(12));
        make.left.right.bottom.offset(0);
    }];
    
    [tableView addHeaderRefreshingBlock:^{
        [self qyFunc_getData];
    }];
}


- (void)qyFunc_getData {
    
        
}



- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end
