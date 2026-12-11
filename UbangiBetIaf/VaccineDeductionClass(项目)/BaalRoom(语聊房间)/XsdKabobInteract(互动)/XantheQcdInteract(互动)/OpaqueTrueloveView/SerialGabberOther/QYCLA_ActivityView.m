
#import "QYCLA_ActivityView.h"
#import "SDCycleScrollView.h"
#import "QYCLA_WebBaseController.h"
#import "QYCLA_JPSuspensionEntrance.h"


@implementation YZEActivityModel


@end

@interface QYCLA_ActivityView ()<SDCycleScrollViewDelegate>
@property (nonatomic, weak) SDCycleScrollView *qyParm_cycleView;
@property (nonatomic, strong) NSMutableArray *datasourceArray;
@end

@implementation QYCLA_ActivityView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = [UIColor clearColor];
                
        SDCycleScrollView *qyParm_cycleView = [SDCycleScrollView cycleScrollViewWithFrame:CGRectZero delegate:self placeholderImage:[UIImage imageWithColor:[UIColor clearColor]]];
        qyParm_cycleView.pageControlStyle = SDCycleScrollViewPageContolStyleAnimated;
        qyParm_cycleView.backgroundColor = [UIColor clearColor];
        qyParm_cycleView.bannerImageViewContentMode = UIViewContentModeScaleAspectFill;
    
        qyParm_cycleView.currentPageDotImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_current_dot")];

        qyParm_cycleView.pageDotImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_other_dot")];


        [self addSubview:qyParm_cycleView];
        self.qyParm_cycleView = qyParm_cycleView;
        
        
    }
    return self;
}


- (void)qyFunc_setActivityDataWithArray:(NSArray *)array {
    
    [self.datasourceArray removeAllObjects];
    
    NSMutableArray *temple = [NSMutableArray array];
    
    for (NSDictionary *dic in array) {
        
        YZEActivityModel *model = [YZEActivityModel qyFunc_modelWithJson:dic];
        [self.datasourceArray addObject:model];
        
        [temple addObject:model.activity_icon];
    }
    
    self.qyParm_cycleView.imageURLStringsGroup = temple;
    
}

- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index{
    
    YZEActivityModel *model = self.datasourceArray[index];
    
    
    if ([model.activity_target_category_id isEqualToString:@"1"]) {




        QYCLA_WebBaseController *qyParm_web = [[QYCLA_WebBaseController alloc] init];
        qyParm_web.url = model.activity_target_info;
        qyParm_web.qyParm_share_flg = model.share_flg;
        qyParm_web.category = YZEWebActivity;
        qyParm_web.qyParm_infoId = model.activity_id;
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        [vc.navigationController pushViewController:qyParm_web animated:true];

    }
    
    
}

- (NSMutableArray *)datasourceArray {
    
    if (!_datasourceArray) {
        _datasourceArray = [NSMutableArray array];
    }
    return _datasourceArray;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_cycleView.frame = self.bounds;
    self.qyParm_cycleView.width = floor(self.qyParm_cycleView.width);
}

@end
