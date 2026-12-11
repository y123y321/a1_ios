
#import "QYCLA_WQWRotaryExcView.h"
#import <JXCategoryView.h>
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWRotaryExcSubVC.h"
#import "QYCLA_WQWRotaryModel.h"
#import "QYCLA_WQWRotaryExcGiftView.h"




@interface QYCLA_WQWRotaryExcView()<UIGestureRecognizerDelegate,JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>

@property (nonatomic, weak) UIView *containerView;


@property (nonatomic, strong) JXCategoryTitleView *qyParm_myCateView;
@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property(nonatomic, strong) NSArray *vcArray;


@property(nonatomic, weak) UILabel *liwLab;
@property(nonatomic, weak) UILabel *zhuansLab;

@property(nonatomic, strong) QYCLA_WQWRotaryExcModel *excModel;
@end


@implementation QYCLA_WQWRotaryExcView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        MJWeakSelf
        void (^clickCell)(GiftPatchData *gif,BOOL   isLeft) = ^void(GiftPatchData *gif,BOOL   isLeft) {
            [weakSelf clickExc:gif :isLeft];
        };
        QYCLA_WQWRotaryExcSubVC *vc = [QYCLA_WQWRotaryExcSubVC new];
        vc.isLeft = true;
        QYCLA_WQWRotaryExcSubVC *vc1 = [QYCLA_WQWRotaryExcSubVC new];
        vc.clickCell = clickCell;
        vc1.clickCell = clickCell;
        self.vcArray = @[vc,vc1];
        [self qyFunc_addGesture];
        [self qyFunc_setUpView];
        [self qyFunc_showView];
        [self qyFunc_getData];
    }
    return self;
}

- (void)qyFunc_getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_rotaryGetExcGiftList:@{} qySucHandler:^(id _Nonnull responseObject) {
        QYCLA_WQWRotaryExcModel *model = [QYCLA_WQWRotaryExcModel yy_modelWithDictionary:responseObject];
        weakSelf.excModel = model;
        [weakSelf refreshView];
    }];
}

- (void)clickExc:(GiftPatchData *)gifId :(BOOL) isLeft {
    QYCLA_WQWRotaryExcGiftView *vc = [[QYCLA_WQWRotaryExcGiftView alloc]initExc:isLeft];
    [vc setSingePic:gifId.patch_number];
    

    
    [QYCLA_YZEGlobalTool showCustomView:vc];
    MJWeakSelf
    [vc setClickExc:^(NSString * _Nonnull count) {
        [QYCLA_CommonRequestManager qyFunc_rotaryExcGiftByGift:isLeft WithParameters:@{kHMD("exchange_id"):gifId.patch_id,kHMD("number"):count} qySucHandler:^(id  _Nonnull responseObject) {

            OUserStatProfile *model = [OUserStatProfile yy_modelWithDictionary:responseObject];
            weakSelf.excModel.oUserStatProfile.user_gift_patch = model.user_gift_patch;
            weakSelf.excModel.oUserStatProfile.user_ornament_patch = model.user_ornament_patch;
            [weakSelf refreshLabView];
            [Toast showTipsViewWithString:@"兑换成功"];
        }];
    }];
    
    
    [vc setExcBlock:^{
        [weakSelf qyFunc_hideView];
    } :isLeft?self.excModel.oUserStatProfile.user_gift_patch:self.excModel.oUserStatProfile.user_ornament_patch];
}

- (void)refreshLabView {
    self.liwLab.text = self.excModel.oUserStatProfile.user_gift_patch;
    self.zhuansLab.text = self.excModel.oUserStatProfile.user_ornament_patch;
}

- (void)refreshView {
    [self refreshLabView];
    BOOL isLef = true;
    for (QYCLA_WQWRotaryExcSubVC *vc in self.vcArray) {
        if (isLef) {
            [vc setDataArray:self.excModel.giftPatchData];
        }else{
            [vc setDataArray:self.excModel.ornamentPatchData];
        }
        isLef = false;
    }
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
    CGFloat containerViewH = kScaleWidth(600);
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = self.height;
    UIView *containerView = [[UIView alloc] init];
    [self addSubview:containerView];
    self.containerView = containerView;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);

    UIImageView *bgimg = [UIImageView qyFunc_markImageByName:kHMD("rot_bg")];

    [containerView addSubview:bgimg];
    bgimg.whc_TopSpace(kScaleWidth(21)).whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0);
    UIImageView *bgimg1 = [UIImageView qyFunc_markImageByName:kHMD("rot_top2")];

    [containerView addSubview:bgimg1];
    bgimg1.whc_TopSpace(0).whc_CenterX(0).whc_Size(kScaleWidth(166), kScaleWidth(41));

    [containerView addSubview:self.qyParm_listContainerView];
    [containerView addSubview:self.qyParm_myCateView];

    self.qyParm_myCateView.listContainer = self.qyParm_listContainerView;
    self.qyParm_myCateView.whc_CenterX(0).whc_TopSpace(kScaleWidth(61)).whc_Size(kScaleWidth(260), kScaleWidth(32));
    [self.qyParm_listContainerView whc_AutoSize:0 top:kScaleWidth(137) right:0 bottom:0];

    UIButton *but1 = [UIButton new];
    [but1 setBackgroundImage:kIMAGEMake(@"navigationbar_back_white") forState:UIControlStateNormal];
    [containerView addSubview:but1];
    but1.whc_LeftSpace(kScaleWidth(20)).whc_TopSpace(kScaleWidth(40));
    [but1 addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];

    UIImageView *lefImg = [UIImageView qyFunc_markImageByName:kHMD("rot_suip1")];

    [containerView addSubview:lefImg];
    UILabel *lab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(14)];
    lab1.text = @"0";

    [containerView addSubview:lab1];
    UIImageView *lefImg2 = [UIImageView qyFunc_markImageByName:kHMD("rot_suip2")];

    [containerView addSubview:lefImg2];
    UILabel *lab12 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(14)];
    lab12.text = @"0";

    [containerView addSubview:lab12];

    lefImg.whc_TopSpace(kScaleWidth(107)).whc_LeftSpace(kScaleWidth(24)).whc_SizeWH(kScaleWidth(29));
    lab1.whc_LeftSpaceToView(10, lefImg).whc_CenterYToView(0, lefImg).whc_WidthAuto();;
    lefImg2.whc_LeftSpaceToView(kScaleWidth(25), lab1).whc_CenterYToView(0, lefImg).whc_SizeEqualView(lefImg);
    lab12.whc_LeftSpaceToView(10, lefImg2).whc_CenterYToView(0, lefImg).whc_WidthAuto();;
    self.liwLab = lab1;
    self.zhuansLab = lab12;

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
    QYCLA_WQWRotaryExcSubVC *vc = self.vcArray[index];
    if (self.excModel) {
        if (index == 0) {
            [vc setDataArray:self.excModel.giftPatchData];
        }else{
            [vc setDataArray:self.excModel.ornamentPatchData];
        }
    }
    return self.vcArray[index];
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return 2;
}

- (JXCategoryTitleView *)qyParm_myCateView{
    if (!_qyParm_myCateView) {
        JXCategoryTitleView *qyParm_categoryView = [[JXCategoryTitleView alloc] init];
        qyParm_categoryView.cellSpacing = 0;
        qyParm_categoryView.cellWidth = kScaleWidth(130);
        qyParm_categoryView.titles = @[@"礼物兑换",@"装饰兑换"];
        qyParm_categoryView.titleSelectedColor = kColor(0x332487);
        qyParm_categoryView.titleFont = kGlobelRegularFont(14);
        qyParm_categoryView.titleColor = kWhiteColor;
        qyParm_categoryView.delegate = self;
        qyParm_categoryView.backgroundColor = kRGBColor(0xB5AEFF, 0.5);
        qyParm_categoryView.layer.cornerRadius = kScaleWidth(16);
        
        JXCategoryIndicatorBackgroundView *backgroundView = [[JXCategoryIndicatorBackgroundView alloc] init];
        backgroundView.indicatorColor = kColor(0xB5AEFF);
        backgroundView.indicatorHeight = kScaleWidth(32);
        backgroundView.indicatorWidthIncrement = 0;

        qyParm_categoryView.indicators = @[backgroundView];

        _qyParm_myCateView = qyParm_categoryView;
    }
    return _qyParm_myCateView;
}


@end
