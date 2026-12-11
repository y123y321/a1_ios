
#import "QYCLA_LevelStatementBaseController.h"

@interface QYCLA_LevelStatementBaseController ()

@end

@implementation QYCLA_LevelStatementBaseController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"等级说明";
    self.view.backgroundColor = kColor(0xffffff);
    
    [self qyFunc_setUpView];
}


- (void)qyFunc_setUpView {
    
    self.automaticallyAdjustsScrollViewInsets = NO;
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.bounces = NO;
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;
   
    
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    self.scrollView.frame = self.view.bounds;
    
    CGFloat titleViewX = 0;
    CGFloat titleViewY = 0;
    CGFloat titleViewW = self.scrollView.width - titleViewX * 2;
    CGFloat titleViewH = TITLE_VIEW_TITLE_HEIGHT + [self.titleView.detailLabel.text qyFunc_sizeWithFont:self.titleView.detailLabel.font maxW:(titleViewW - kScaleWidth(20) * 2)].height;
    self.titleView.frame = CGRectMake(titleViewX, titleViewY, titleViewW, titleViewH);
    
    
    NSInteger line = (self.qyParm_experienceView.dataSourceArray.count + MAX_COLUMN_COUNT - 1) / MAX_COLUMN_COUNT;
    
    CGFloat experienceViewX = 0;
    CGFloat experienceViewY = self.titleView.bottom + kScaleWidth(25);
    CGFloat experienceViewW = self.scrollView.width - titleViewX * 2;
    CGFloat experienceViewH = EXPERIENCE_VIEW_TITLE_HEIGHT + line * (ITEM_HEIGHT + LINE_SPACE) - LINE_SPACE;
    self.qyParm_experienceView.frame = CGRectMake(experienceViewX, experienceViewY, experienceViewW, experienceViewH);
    self.scrollView.contentSize = CGSizeMake(0, MAX(self.view.height, self.qyParm_experienceView.bottom + kScaleWidth(25)));
}

@end
