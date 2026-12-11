
#import "QYCLA_CharmSonRankHeaderView.h"
#import "QYCLA_CharmSonRankTopThreeView.h"


@interface QYCLA_CharmSonRankHeaderView ()

@property (nonatomic, weak) QYCLA_CharmSonRankTopThreeView *qyParm_topOneView;
@property (nonatomic, weak) QYCLA_CharmSonRankTopThreeView *qyParm_topTwoView;
@property (nonatomic, weak) QYCLA_CharmSonRankTopThreeView *qyParm_topThreeView;
@property (nonatomic, strong) NSArray *viewArray;
@end

@implementation QYCLA_CharmSonRankHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    QYCLA_CharmSonRankTopThreeView *qyParm_topOneView = [[QYCLA_CharmSonRankTopThreeView alloc] init];
    [self addSubview:qyParm_topOneView];
    self.qyParm_topOneView = qyParm_topOneView;
    
    QYCLA_CharmSonRankTopThreeView *qyParm_topTwoView = [[QYCLA_CharmSonRankTopThreeView alloc] init];
    [self addSubview:qyParm_topTwoView];
    self.qyParm_topTwoView = qyParm_topTwoView;
    
    QYCLA_CharmSonRankTopThreeView *qyParm_topThreeView = [[QYCLA_CharmSonRankTopThreeView alloc] init];
    [self addSubview:qyParm_topThreeView];
    self.qyParm_topThreeView = qyParm_topThreeView;
    
    self.viewArray = @[qyParm_topOneView, qyParm_topTwoView, qyParm_topThreeView];
    

    
    
}

- (void)qyFunc_setViewDataWithArray:(NSArray<QYCLA_SonRankModel *> *)array {
    for (NSInteger i = 0; i < array.count; i++) {
        QYCLA_SonRankModel *charmRankModel = array[i];
        QYCLA_CharmSonRankTopThreeLayout *layout = [[QYCLA_CharmSonRankTopThreeLayout alloc] init];
        [layout qyFunc_layoutWithModel:charmRankModel];
        QYCLA_CharmSonRankTopThreeView *qyParm_topView = self.viewArray[i];
        [qyParm_topView qyFunc_setViewDataWithLayout:layout];
    }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat topOneViewW = TOP_ONE_WIDTH;
    CGFloat topOneViewX = (self.width - topOneViewW) * 0.5;
    CGFloat topOneViewY = 0;
    CGFloat topOneViewH = TOP_ONE_HEIGHT;
    self.qyParm_topOneView.frame = CGRectMake(topOneViewX, topOneViewY, topOneViewW, topOneViewH);
    
    CGFloat topTwoViewX = kScaleWidth(14);
    CGFloat topTwoViewY = kScaleWidth(22);
    CGFloat topTwoViewW = TOP_TWO_WIDTH;
    CGFloat topTwoViewH = TOP_TWO_HEIGHT;
    self.qyParm_topTwoView.frame = CGRectMake(topTwoViewX, topTwoViewY, topTwoViewW, topTwoViewH);
    
    CGFloat topThreeViewW = TOP_THREE_WIDTH;
    CGFloat topThreeViewX = self.width - topThreeViewW - kScaleWidth(14);
    CGFloat topThreeViewY = kScaleWidth(22);
    CGFloat topThreeViewH = TOP_THREE_HEIGHT;
    self.qyParm_topThreeView.frame = CGRectMake(topThreeViewX, topThreeViewY, topThreeViewW, topThreeViewH);
    
    

}

@end
