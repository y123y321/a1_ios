
#import "QYCLA_LiveRankMainView.h"
#import <JXCategoryView.h>
#import "WHC_AutoLayout.h"
#import "QYCLA_LiveRankSonVC.h"

@interface QYCLA_LiveRankMainView ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>

@property (nonatomic, strong) JXCategoryTitleView *qyParm_myCateView;
@property (nonatomic, strong) JXCategoryListContainerView *qyParm_mylistContView;

@property(nonatomic, strong) NSArray *qyParm_mytitles;
@end

@implementation QYCLA_LiveRankMainView

- (instancetype)init{
    if (self = [super init]) {
        self.qyParm_mytitles = @[@"本场榜", @"本周榜"];
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.textColor = kTitleColor222;
        titleLabel.font = kGlobelRegularFont(16);
        titleLabel.textAlignment = NSTextAlignmentCenter;
        [self addSubview:titleLabel];
        titleLabel.whc_Height(kScaleWidth(50)).whc_CenterX(0).whc_TopSpace(0);
        titleLabel.text = @"贡献榜";
        
        
        [self addSubview:self.qyParm_mylistContView];
        self.qyParm_myCateView.listContainer = self.qyParm_mylistContView;
        self.qyParm_myCateView.delegate = self;
        [self addSubview:self.qyParm_myCateView];
        self.qyParm_myCateView.whc_CenterX(0).whc_Size(kScaleWidth(362), 38).whc_TopSpace(kScaleWidth(50));
        self.qyParm_mylistContView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpace(kScaleWidth(50) + 40);
        
        kCornerViewBorderRadius(self.qyParm_myCateView, 19, 1, kThemeColor);
    }
    return self;
}



- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    
    
    QYCLA_LiveRankSonVC *rank = [[QYCLA_LiveRankSonVC alloc] init];

    rank.room_id = self.room_id;
    switch (index) {
        case 0:
            rank.category = kHMD("day");

            break;
        case 1:
            rank.category = kHMD("week");

            break;
        case 2:
            rank.category = kHMD("all");



            break;
        default:
            break;
    }
    return rank;
}
- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.qyParm_mytitles.count;
}

- (JXCategoryTitleView *)qyParm_myCateView{
    if (!_qyParm_myCateView) {
        JXCategoryTitleView *qyParm_categoryView = [[JXCategoryTitleView alloc] init];
        qyParm_categoryView.titleFont = kGlobelRegularFont(14);
        qyParm_categoryView.titleSelectedFont = kGlobelRegularFont(14);
        qyParm_categoryView.titles = self.qyParm_mytitles;
        qyParm_categoryView.cellSpacing = 0;
        qyParm_categoryView.cellWidth = ceil(kScaleWidth(362)/2.0);
        qyParm_categoryView.titleColor = kThemeColor ;
        qyParm_categoryView.titleSelectedColor = [UIColor whiteColor];

        qyParm_categoryView.titleColorGradientEnabled = YES;
        qyParm_categoryView.titleLabelZoomEnabled = YES;

        JXCategoryIndicatorBackgroundView *backgroundView = [[JXCategoryIndicatorBackgroundView alloc] init];
        backgroundView.indicatorColor = kThemeColor;
        qyParm_categoryView.indicators = @[backgroundView];
        _qyParm_myCateView = qyParm_categoryView;
    }
    return _qyParm_myCateView;
}

- (JXCategoryListContainerView *)qyParm_mylistContView {
    if (_qyParm_mylistContView == nil) {
        _qyParm_mylistContView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_mylistContView;
}
@end
