
#import "QYCLA_WQWGlodBaseView.h"
#import "WHC_AutoLayout.h"
#import <JXPagerView.h>
#import <JXCategoryView.h>

#import "QYCLA_WQWGlodCompVC.h"
#import "QYCLA_WQWGlodUpgradeVC.h"
#import "QYCLA_WQWGlodRecordVC.h"

#import "QYCLA_CustomButton.h"
#import "QYCLA_WQWGoldShowCusView.h"
#import <LEEAlert.h>
#import "QYCLA_WQWNewGameModel.h"
#import "QYCLA_WQWGoldShowResultView.h"


@interface QYCLA_WQWGlodBaseView ()<UIGestureRecognizerDelegate,JXPagerViewDelegate,JXCategoryViewDelegate>

@property (nonatomic, weak) UIView *containerView;


@property (nonatomic, strong) JXCategoryTitleImageView *qyParm_myCateView;
@property (nonatomic, strong) JXPagerView *qyParm_pagingView;


@property (nonatomic, strong) UIView *containerHeadView;
@property(nonatomic, strong) NSArray *vcArray;


@property(nonatomic, copy) NSString *rule;
@property(nonatomic, strong) UILabel *priceLab;
@property(nonatomic, strong) NSArray *dataArray;

@end

@implementation QYCLA_WQWGlodBaseView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {

        QYCLA_WQWGlodUpgradeVC *vc = [QYCLA_WQWGlodUpgradeVC new];
        MJWeakSelf;
        void (^backData)(NSString * _Nonnull rule, NSString * _Nonnull own_material) = ^void(NSString * _Nonnull rule, NSString * _Nonnull own_material) {
            if (![rule isEqualToString:kHMD("nul")]) {

                weakSelf.rule = rule;
                weakSelf.priceLab.text = [NSString stringWithFormat:@"%@",own_material];
            }
            [weakSelf.qyParm_pagingView.mainTableView.mj_header endRefreshing];
        };
        [vc setBackData:backData];
        weakSelf.dataArray = @[];
        [vc setBackArrayData:^(NSArray * _Nonnull data) {
            weakSelf.dataArray = data;
        }];
        QYCLA_WQWGlodCompVC *vc1 = [QYCLA_WQWGlodCompVC new];
        [vc1 setBackData:backData];
        QYCLA_WQWGlodRecordVC *vc2 = [QYCLA_WQWGlodRecordVC new];
        [vc2 setBackData:backData];
        self.vcArray = @[vc,vc1,vc2];
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
        
        [self qyFunc_showView];
    }
    return self;
}

- (void)setRoom_id:(NSString *)room_id{
    _room_id = room_id;
    for (QYCLA_WQWGlodUpgradeVC *vc in self.vcArray) {
        vc.room_id = room_id;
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
    CGFloat containerViewH = kScaleWidth(510);
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = self.height;
    UIView *containerView = [[UIView alloc] init];
    [self addSubview:containerView];
    self.containerView = containerView;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
 
    UIImageView *img21 = [UIImageView qyFunc_markImageByName:kHMD("glod_bg_top2")];

    [containerView addSubview:img21];

    
    
    
    [containerView addSubview:self.containerHeadView];
    containerView.layer.masksToBounds = true;
    
    img21.whc_TopSpaceEqualViewOffset(self.containerHeadView, 30).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);

    
    _qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
    _qyParm_pagingView.backgroundColor = [UIColor clearColor];
    _qyParm_pagingView.cellBgColor = [UIColor clearColor];
    _qyParm_pagingView.mainTableView.backgroundColor = [UIColor clearColor];
    _qyParm_pagingView.listContainerView.collectionView.backgroundColor = [UIColor clearColor];
    self.qyParm_myCateView.contentScrollView = _qyParm_pagingView.listContainerView.collectionView;
    _qyParm_pagingView.mainTableView.bounces = false;

    self.qyParm_pagingView.pinSectionHeaderVerticalOffset = 0.1;

    [containerView addSubview:self.qyParm_pagingView];
    _qyParm_pagingView.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
    
    _qyParm_pagingView.isListHorizontalScrollEnabled = false;
    MJWeakSelf

    

    
    

    CGFloat lft = kScaleWidth(22);
    
    for (int i = 0; i<3; i++) {
        UIButton *but = [UIButton new];
        [containerView addSubview:but];
        but.whc_TopSpaceEqualViewOffset(self.containerHeadView, kScaleWidth(112)).whc_LeftSpace(lft).whc_Size(kScaleWidth(110), kScaleWidth(44));
        lft += kScaleWidth(110);
        [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            [weakSelf.qyParm_myCateView selectItemAtIndex:i];
        }];
    }
    
    
    QYCLA_CustomButton *ruluBtn = [QYCLA_CustomButton new];
    [ruluBtn setTitle:@"规则" forState:UIControlStateNormal];
    [ruluBtn.titleLabel setFont:kGlobelRegularFont(12)];
    [ruluBtn setTitleColor:kColor(0x703A23) forState:UIControlStateNormal];
    [ruluBtn setImage:kIMAGEMake(kHMD("gold_rig_rule")) forState:UIControlStateNormal];

    [ruluBtn setQyParm_customType:YZECustomTypeTitleBottomImageTopCenter];
    ruluBtn.margin = 3;
    [containerView addSubview:ruluBtn];
    ruluBtn.whc_RightSpace(kScaleWidth(8)).whc_TopSpaceEqualViewOffset(self.containerHeadView, kScaleWidth(21)).whc_Height(kScaleWidth(40));
    [ruluBtn addTarget:self action:@selector(touchRule) forControlEvents:UIControlEventTouchUpInside];

    
    
    UIImageView *botImg = [UIImageView qyFunc_markImageByName:kHMD("gold_coin_bbg")];

    [containerView addSubview:botImg];
    botImg.userInteractionEnabled = true;
    
    UIImageView *coinbg = [[UIImageView alloc]initWithImage:[kHMD("gold_coin_bg") qyFunc_defaultCapInsetsResizableImage]];

    [botImg addSubview:coinbg];

    UILabel *pricLab = [UILabel newLabByColor:kBrownColor1 font:kGlobelDINABoldFont(13)];
    pricLab.textAlignment = NSTextAlignmentCenter;
    [botImg addSubview:pricLab];

    UIButton *but1 = [UIButton new];
    [but1 setBackgroundImage:kIMAGEMake(kHMD("gold_coin_bt1")) forState:UIControlStateNormal];

    [but1 setBackgroundImage:kIMAGEMake(kHMD("gold_coin_bt2")) forState:UIControlStateSelected];

    [botImg addSubview:but1];
    but1.tag = 888;
    [but1 addTarget:self action:@selector(touchBtmUpd:) forControlEvents:UIControlEventTouchUpInside];
    botImg.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(59));
    but1.whc_BottomSpace(kScaleWidth(13)).whc_RightSpace(kScaleWidth(17)).whc_Size(kScaleWidth(88), kScaleWidth(29));
    
    pricLab.whc_CenterYToView(0, but1).whc_LeftSpace(kScaleWidth(55)).whc_WidthAuto().whc_Width(kScaleWidth(36)).whc_GreaterOrEqual();
    coinbg.whc_Height(35).whc_LeftSpace(kScaleWidth(17.5)).whc_RightSpaceEqualViewOffset(pricLab, -kScaleWidth(12)).whc_CenterYToView(0, but1);
    
    pricLab.text = @"0";

    self.priceLab = pricLab;
    botImg.tag = 8888;
    botImg.subviews[0].alpha = botImg.subviews[1].alpha = 0;

    UIButton *but1show = [UIButton new];
    [botImg addSubview:but1show];
    but1show.whc_SizeEqualView(coinbg).whc_CenterToView(CGPointZero, coinbg);
    [but1show addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            QYCLA_WQWGoldShowCusView *view = [QYCLA_WQWGoldShowCusView new];
            view.cententImg.image = kIMAGEMake(kHMD("gold_stone_ic"));

            
            view.cententImg.whc_SizeWH(kScaleWidth(60));
            view.contentLab.font = kGlobelRegularFont(14);
            view.contentLab.textAlignment = NSTextAlignmentCenter;
            [view qyFunc_setTitle:@"点金石" withContent:@"\n\n\n\n可通过砸蛋、转盘、掘金等方式获得\n"];
            [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:view isClickClose:true];
    }];

}




- (void)touchRule {
    
    if (!self.rule.isNotBlank) {
        return;
    }
    QYCLA_WQWGoldShowCusView *view = [QYCLA_WQWGoldShowCusView new];
    

    [view qyFunc_setTitle:@"活动规则" withContent:self.rule];
    [view qyFunc_setArray:self.dataArray];
    [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:view isClickClose:true];
}

- (void)alchemyUpgOrSynByid:(NSString *)setting_id :(BOOL)isUpg {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_alchemyUpgOrSynGiftWithParameters:@{@"room_id":self.room_id,kHMD("alchemy_gift_setting_id"):setting_id} isUpg:!isUpg qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = responseObject[@"d"];

        NSString *str = d[kHMD("result")];

        WNewGameGiftModel *model = [WNewGameGiftModel yy_modelWithDictionary:d[kHMD("giftInfo")]];

        
        KGoldShowResultType type = KGoldShowResultUpdFail;
        if ([str isEqualToString:@"get"]) {

            type = isUpg?KGoldShowResultSyn:KGoldShowResultUpdSuc;
        }
        QYCLA_WQWGoldShowResultView *view = [[QYCLA_WQWGoldShowResultView alloc]initType:type withModel:model];
        
            QYCLA_WQWGlodUpgradeVC *vc32 = weakSelf.qyParm_pagingView.validListDict[@(weakSelf.qyParm_myCateView.selectedIndex)];
            [view showAnimByCount:vc32.selectModel.alchemy_gift_setting_content];

        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        [vc.view addSubview:view];
        [weakSelf reloadlistView];
    }];
}

- (void)touchBtmUpd:(UIButton *)sender {
    if (self.qyParm_myCateView.selectedIndex != 2) {
        QYCLA_WQWGlodUpgradeVC *vc = self.qyParm_pagingView.validListDict[@(self.qyParm_myCateView.selectedIndex)];
        if (vc.selected_alchemy_gift_setting_id.isNotBlank) {
            if (vc.selectModel.have_qualification) {
                MJWeakSelf
                QYCLA_WQWGoldShowCusView *view = [[QYCLA_WQWGoldShowCusView alloc]initWithBlock:^{
                    [weakSelf alchemyUpgOrSynByid:vc.selected_alchemy_gift_setting_id :sender.selected];
                }];
                if (sender.selected) {
                    [view qyFunc_setTitle:@"合成礼物" withContent:[NSString stringWithFormat:@"\n%@\n",kstrForMat(@"此次合成礼物需消耗 点金石*", vc.selectModel.alchemy_gift_setting_consumables_numbers)]];
                }else{
                    [view qyFunc_setTitle:@"礼物升级" withContent:@"\n确定要升级礼物吗？\n"];
                }
                view.contentLab.font = kGlobelRegularFont(14);
                view.contentLab.textAlignment = NSTextAlignmentCenter;
                view.size = CGSizeMake(view.size.width, view.size.height +kScaleWidth(60));
                [view viewWithTag:999].hidden = true;
                [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:view isClickClose:true];
            }else{
                [Toast showTipsViewWithString:kstrForMat(@"材料不足哦", @"")];
            }
        }
    }
}

- (void)reloadlistView {
    UIViewController *vc =  self.qyParm_pagingView.validListDict[@(0)];
    [vc performSelector:@selector(qyFunc_getData)];
    UIViewController *vc2 =  self.qyParm_pagingView.validListDict[@(1)];
    [vc2 performSelector:@selector(qyFunc_getData)];
}




- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
    if (index == 2) {
        
        [UIView animateWithDuration:0.2 animations:^{
            [self.containerView viewWithTag:8888].alpha = 0;
        }];
        [self.qyParm_pagingView.mainTableView scrollToTop];
        self.qyParm_pagingView.pinSectionHeaderVerticalOffset = self.containerHeadView.height;
    }else{
        self.qyParm_pagingView.pinSectionHeaderVerticalOffset = 0.1;
        UIButton *but1 = [[self.containerView viewWithTag:8888] viewWithTag:888];
        but1.selected = index == 1;
        if (index == 0) {
            [self.containerView viewWithTag:8888].subviews[0].alpha = [self.containerView viewWithTag:8888].subviews[1].alpha = 0;
        }else{
            [self.containerView viewWithTag:8888].subviews[0].alpha = [self.containerView viewWithTag:8888].subviews[1].alpha = 1;
        }
        
        if ([self.containerView viewWithTag:8888].alpha == 1) {
            return;
        }
        [UIView animateWithDuration:0.2 animations:^{
            [self.containerView viewWithTag:8888].alpha =  1;
        }];
    }
}


- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return [UIView new];
    return self.containerHeadView;
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return self.containerHeadView.height;
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return 0.1;
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return [UIView new];
    return self.qyParm_myCateView;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    return self.vcArray.count;
}



- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index{
    return self.vcArray[index];
}


 


- (JXCategoryTitleImageView *)qyParm_myCateView{
    if (!_qyParm_myCateView) {
        JXCategoryTitleImageView *qyParm_categoryView = [[JXCategoryTitleImageView alloc] init];
        qyParm_categoryView.titles = @[@"",@"",@""];

        qyParm_categoryView.imageNames = @[kHMD("glod_topjx1"),kHMD("glod_topjx2"),kHMD("glod_topjx3")];

        qyParm_categoryView.selectedImageNames = @[kHMD("glod_topjx_se1"),kHMD("glod_topjx_se2"),kHMD("glod_topjx_se3")];

        qyParm_categoryView.cellSpacing = 0;
        qyParm_categoryView.contentEdgeInsetLeft = kScaleWidth(20);
        qyParm_categoryView.contentEdgeInsetRight = kScaleWidth(20);
        qyParm_categoryView.imageSize = CGSizeMake(kScaleWidth(110), kScaleWidth(44));
        qyParm_categoryView.delegate = self;
        

        _qyParm_myCateView = qyParm_categoryView;
    }
    return _qyParm_myCateView;
}



- (void)mainTableViewDidScroll:(UIScrollView *)scrollView{
    
    CGFloat fray = scrollView.contentOffset.y;
    if ((int)scrollView.contentOffset.y == (int)self.containerHeadView.height) {
        self.containerHeadView.mj_y = -fray - kScaleWidth(20);
    }else{
        self.containerHeadView.mj_y = -fray;
    }

}

- (UIView *)containerHeadView{
    if (!_containerHeadView) {
        _containerHeadView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(142))];
        UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("glod_bg_top")];


        [_containerHeadView addSubview:img1];

        img1.whc_Size(kWidth, kScaleWidth(142)).whc_TopSpace(0).whc_CenterX(0);
        
        

        [_containerHeadView addSubview:self.qyParm_myCateView];
        self.qyParm_myCateView.whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(44)).whc_TopSpace(kScaleWidth(112));
    }
    return  _containerHeadView;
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


@end
