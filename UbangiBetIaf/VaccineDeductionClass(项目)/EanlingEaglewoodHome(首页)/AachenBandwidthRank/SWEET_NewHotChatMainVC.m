
#import "SWEET_NewHotChatMainVC.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"

#import "WHC_AutoLayout.h"
#import "QYCLA_HotChatController.h"
#import "SWEET_GiftHeadlineVC.h"
#import "QYCLA_WQWAllNoticeListVC.h"
#import "QYCLA_WConfessionMainVC.h"



@interface SWEET_GiftHeadlineRuleView : UIView<UIGestureRecognizerDelegate>
@property(nonatomic, strong) NSArray *dataArray;

@property (nonatomic, weak) UIView *containerView;

@end

@implementation SWEET_GiftHeadlineRuleView


- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self setupView];
        [self qyFunc_addGesture];
    }
    return self;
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


- (void)setupView {
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("gift_head_rule_sanjiao"))];

    [self addSubview:img];
    img.contentMode = UIViewContentModeCenter;
    img.whc_TopSpace(kNavigationBarHeight +33).whc_RightSpace(kScaleWidth(11)).whc_Width(30);
    img.alpha = 0;
    img.tag = 888;
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = [UIColor whiteColor];
    containerView.alpha = 0;
    [self addSubview:containerView];
    self.containerView = containerView;
    containerView.whc_RightSpace(1).whc_TopSpaceToView(-2, img).whc_Width(kScaleWidth(195));
    
}
- (void)setDataArray:(NSArray *)dataArray{
    _dataArray = dataArray;
    if (dataArray.count > 0) {
        CGFloat space = kMargin16;
        for (NSInteger i = 0; i< dataArray.count; i++) {
            NSDictionary *dic = dataArray[i];
            UILabel *lab1 = [UILabel new];
            lab1.textColor = kTitleColor222;
            lab1.font  = kGlobelRegularFont(12);
            lab1.text = [dic objectForKey:kHMD("title")];

            [self.containerView addSubview:lab1];
            lab1.whc_LeftSpace(space).whc_RightSpace(space);
            if (i == 0) {
                lab1.whc_TopSpace(12);
            }else{
                lab1.whc_TopSpaceToView(12, [self.containerView viewWithTag:i+9]);
            }
            UILabel *lab2 = [UILabel new];
            lab2.textColor = kTitleColor999;
            lab2.font  = kGlobelRegularFont(10);
            lab2.text = [dic objectForKey:@"content"];


            [self.containerView addSubview:lab2];
            lab2.whc_LeftSpace(space).whc_RightSpace(space).whc_TopSpaceToView(4, lab1).whc_HeightAuto();
            lab2.tag = i+10;
        }
        self.containerView.whc_BottomSpaceEqualViewOffset([self.containerView viewWithTag:dataArray.count+9], -12);
    }
    [self qyFunc_showView];
}
- (void)qyFunc_hideView {
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.alpha = 0;
        [self viewWithTag:888].alpha = 0;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (void)qyFunc_showView {
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.alpha = 1;
        [self viewWithTag:888].alpha = 1;
    }];
}
- (void)layoutSubviews{
    [super layoutSubviews];
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:4];
}

@end



@interface SWEET_NewHotChatMainVC ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@property (nonatomic, strong) NSArray *titles;

@end

@implementation SWEET_NewHotChatMainVC


- (void)viewDidLoad {
    [super viewDidLoad];
    
    


    self.titles = @[@"热聊大厅", @"礼物头条",@"表白墙"];//@"全服广播", @"礼物头条",@"表白墙"
    [self setupUI];
    
}


- (void)qyFunc_back {
    [self.navigationController popViewControllerAnimated:true];
}

- (void)setupUI {
    self.gk_navTitleView = self.qyParm_categoryView;
    [self.view addSubview:self.qyParm_listContainerView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    [self.qyParm_listContainerView whc_AutoSize:0 top:kNavigationBarHeight right:0 bottom:0];
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.view.backgroundColor = kBackgroundColor;
}







- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kWidth - 100, 44)];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(16);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(14);
        _qyParm_categoryView.titleColor = kTitleColor666;
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.titleLabelZoomEnabled = YES;
        _qyParm_categoryView.titleLabelZoomScale = 1.2;
        _qyParm_categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;

        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = kThemeColor;
        qyParm_lineView.indicatorWidth = kScaleWidth(14);
        qyParm_lineView.indicatorHeight = 3;
        _qyParm_categoryView.indicators = @[qyParm_lineView];

    }
    return _qyParm_categoryView;
}







- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    if (index == 0) {
//        QYCLA_WQWAllNoticeListVC *vc2 = [QYCLA_WQWAllNoticeListVC new];
        QYCLA_HotChatController *vc2 = [QYCLA_HotChatController new];
        return vc2;
    }else if (index == 1){
        SWEET_GiftHeadlineVC *vc = [SWEET_GiftHeadlineVC new];
//        vc.wenhaoBtn.hidden = false;
//        [vc.wenhaoBtn addTarget:self action:@selector(qyFunc_right) forControlEvents:UIControlEventTouchUpInside];
        return vc;
    } else{
        QYCLA_WConfessionMainVC *vc2 = [QYCLA_WConfessionMainVC new];
        return vc2;

    }
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}

- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{

}
- (void)qyFunc_right {
    SWEET_GiftHeadlineVC *category = [self.qyParm_listContainerView.validListDict objectForKey:@(1)];
    if (category.rulesArray.count > 0) {
        SWEET_GiftHeadlineRuleView *view = [[SWEET_GiftHeadlineRuleView alloc] initWithFrame:self.view.frame];
        [[[UIApplication sharedApplication]keyWindow] addSubview:view];
        [view whc_AutoSize:0 top:0 right:0 bottom:0];
        [view setDataArray:category.rulesArray];
    }
}

@end
