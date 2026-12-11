
#import "QYCLA_NewDataView.h"
#import "SDCycleScrollView.h"
#import "QYCLA_AllSkillVC.h"
#import "QYCLA_WebBaseController.h"
#import "QYCLA_XZSkillFooderView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_SkillOnePeMgrVC.h"

@interface QYCLA_NewDataView ()<SDCycleScrollViewDelegate>

@property (strong, nonatomic) SDCycleScrollView *qyParm_adView;

@property (strong, nonatomic) QYCLA_XZSkillFooderView *qyParm_fooderView;

@property (strong, nonatomic) QYCLA_AllSkillVC *allVC;

@property (strong, nonatomic) NSMutableArray *arr;

@property (strong, nonatomic) UIView *contentView;

@end

@implementation QYCLA_NewDataView

- (instancetype)init {
    if (self == [super init]) {
        
        self.arr = @[].mutableCopy;
        [self initUI];
        
    }
    return self;
}

- (void)initUI {
    

    UIView *contentView = [[UIView alloc] init];
    contentView.backgroundColor = kTitleColor999;
    [self addSubview:contentView];
    [contentView whc_AutoSize:0 top:0 right:0 bottom:0];
    _contentView = contentView;

    _allVC = [[QYCLA_AllSkillVC alloc] init];
    _allVC.haveUrl = qyParm_MCOTechnicianMyList;
    _allVC.qyParm_isFullScreen = true;

    [_allVC setBackData:^(NSDictionary * _Nonnull data) {
        
//        if ([data objectForKey:kHMD("market_status")] && [[data objectForKey:kHMD("market_status")] isEqualToString:@"Y"]) {
//            contentView.whc_TopSpace(kScaleWidth(82));
//            headView.hidden = false;
//        }
    }];
    
    [contentView addSubview:_allVC.view];
    
    [_allVC.view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(contentView);
    }];
    
    
    [_allVC.view addSubview:self.qyParm_fooderView];
    
    [self.qyParm_fooderView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(contentView);
        make.top.equalTo(_allVC.collectionView.mas_bottom);
        make.height.offset(kScaleWidth(90));
    }];


    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [contentView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    });
    
}



- (QYCLA_XZSkillFooderView *)qyParm_fooderView {
    if (!_qyParm_fooderView) {
        _qyParm_fooderView = [[QYCLA_XZSkillFooderView alloc] init];
        kWeakObj(self);
        _qyParm_fooderView.qyParm_CilkCallBack = ^{
            kStrongObj(self);
            QYCLA_AllSkillVC *vc = [[QYCLA_AllSkillVC alloc] init];
            vc.qyParm_isCer = @"certification";
            vc.qyParm_isFullScreen = true;
            vc.titleName = @"技能管理";
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:YES];
        };
    }
    return _qyParm_fooderView;
}


@end
