
#import "QYCLA_TitleOfNobilityNewMainVC.h"
#import "JXCategoryView.h"
#import "JXCategoryListContainerView.h"
#import "WHC_AutoLayout.h"


#import "QYCLA_TitleOfNobilityMainVC.h"
#import "QYCLA_WebBaseController.h"
#import "QYCLA_TitleOfNobilityRankVC.h"


@interface QYCLA_TitleOfNobilityNewMainVC ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate,UIScrollViewDelegate>

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) NSArray *titles;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;

@property(nonatomic, strong) UIView *qyParm_topHeadView;
@end

@implementation QYCLA_TitleOfNobilityNewMainVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = kColor(0x26221F);
    self.titles = @[@"爵位"];//@"超壕",@"爵位"
    
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    [self setupView];

    [self getData];

}
- (void)setupView {
    
    self.gk_navTitleView = self.qyParm_categoryView;
    [self.view addSubview:self.qyParm_listContainerView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    self.qyParm_listContainerView.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
    self.gk_backStyle = GKNavigationBarBackStyleWhite;
    self.qyParm_categoryView.defaultSelectedIndex = 0;
    
}

- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}


- (void)scrollViewDidScroll:(UIScrollView *)scrollView{
    if (scrollView.contentOffset.y > 150) {
        self.gk_navBarAlpha = 1;
    }else{
        self.gk_navBarAlpha = 0;
    }
}


- (void)getData {
    [QYCLA_CommonRequestManager qyFunc_superUserRankingListWithParameters:@{@"type":kHMD("now"),kHMD("pagesize"):@(3)} qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *arr1 = responseObject[@"list"];
        if (arr1.count > 0) {
            NSArray *imgNameArr2 = @[kHMD("live_top_rank_1"),kHMD("live_top_rank_2"),kHMD("live_top_rank_3")];
            for (int i = 10; i<13; i++) {
                UIImageView *img1 = [self.qyParm_topHeadView viewWithTag:i];
                img1.image = kIMAGEMake(imgNameArr2[i-10]);
            }
            for (int i = 10; i< arr1.count+10; i++) {
                QYCLA_BUserImageView *img1 = [self.qyParm_topHeadView viewWithTag:i];
                img1.contentMode = UIViewContentModeScaleAspectFill;
                [img1 qyFunc_setImageWithUrl:[arr1[i-10] objectForKey:@"user_avatar"]];
            }
        }
    }];
}




- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
//        if (index == 1) {
//            self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(bangzhu) resourceImage:kHMD("TitleOfNobility_rightItem")];;
//
//        }else{
//            self.gk_navRightBarButtonItem = [[UIBarButtonItem alloc]initWithCustomView:self.qyParm_topHeadView];;
//            self.qyParm_topHeadView.whc_Size(55, 44);
//        }
    
    
}
- (void)bangdang {
    QYCLA_TitleOfNobilityRankVC *vc = [QYCLA_TitleOfNobilityRankVC new];
    [self.navigationController pushViewController:vc animated:true];
}
- (void)bangzhu {
    QYCLA_TitleOfNobilityMainVC *vc = [self.qyParm_listContainerView.validListDict objectForKey:@(1)];
    [vc bangzhu];
}

- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

//    if (index == 0) {
//        QYCLA_WebBaseController *vc = [QYCLA_WebBaseController new];
//        vc.url = KLocalUserDefault.vipModel.h5_url;
//        vc.webView.backgroundColor = vc.webView.webView.backgroundColor = kColor(0x26221F);
//        vc.webView.webView.scrollView.delegate = self;
//        return vc;
//    }
    
    QYCLA_TitleOfNobilityMainVC *vc = [QYCLA_TitleOfNobilityMainVC new];
    return vc;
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

- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(220) , 55)];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kColor(0xffffff);
        _qyParm_categoryView.titleColor = [kColor(0xffffff) colorWithAlphaComponent:0.5];
        _qyParm_categoryView.titleSelectedFont = kGlobelRegularFont(19);
        _qyParm_categoryView.titleFont = kGlobelRegularFont(19);
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        
        _qyParm_categoryView.cellSpacing = kScaleWidth(18);
    }
    return _qyParm_categoryView;
}

- (UIView *)qyParm_topHeadView{
    if (!_qyParm_topHeadView) {
        UIView *qyParm_topView = [UIView new];
        NSArray *imgNameArr = @[kHMD("live_top_rank_bg1"),kHMD("live_top_rank_bg2"),kHMD("live_top_rank_bg3")];

        NSArray *imgNameArr2 = @[kHMD("live_top_rank_1"),kHMD("live_top_rank_2"),kHMD("live_top_rank_3")];

        CGFloat topW = kScaleWidth(26);
        CGFloat left = 0;
        for (int i = 10; i<13; i++) {
            QYCLA_BUserImageView *qyParm_img = [QYCLA_BUserImageView new];
            qyParm_img.contentMode = UIViewContentModeScaleAspectFill;

            qyParm_img.tag = i;
            qyParm_img.layer.masksToBounds = true;
            qyParm_img.layer.cornerRadius = kScaleWidth(12);
            qyParm_img.image = kIMAGEMake(imgNameArr2[i-10]);
            [qyParm_topView addSubview:qyParm_img];
            qyParm_img.whc_LeftSpace(left).whc_CenterY(0).whc_Size(kScaleWidth(24), kScaleWidth(24));
            
            QYCLA_BUserImageView *img2 = [QYCLA_BUserImageView new];
            img2.contentMode = UIViewContentModeScaleAspectFill;

            img2.tag = i+100;
            img2.image = kIMAGEMake(imgNameArr[i-10]);
            [qyParm_topView addSubview:img2];
            img2.whc_CenterToView(CGPointZero, qyParm_img).whc_Size(topW, topW);

            left += kScaleWidth(17);
        }


        [qyParm_topView bringSubviewToFront:[qyParm_topView viewWithTag:111]];
        [qyParm_topView bringSubviewToFront:[qyParm_topView viewWithTag:11]];
        [qyParm_topView bringSubviewToFront:[qyParm_topView viewWithTag:110]];
        [qyParm_topView bringSubviewToFront:[qyParm_topView viewWithTag:10]];
        _qyParm_topHeadView = qyParm_topView;
        
        [qyParm_topView addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(bangdang)]];
    }
    return _qyParm_topHeadView;
}




@end
