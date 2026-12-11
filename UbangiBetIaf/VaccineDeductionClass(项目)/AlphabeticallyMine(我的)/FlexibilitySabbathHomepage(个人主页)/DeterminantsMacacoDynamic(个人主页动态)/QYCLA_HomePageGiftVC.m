
#import "QYCLA_HomePageGiftVC.h"
#import <JXPagerView.h>
#import "WHC_AutoLayout.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "WUserGiftWallVC.h"

@interface QYCLA_HomePageGiftVC ()<JXPagerViewListViewDelegate,JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);
@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@property (nonatomic, strong) UIScrollView *currentListView;

@property (nonatomic, strong) UIButton *alertBtn;

@property (nonatomic, strong) UIImageView *alertImg;


@end

@implementation QYCLA_HomePageGiftVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = kBackgroundColor;
    [self setupUI];
}

- (void)setupUI {
    [self.view addSubview:self.qyParm_categoryView];
    [self.view addSubview:self.qyParm_listContainerView];
    [self.view addSubview:self.alertBtn];
    
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    [self.qyParm_categoryView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(7));
        make.left.right.offset(0);
        make.height.offset(kScaleWidth(32));
    }];
    
    [self.qyParm_listContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_categoryView.mas_bottom);
        make.left.right.bottom.offset(0);
    }];
    
    [self.alertBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(12));
        make.width.height.offset(kScaleWidth(44));
        make.centerY.equalTo(self.qyParm_categoryView);
    }];
    
    self.alertImg.hidden = true;
}
- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler {
    WUserGiftWallVC *list = (WUserGiftWallVC *)self.qyParm_listContainerView.validListDict[@(self.qyParm_categoryView.selectedIndex)];
    [list qyFunc_addHeaderRefreshWithRefreshEndHandler:qyParm_refreshEndHandler];
    
}



-(void)reloadData{
    
 
}

- (UIButton *)alertBtn{
    if (!_alertBtn) {
        _alertBtn = [[UIButton alloc] init];
        [_alertBtn setImage:[UIImage imageNamed:@"home_page_alert"] forState:UIControlStateNormal];
        [_alertBtn addTarget: self action:@selector(hiddenView) forControlEvents:UIControlEventTouchUpInside];
    }
    return _alertBtn;
}
- (void)hiddenView{
    
        self.alertImg.hidden = !self.alertImg.hidden;

}

-(UIImageView *)alertImg{
    if (!_alertImg) {
        _alertImg = [[UIImageView alloc] initWithImage:[[UIImage imageNamed:@"gift_tips"] qyFunc_defaultCapInsetsResizableImage]];
        [self.view addSubview:_alertImg];
        [_alertImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.alertBtn.mas_bottom).offset(-kScaleWidth(12));
            make.right.equalTo(self.alertBtn);
            make.width.offset(kScaleWidth(240));
            make.height.offset(kScaleWidth(60));
        }];
     
        UILabel *name = [[UILabel alloc] init];
        name.text = @"礼物守护者";
        name.textColor = kWhiteColor;
        name.font = kGlobelRegularFont(12);
        name.textAlignment = NSTextAlignmentLeft;
        [_alertImg addSubview:name];
        [name mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.offset(kScaleWidth(6));
            make.top.offset(kScaleWidth(8));
        }];
        
        UILabel *subTitle = [[UILabel alloc] init];
        subTitle.text = @"1.当前礼物累计赠送最多的用户未礼物的守护者；\n2.若赠送数量并列，则最新赠送的用户为守护者。";
        subTitle.textColor = kWhiteColor;
        subTitle.font = kGlobelRegularFont(10);
        subTitle.textAlignment = NSTextAlignmentLeft;
        subTitle.numberOfLines = 0;
        [_alertImg addSubview:subTitle];
        [subTitle mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(name);
            make.right.offset(-kScaleWidth(12));
            make.top.equalTo(name.mas_bottom).offset(0);
            make.bottom.offset(0);
        }];

    }
    return _alertImg;
}

- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_CollectionView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kWidth - 100, 44)];
    
        _qyParm_categoryView.titles = @[@"已点亮",@"全部礼物"];
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kColor(0x000000);
        _qyParm_categoryView.titleFont = kGlobelRegularFont(14);
        _qyParm_categoryView.titleColor = kColor(0x000000);
        _qyParm_categoryView.averageCellSpacingEnabled = false;
        _qyParm_categoryView.cellWidthIncrement = kScaleWidth(15);
        
        JXCategoryIndicatorBackgroundView *qyParm_lineView = [[JXCategoryIndicatorBackgroundView alloc] init];
        qyParm_lineView.indicatorColor = kColor(0x2DEBE4);
        _qyParm_categoryView.indicators = @[qyParm_lineView];

    }
    return _qyParm_categoryView;
}





- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index {
    WUserGiftWallVC *list = (WUserGiftWallVC *)self.qyParm_listContainerView.validListDict[@(index)];
    self.currentListView = list.qyParm_colletionView;
}



- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    WUserGiftWallVC *vc = [WUserGiftWallVC new];
    vc.user_id = self.user_id;
    vc.isLight = index == 0;
    
    if (index == 0) {
        self.currentListView = vc.qyParm_colletionView;
    }
    MJWeakSelf
    [vc setScrollCallback:^(UIScrollView * _Nonnull scrollView) {
        weakSelf.scrollCallback(scrollView);
    }];
    return vc;
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return 2;
}

- (UIView *)listView{
    return self.view;
}

- (UIScrollView *)listScrollView {
    return self.currentListView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))callback {
    self.scrollCallback = callback;
}

- (void)listScrollViewWillResetContentOffset {

}



@end
