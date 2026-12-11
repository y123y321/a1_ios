
#import "QYCLA_XZLeaderSearchVC.h"
#import "QYCLA_SearchNavigationBar.h"
#import "QYCLA_SearchHistoryView.h"
#import "QYCLA_SearchTool.h"
#import "QYCLA_XZBaseLeadSingetListVC.h"
#import "QYCLA_XZSearchLeaderListVC.h"

@interface QYCLA_XZLeaderSearchVC ()<YZESearchNavigationBarDelegate,YZESearchHistoryViewDelagete>

@property (nonatomic, weak) QYCLA_SearchNavigationBar *searchBar;
@property (nonatomic, copy) NSString *qyParm_searchString;

@property (nonatomic, strong) QYCLA_XZSearchLeaderListVC *qyParm_leaderVC;
@property (nonatomic, weak) QYCLA_SearchHistoryView *qyParm_historyView;

@end

@implementation QYCLA_XZLeaderSearchVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navigationBar.hidden = true;
    [self eiliao_setUpNavigationBar];
    
    [self wt_setUpView];
}

- (void)eiliao_setUpNavigationBar {
    
    QYCLA_SearchNavigationBar *searchBar = [[QYCLA_SearchNavigationBar alloc] init];
    searchBar.delegate = self;
    [self.view addSubview:searchBar];
    self.searchBar = searchBar;
    [self.searchBar qyFunc_updatePlaceHolder:@"搜索歌手、单曲"];
    
}

- (void)wt_setUpView {
    
    self.view.backgroundColor = [UIColor whiteColor];
    
    QYCLA_SearchHistoryView *qyParm_historyView = [[QYCLA_SearchHistoryView alloc] init];
    qyParm_historyView.frame = CGRectMake(0, kNavigationBarHeight, kWidth, kHeight - kNavigationBarHeight);
    qyParm_historyView.delegate = self;
    qyParm_historyView.qyParm_tip = kHMD("leader");

    [self.view addSubview:qyParm_historyView];
    self.qyParm_historyView = qyParm_historyView;
    
    QYCLA_XZSearchLeaderListVC *vc = [[QYCLA_XZSearchLeaderListVC alloc] init];
    [self addChildViewController:vc];
    vc.view.frame = qyParm_historyView.frame;
    vc.view.hidden = true;
    [self.view addSubview:vc.view];
    self.qyParm_leaderVC = vc;
}

- (void)qyFunc_searchBar:(QYCLA_SearchNavigationBar *)searchBar didClickToSearch:(NSString *)qyParm_searchString {
    
    if (!qyParm_searchString.isNotBlank) {
        return;
    }
    self.qyParm_searchString = qyParm_searchString;
    [QYCLA_SearchTool qyFunc_LeaderstoreHistory:qyParm_searchString];
    self.qyParm_historyView.hidden = YES;
    self.qyParm_leaderVC.view.hidden = false;
    [self.qyParm_leaderVC qyFunc_searchWithSearchString:qyParm_searchString];
    [self.qyParm_historyView qyFunc_updateHistory];
}

- (void)qyFunc_searchBar:(QYCLA_SearchNavigationBar *)searchBar textDidChanged:(NSString *)qyParm_searchString {
    self.qyParm_searchString = qyParm_searchString;
    
    if (!qyParm_searchString.isNotBlank) {
        self.qyParm_historyView.hidden = NO;
        self.qyParm_leaderVC.view.hidden = true;
    }
}




- (void)qyParm_historyView:(QYCLA_SearchHistoryView *)qyParm_historyView didClickToSearch:(NSString *)qyParm_searchString {
    
    self.searchBar.qyParm_searchTF.text = qyParm_searchString;
    [self qyFunc_searchBar:self.searchBar didClickToSearch:qyParm_searchString];
    
}

- (void)qyFunc_HotLabelData:(NSDictionary *)qyParm_dict {
    
    NSString *string = kstrForMat(qyParm_dict[kHMD("music_recommend_category")], @"");




    
    LeadSingerType singerType;
    NSString *title = @"";




    if ([string isEqualToString:kHMD("music")]) {

        singerType = LeadSingerTypeMusic;
        title = [qyParm_dict objectForKey:kHMD("music_name")];

    } else if ([string isEqualToString:kHMD("singer")]) {

        singerType = LeadSingerTypeSinger;
        title = [qyParm_dict objectForKey:kHMD("music_original_singer")];

    } else {
        singerType = LeadSingerTypeWait;
    }
    
    QYCLA_XZBaseLeadSingetListVC *vc = [[QYCLA_XZBaseLeadSingetListVC alloc] init];
    vc.type = singerType;
    vc.qyParm_musicId = [[qyParm_dict objectForKey:kHMD("music_id")] intValue];
    vc.titleName = title;

    [self.navigationController pushViewController:vc animated:true];
}



- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat navigationViewY = kStatusBarHeight;
    
    if (kStatusBarHeight > 20 && !kIsiPhoneX) {
        navigationViewY = 20;
    }
    
    CGFloat navigationViewX = 0;
    CGFloat navigationViewW = self.view.width;
    CGFloat navigationViewH = kNoStatusNavigationBarHeight;
    self.searchBar.frame = CGRectMake(navigationViewX, navigationViewY, navigationViewW, navigationViewH);
}





@end
