
#import "QYCLA_TitleOfNobilityRankVC.h"
#import "WHC_AutoLayout.h"
#import "JXPagerView.h"
#import "JXCategoryView.h"
#import "QYCLA_TitleOfNobilityRankSubVC.h"

@interface QYCLA_TitleOfNobilityRankVC ()<JXPagerViewDelegate,JXCategoryViewDelegate>

@property (nonatomic, strong) JXPagerView *qyParm_pagingView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@property (nonatomic, strong) NSMutableArray <NSString *> *titles;

@property (nonatomic, strong) UIView *qyParm_headerBgView;

@property(nonatomic, strong) NSArray <UIButton *> *butArray;

@property(nonatomic, strong) UIView *footView;

@end

@implementation QYCLA_TitleOfNobilityRankVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;

    self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(bangzhu) resourceImage:kHMD("home_right_wenhao")];
    self.gk_backStyle = GKNavigationBarBackStyleWhite;

    [self setupUI];
}

- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}


- (void)bangzhu {
    QYCLA_TitleOfNobilityRankSubVC *VC =  self.qyParm_pagingView.validListDict[@(0)];
    [VC clickRight];
}


- (void)setupUI {
    [self footView];
    UIImageView *img1 = [[UIImageView alloc]initWithImage:[kIMAGEMake(kHMD("chrank_bg")) qyFunc_defaultCapInsetsResizableImage]];

    [self.view addSubview: img1];
    [img1 whc_AutoSize:0 top:0 right:0 bottom:0];

    _qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
    _qyParm_pagingView.backgroundColor = [UIColor clearColor];
    _qyParm_pagingView.mainTableView.backgroundColor = [UIColor clearColor];
    [self.view addSubview:self.qyParm_pagingView];
    [_qyParm_pagingView whc_AutoSize:0 top:0 right:0 bottom:0];
    self.qyParm_pagingView.listContainerView.collectionView.backgroundColor = [UIColor clearColor];
    self.qyParm_categoryView.contentScrollView = self.qyParm_pagingView.listContainerView.collectionView;
    _qyParm_pagingView.isListHorizontalScrollEnabled = false;
    self.qyParm_pagingView.cellBgColor = [UIColor clearColor];
    
    
    [self.view addSubview:self.footView];
    self.footView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(-2).whc_Height(kScaleWidth(75));
    
}

- (void)refreshUser:(NSDictionary *)dic {
    if ([dic objectForKey:kHMD("rank")]) {

        UILabel *countLab = [self.footView.subviews[1] viewWithTag:9923];
        NSString *str = [NSString stringWithFormat:@"%@",[dic objectForKey:@"rank"]];
        if (![str isEqualToString:@"未上榜"]) {
            countLab.text = str;
        }
    }
    if ([dic objectForKey:kHMD("score")]) {

        UILabel *scrLab = [self.footView.subviews[1] viewWithTag:9922];
        scrLab.text = [NSString stringWithFormat:@"%@",[dic objectForKey:@"score"]];
    }
}


- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return self.qyParm_headerBgView;
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_headerBgView.height;
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return kScaleWidth(44) + kNavigationBarHeight;
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_categoryView;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    return self.titles.count;
}



- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index{
    MJWeakSelf;
    QYCLA_TitleOfNobilityRankSubVC *vc = [[QYCLA_TitleOfNobilityRankSubVC alloc] init];
    vc.isLast = index == 1;
    if (index == 0) {
        [vc setBackUserData:^(NSDictionary * _Nonnull dic) {
            [weakSelf refreshUser:dic];
        }];
    }
    return vc;
}
 

- (JXCategoryTitleView *)qyParm_categoryView {
    
    if (!_qyParm_categoryView) {
        
        JXCategoryTitleImageView *qyParm_categoryView = [[JXCategoryTitleImageView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(20))];
        _qyParm_categoryView = qyParm_categoryView;
        
        UIImageView *imbg = [UIImageView qyFunc_markImageByName:kHMD("chrank_bg3")];

        [qyParm_categoryView addSubview:imbg];
        imbg.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(83));
        
        
        NSMutableArray *arr = @[].mutableCopy;
        UIButton *but1 = [UIButton newBtnByPram:kColor(0xB18B5D) font:kGlobelMediumFont(14) title:@"本期排名"];
        [but1 setBackgroundImage:kIMAGEMake(kHMD("chrank_sel")) forState:UIControlStateSelected];

        [but1 setBackgroundImage:kIMAGEMake(kHMD("chrank_sel2")) forState:UIControlStateNormal];

        [but1 setTitleColor:kTitleColor222 forState:UIControlStateSelected];
        UIButton *but12 = [UIButton newBtnByPram:kColor(0xB18B5D) font:kGlobelMediumFont(14) title:@"上期排名"];
        [but12 setBackgroundImage:kIMAGEMake(kHMD("chrank_sel")) forState:UIControlStateSelected];

        [but12 setBackgroundImage:kIMAGEMake(kHMD("chrank_sel2")) forState:UIControlStateNormal];

        [but12 setTitleColor:kTitleColor222 forState:UIControlStateSelected];
        
        [qyParm_categoryView addSubview:but1];
        [qyParm_categoryView addSubview:but12];
        
        but1.selected = true;
        but1.whc_Size(kScaleWidth(135), kScaleWidth(44)).whc_TopSpace(kNavigationBarHeight).whc_LeftSpace(kScaleWidth(48));
        but12.whc_Size(kScaleWidth(135), kScaleWidth(44)).whc_RightSpace(kScaleWidth(48)).whc_TopSpace(kNavigationBarHeight);
        
        [but1 addTarget:self action:@selector(touchLeft:) forControlEvents:UIControlEventTouchUpInside];
        [but12 addTarget:self action:@selector(touchLeft:) forControlEvents:UIControlEventTouchUpInside];
        but1.tag = 1;
        but12.tag = 2;
        [arr addObject:but1];
        [arr addObject:but12];
        self.butArray = arr;
    }
    return _qyParm_categoryView;
}

- (void)touchLeft:(UIButton *)sender {
    [self.qyParm_categoryView selectItemAtIndex:sender.tag-1];
    [self.qyParm_pagingView didClickSelectedItem:sender.tag-1];
    
    [self.butArray enumerateObjectsUsingBlock:^(UIButton * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            obj.selected = false;
    }];
    sender.selected = true;
}

- (NSMutableArray<NSString *> *)titles {
    
    if (!_titles) {
        _titles = [NSMutableArray arrayWithArray:@[@"本期排名",@"上期排名"]];
    }
    return _titles;
}


- (UIView *)qyParm_headerBgView{
    if (!_qyParm_headerBgView) {
        MJWeakSelf
        UIView *qyParm_bgView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(200)+kStatusBarHeight)];

        
    
        UIImageView *imag2 = [UIImageView qyFunc_markImageByName:kHMD("chrank_head")];

        [qyParm_bgView addSubview:imag2];
        imag2.whc_Size(kScaleWidth(345), kScaleWidth(157)).whc_CenterX(0).whc_TopSpace(kScaleWidth(35)+kStatusBarHeight);

        _qyParm_headerBgView = qyParm_bgView;
    }
    return _qyParm_headerBgView;;
}





- (UIView *)footView{
    if (!_footView) {
        UIView *fontvIEW=  [UIView new];
        
        UIImageView *img123232 = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
            corner.radius = QQRadiusMake(8, 8, 0, 0);
            corner.fillColor = kColor(0xCDAD82);
        } size:CGSizeMake(kWidth, kScaleWidth(75))]];
        [fontvIEW addSubview:img123232];
        [img123232 whc_AutoSize:0 top:0 right:0 bottom:0];
        
        UIView *view1 = [UIView new];
        
        UIImageView *img123232232 = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
            corner.radius = QQRadiusMake(8, 8, 0, 0);
            corner.fillColor = kColor(0x382210);
        } size:CGSizeMake(kWidth, kScaleWidth(73))]];
        [view1 addSubview:img123232232];
        [img123232232 whc_AutoSize:0 top:0 right:0 bottom:0];

        [fontvIEW addSubview:view1];
        view1.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpace(kScaleWidth(2));
        
        UIImageView *img1232 = [UIImageView qyFunc_markImageByName:kHMD("chrank_ph4")];

        [view1 addSubview:img1232];
        img1232.whc_SizeWH(kScaleWidth(25)).whc_CenterY(0).whc_LeftSpace(25);

        UIView *userBG = [UIView new];
        [view1 addSubview:userBG];
        userBG.layer.borderColor = kColor(0xEAAF7E).CGColor;
        userBG.layer.borderWidth = 1;
        userBG.layer.cornerRadius = kScaleWidth(52.7/2);

        QYCLA_BUserImageView *userImg = [[QYCLA_BUserImageView alloc]init];
        userImg.contentMode = UIViewContentModeScaleAspectFill;

        userImg.layer.cornerRadius = kScaleWidth(24);
        userImg.layer.masksToBounds = true;
        [userImg qyFunc_setImageUserWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];

        UILabel *lab = [UILabel newLabByColor:kColor(0xE5D2C1) font:kGlobelRegularFont(13)];
        lab.text = [QYCLA_UserDefaults qyFunc_getUserModel].user_nickname;

        UILabel *lab2 = [UILabel newLabByColor:kColor(0xF3D19A) font:kGlobelRegularFont(13)];
        lab2.text = @"-";

        lab2.tag = 9922;
        
        UILabel *lab3 = [UILabel newLabByColor:kColor(0xF3D19A) font:kGlobelRegularFont(12)];
        lab3.text = @"-";

        lab3.tag = 9923;

        [view1 addSubview:userImg];
        [view1 addSubview:lab];
        [view1 addSubview:lab2];
        [view1 addSubview:lab3];
        userBG.whc_SizeWH(kScaleWidth(52.7)).whc_CenterToView(CGPointZero, userImg);
        userImg.whc_SizeWH(kScaleWidth(48)).whc_CenterY(0).whc_LeftSpaceToView(kScaleWidth(15), img1232);
        lab.whc_CenterY(0).whc_LeftSpaceToView(16, userImg);
        lab2.whc_CenterY(0).whc_RightSpace(kScaleWidth(20));
        lab3.whc_CenterToView(CGPointZero, img1232);

        _footView = fontvIEW;
    }
    return _footView;
}


@end
