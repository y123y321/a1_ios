
#import "QYCLA_WQWRotaryBaseView.h"
#import <JXCategoryView.h>
#import "QYCLA_WQWRotaryWVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWRotaryExcView.h"
#import "QYCLA_WQWRotaryModel.h"
#import "QYCLA_EggSettingView.h"
#import "QYCLA_WQWRotaryRuleView.h"


@interface QYCLA_WQWRotaryBaseView()<UIGestureRecognizerDelegate,JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>
@property (nonatomic, weak) UIView *containerView;


@property (nonatomic, strong) JXCategoryTitleImageView *qyParm_myCateView;
@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property(nonatomic, strong) NSArray *vcArray;

@end


@implementation QYCLA_WQWRotaryBaseView

- (void)setRoom_id:(NSString *)room_id{
    _room_id = room_id;
    for (QYCLA_WQWRotaryWVC *vc in self.vcArray) {
        vc.room_id = room_id;
    }
}

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        QYCLA_WQWRotaryWVC *vc = [QYCLA_WQWRotaryWVC new];
        vc.isS = true;
        QYCLA_WQWRotaryWVC *vc2 = [QYCLA_WQWRotaryWVC new];
        self.vcArray = @[vc,vc2];


        [self qyFunc_addGesture];
        [self qyFunc_setUpView];
        [self qyFunc_showView];
        [self qyFunc_getData];

    }
    return self;
}


- (void)qyFunc_getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_rotaryGetRewardDetail:@{} qySucHandler:^(id _Nonnull responseObject) {
        NSArray *arr = [NSArray yy_modelArrayWithClass:[RotaryRewardModel class] json:[responseObject[@"list"] yy_modelToJSONString]] ;

        for (QYCLA_WQWRotaryWVC *vc in weakSelf.vcArray) {
            vc.rewardArray = arr;
        }
    }];
}
- (void)qyFunc_addGesture {
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    if ([touch.view isDescendantOfView:self.containerView]) {
        return NO;
    }
    return YES;
}
- (void)qyFunc_setUpView {
    
    CGFloat containerViewW = kWidth;
    CGFloat containerViewH = kScaleWidth(570);
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = self.height;
    UIView *containerView = [[UIView alloc] init];
    [self addSubview:containerView];
    self.containerView = containerView;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIImageView *bgimg = [UIImageView qyFunc_markImageByName:kHMD("rot_bg")];

    [containerView addSubview:bgimg];
    bgimg.whc_TopSpace(kScaleWidth(21)).whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0);
    
    UIImageView *bgimg1 = [UIImageView qyFunc_markImageByName:kHMD("rot_top1")];

    [containerView addSubview:bgimg1];
    bgimg1.whc_TopSpace(0).whc_CenterX(0).whc_Size(kScaleWidth(166), kScaleWidth(41));
    
    UIButton *rileBnt = [UIButton new];
    [containerView addSubview:rileBnt];
    [rileBnt setImage:kIMAGEMake(kHMD("rot_rule1")) forState:UIControlStateNormal];

    [containerView addSubview:rileBnt];
    rileBnt.whc_CenterYToView(0, bgimg1).whc_LeftSpaceToView(3, bgimg1).whc_SizeWH(kScaleWidth(25));
    MJWeakSelf
    [rileBnt addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        QYCLA_WQWRotaryWVC *vc = weakSelf.vcArray[0];
        if (vc.infoModel == nil) {
            return;
        }
        QYCLA_WQWRotaryRuleView *instructionView = [[QYCLA_WQWRotaryRuleView alloc] initWithUrl:vc.infoModel.turntableRule];
        instructionView.frame = CGRectMake(0, 0, kWidth, kHeight);
        [QYCLA_YZEGlobalTool showCustomView:instructionView];

    }];
    UIButton *rileB232nt = [UIButton new];
    [containerView addSubview:rileB232nt];
    [rileB232nt setImage:kIMAGEMake(kHMD("rot_set1")) forState:UIControlStateNormal];

    [containerView addSubview:rileB232nt];
    rileB232nt.whc_TopSpace(kScaleWidth(36)).whc_RightSpace(kMargin16). whc_SizeWH(kScaleWidth(20));
    
    [rileB232nt addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        QYCLA_EggSettingView *instructionView = [[QYCLA_EggSettingView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
        instructionView.settingType = 2;
        QYCLA_WQWRotaryWVC *vc = weakSelf.vcArray[0];
        if (vc.infoModel == nil) {
            return;
        }
        [instructionView qyFunc_setNoticeStatus:vc.infoModel.notify];
        instructionView.qyParm_noticeSuccessHandler = ^(NSString * _Nonnull notice_gift_flg) {
            vc.infoModel.notify = notice_gift_flg;
        };
        [QYCLA_YZEGlobalTool showCustomView:instructionView];
    }];
    
    
    [containerView addSubview:self.qyParm_listContainerView];
    [containerView addSubview:self.qyParm_myCateView];
    self.qyParm_myCateView.listContainer = self.qyParm_listContainerView;
    self.qyParm_myCateView.whc_CenterX(0).whc_TopSpace(kScaleWidth(66)).whc_Size(kScaleWidth(284), kScaleWidth(33));
    [self.qyParm_listContainerView whc_AutoSize:0 top:kScaleWidth(58) right:0 bottom:0];
    self.qyParm_listContainerView.scrollView.scrollEnabled = false;

}



- (void)qyFunc_hideView {
    MJWeakSelf
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.containerView.top = weakSelf.height;
    } completion:^(BOOL finished) {
        [weakSelf removeFromSuperview];
    }];
}

- (void)qyFunc_showView {
    MJWeakSelf
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.containerView.bottom = weakSelf.height;
        weakSelf.backgroundColor = kRGBColor(0x000000, 0.2);
    }];
}



- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}

- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    return self.vcArray[index];
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return 2;
}

- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{

}
- (BOOL)categoryView:(JXCategoryBaseView *)categoryView canClickItemAtIndex:(NSInteger)index{
    if (index == 2) {
        
        QYCLA_WQWRotaryExcView *view = [[QYCLA_WQWRotaryExcView alloc]initWithFrame:self.frame];
        [QYCLA_YZEGlobalTool showCustomView:view];
        return false;
    }
    return true;
}
- (JXCategoryTitleImageView *)qyParm_myCateView{
    if (!_qyParm_myCateView) {
        JXCategoryTitleImageView *qyParm_categoryView = [[JXCategoryTitleImageView alloc] init];
        qyParm_categoryView.titles = @[@"",@"",@""];

        qyParm_categoryView.imageNames = @[kHMD("rot_topjx1"),kHMD("rot_topjx2"),kHMD("rot_topjx3")];

        qyParm_categoryView.selectedImageNames = @[kHMD("rot_topjx_se1"),kHMD("rot_topjx_se2"),kHMD("rot_topjx_se3")];

        qyParm_categoryView.cellSpacing = 0;
        qyParm_categoryView.imageSize = CGSizeMake(kScaleWidth(90), kScaleWidth(32));
        qyParm_categoryView.delegate = self;
        qyParm_categoryView.collectionView.bounces = false;
        _qyParm_myCateView = qyParm_categoryView;
    }
    return _qyParm_myCateView;
}



-(void)dealloc{
    NSLog(@"转盘main销毁1111111");
}



@end
