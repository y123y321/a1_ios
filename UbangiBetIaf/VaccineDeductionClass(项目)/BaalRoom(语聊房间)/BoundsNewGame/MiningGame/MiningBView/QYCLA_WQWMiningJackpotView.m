
#import "QYCLA_WQWMiningJackpotView.h"
#import "WHC_AutoLayout.h"
#import <JXCategoryView.h>

#import "QYCLA_WQWMiningJackpotListVC.h"
#import "QYCLA_WQWNewGameModel.h"

@interface QYCLA_WQWMiningJackpotView ()<UIGestureRecognizerDelegate,JXCategoryListContainerViewDelegate,JXCategoryViewDelegate>
@property (nonatomic, weak) UIView *containerView;


@property (nonatomic, strong) JXCategoryTitleImageView *qyParm_myCateView;
@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryIndicatorImageView *qyParm_myCateViewBgscrImg;
@property (nonatomic, strong) UIImageView *cateviewBG;

@property (nonatomic, strong) NSArray *titles;

@property(nonatomic, assign) BOOL isLeft;

@property(nonatomic, strong) NSArray *vcArrays;
@end

@implementation QYCLA_WQWMiningJackpotView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {

        self.titles = @[@"",@""];

        QYCLA_WQWMiningJackpotListVC *vc2 = [QYCLA_WQWMiningJackpotListVC new];
        vc2.isDream = false;
        QYCLA_WQWMiningJackpotListVC *vc22 = [QYCLA_WQWMiningJackpotListVC new];
        vc22.isDream = true;
        self.vcArrays = @[vc2,vc22];
        [self qyFunc_setUpView];
        [self qyFunc_addGesture];
        [self qyFunc_showView];

    }
    return self;
}

- (void)setRuleData:(NSDictionary *)ruleData{
    _ruleData = ruleData;
    NSArray *ars1 = [NSArray yy_modelArrayWithClass:[WNewGameGiftModel class] json:[ruleData[kHMD("mining_lucky_rate")] yy_modelToJSONString]];

    QYCLA_WQWMiningJackpotListVC *vc = self.vcArrays[0];
    vc.qyParm_modelArr = ars1;
    NSArray *ars21 = [NSArray yy_modelArrayWithClass:[WNewGameGiftModel class] json:[ruleData[kHMD("mining_dream_rate")] yy_modelToJSONString]];

    QYCLA_WQWMiningJackpotListVC *vc1 = self.vcArrays[1];
    vc1.qyParm_modelArr = ars21;
    
}


- (void)qyFunc_setUpView {
    
    CGFloat containerViewW = kWidth;
    CGFloat containerViewH = kScaleWidth(455);
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = self.height;
    UIView *containerView = [[UIView alloc] init];
    [self addSubview:containerView];
    self.containerView = containerView;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);

    UIImageView *bgimg2 = [UIImageView new];
    [containerView addSubview:bgimg2];
    [bgimg2 whc_AutoSize:0 top:0 right:0 bottom:0];
    bgimg2.tag = 88888;
    
    UIImageView *bgimg = [UIImageView new];
    self.cateviewBG = bgimg;

    
    [containerView addSubview:self.qyParm_listContainerView];
    
    [containerView addSubview:bgimg];
    [containerView addSubview:self.qyParm_myCateView];
    self.qyParm_myCateView.listContainer = self.qyParm_listContainerView;
    [self.qyParm_listContainerView whc_AutoSize:0 top:kScaleWidth(86) right:0 bottom:0];
    self.qyParm_myCateView.whc_TopSpace(kScaleWidth(30)).whc_CenterX(0).whc_Size(kScaleWidth(240), kScaleWidth(40));
    
    bgimg.whc_Size(kScaleWidth(230), kScaleWidth(40)).whc_CenterToView(CGPointZero, self.qyParm_myCateView);

    
    UIButton *backBtn = [UIButton new];
    [backBtn setImage:kIMAGEMake(kHMD("miing_back2")) forState:UIControlStateNormal];

    [backBtn setImage:kIMAGEMake(kHMD("miing_back1")) forState:UIControlStateSelected];

    [containerView addSubview:backBtn];
    backBtn.tag = 99999;
    backBtn.whc_SizeWH(kScaleWidth(32)).whc_LeftSpace(13).whc_TopSpace(15);
    MJWeakSelf
    [backBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf qyFunc_hideView];
    }];
    
    [self changgescrollBG:true];
}


- (void)setIsDream:(BOOL)isDream{
    _isDream = isDream;
    if (isDream) {
        MJWeakSelf
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [weakSelf.qyParm_myCateView selectItemAtIndex:1];
        });
    }
    self.isLeft = !isDream;
}



- (void)categoryView:(JXCategoryBaseView *)categoryView scrollingFromLeftIndex:(NSInteger)leftIndex toRightIndex:(NSInteger)rightIndex ratio:(CGFloat)ratio{
    
    if (ratio > 0.5) {
        if (self.isLeft) {
            self.isLeft = false;
            [self changgescrollBG:self.isLeft];
        }
    }else{
        if (!self.isLeft) {
            self.isLeft = true;
            [self changgescrollBG:self.isLeft];
        }
    }

}

- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
    [self changgescrollBG:index==0];

}

- (void)changgescrollBG:(BOOL)isleft {
    CATransition *transition = [CATransition animation];
    transition.duration = 0.3;
    transition.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
    transition.type = kCATransitionFade;
    [self.qyParm_myCateViewBgscrImg.indicatorImageView.layer addAnimation:transition forKey:@"a"];

    [self.cateviewBG.layer addAnimation:transition forKey:@"a"];


    UIImageView *img = [self.containerView viewWithTag:88888];
    [img.layer addAnimation:transition forKey:@"a"];


    self.qyParm_myCateViewBgscrImg.indicatorImageView.image = kIMAGEMake(isleft?kHMD("miing_jop_ctbg1"):kHMD("miing_jop_ctbg2"));

    self.cateviewBG.image = kIMAGEMake(isleft?kHMD("miing_jop_ctbbg1"):kHMD("miing_jop_ctbbg2"));

    img.image = kIMAGEMake(isleft?kHMD("miing_jop_conbg1"):kHMD("miing_jop_conbg2"));

    

    UIButton *backBtn = [self.containerView viewWithTag:99999];
    backBtn.selected = isleft;

}


- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    return self.vcArrays[index];
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}





- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (JXCategoryTitleImageView *)qyParm_myCateView{
    if (!_qyParm_myCateView) {

        JXCategoryTitleImageView *qyParm_categoryView = [[JXCategoryTitleImageView alloc] init];
        qyParm_categoryView.titles = @[@"",@""];

        qyParm_categoryView.imageNames = @[kHMD("miing_jop_ct1"),kHMD("miing_jop_ct2")];

        qyParm_categoryView.selectedImageNames = @[kHMD("miing_jop_ct1_s"),kHMD("miing_jop_ct2_s")];

        qyParm_categoryView.imageSize = CGSizeMake(kScaleWidth(84), kScaleWidth(22));
        qyParm_categoryView.delegate = self;
        qyParm_categoryView.cellSpacing = kScaleWidth(10);
        JXCategoryIndicatorImageView *backgroundView = [[JXCategoryIndicatorImageView alloc] init];
        qyParm_categoryView.indicators = @[backgroundView];

        backgroundView.indicatorImageViewSize = CGSizeMake(kScaleWidth(120), kScaleWidth(40));
        self.qyParm_myCateViewBgscrImg = backgroundView;

        _qyParm_myCateView = qyParm_categoryView;
    }
    return _qyParm_myCateView;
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
        weakSelf.backgroundColor = kRGBColor(0x000000, 0.4);
    }];
}

@end

