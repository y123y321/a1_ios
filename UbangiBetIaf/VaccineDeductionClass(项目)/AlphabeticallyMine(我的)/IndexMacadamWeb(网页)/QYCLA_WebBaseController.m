
#import "QYCLA_WebBaseController.h"
#import "QYCLA_ShareView.h"
#import "QYCLA_ShareBaseModel.h"
#import "WHC_AutoLayout.h"
#import "JXCategoryListContainerView.h"

@interface YZEWebShareModel : NSObject
@property (nonatomic, copy) NSString *qyParm_share_url;

@property (nonatomic, copy) NSString *qyParm_share_title;

@property (nonatomic, copy) NSString *qyParm_share_icon;

@property (nonatomic, copy) NSString *qyParm_share_detail;

@end

@implementation YZEWebShareModel

@end



@interface QYCLA_WebBaseController ()<JXCategoryListContentViewDelegate>
@property (nonatomic, strong) UIBarButtonItem *reloadBarItem;
@property (nonatomic, strong) UIBarButtonItem *qyParm_shareBarItem;

@property (nonatomic, weak) QYCLA_ShareView *qyParm_shareView;

@end

@implementation QYCLA_WebBaseController
- (UIView *)listView{
    return self.view;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    [self ml_setUpNavigationBar];
    [self ml_setUpView];
}

- (void)ml_setUpView {
    
    self.webView = [[QYCLA_WebBaseView alloc] init];
    self.webView.webView.backgroundColor = [UIColor clearColor];
    [self.webView.webView setOpaque:false];
    [self.webView setUrl:self.url];
    [self.view addSubview:self.webView];
    kWeakSelf
    self.webView.qyParm_didFinishNavigation = ^(WKWebView * _Nonnull webView, WKNavigation * _Nonnull navigation) {
        [weakSelf qyFunc_webView:webView didFinishNavigation:navigation];
    };
    self.webView.qyParm_backUrl = ^{
        [weakSelf ml_goBack];
    };
    
    if (self.htmlString.isNotBlank) {
        [self.webView.webView loadHTMLString:self.htmlString baseURL:nil];
    }
    [self.webView whc_AutoSize:0 top:kNavigationBarHeight right:0 bottom:0];

    if ([self.url containsString:kHMD("noTitle")]) {
        self.gk_navigationBar.hidden = YES;
        self.webView.whc_TopSpace(0);
    }else if([self.url containsString:kHMD("haveStatue")]){

        self.webView.whc_TopSpace(kStatusBarHeight);
    }
    
    kWeakObj(self);
    [self.webView.webView addObserverBlockForKeyPath:kHMD("canGoBack") block:^(id  _Nonnull obj, id  _Nullable oldVal, id  _Nullable newVal) {

        kStrongObj(self);
        
        if (self.webView.webView.canGoBack == YES) {
            self.qyParm_closeButton.hidden = NO;
        } else {
            self.qyParm_closeButton.hidden = YES;
        }
    }];
    
}


- (void)ml_setUpNavigationBar {
    
    UIBarButtonItem *backItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(ml_goBack) resourceImage:[UIImage backNavBlackStr]];

    UIBarButtonItem *closeItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(ml_clickToClose) resourceImage:kHMD("navigationbar_close")];

    self.gk_navLeftBarButtonItems = @[backItem, closeItem];
    
    self.qyParm_closeButton = closeItem.customView;
    
    self.qyParm_backButton = backItem.customView;
    
    self.qyParm_closeButton.hidden = YES;
    
    self.qyParm_backButton.hidden = NO;
    
    self.reloadBarItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(ml_reload) resourceImage:kHMD("webview_reload")];
    self.qyParm_shareBarItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(ml_share) resourceImage:kHMD("webview_share")];


    if ([self.qyParm_share_flg isEqualToString:@"Y"]) {
        self.gk_navRightBarButtonItems = @[self.qyParm_shareBarItem];
    }
}

- (void)ml_share {
    NSString *category = kHMD("activity");

    if (self.category == YZEWebCarousel) {
        category = kHMD("carousel");

    }else if (self.category == YZEWebStartAd){
        category = kHMD("start_ad");

    }
    
    if (self.qyParm_shareView.qyParm_baseModel) {
        [self.qyParm_shareView qyFunc_showView];
        return;
    }
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("app/basic/shareInfo") pamameters:@{@"category":category,kHMD("info_id"):self.qyParm_infoId} qySucHandler:^(id  _Nonnull responseObject) {
        
        YZEWebShareModel *model = [YZEWebShareModel qyFunc_modelWithJson:[responseObject valueForKey:@"d"]];

        QYCLA_ShareBaseModel *sharemodel = [QYCLA_ShareBaseModel new];
        sharemodel.title = model.qyParm_share_title;
        sharemodel.image = model.qyParm_share_icon;
        sharemodel.content = model.qyParm_share_detail;
        sharemodel.url = model.qyParm_share_url;
        self.qyParm_shareView.qyParm_baseModel = sharemodel;
        [self.qyParm_shareView qyFunc_showView];



    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}

- (void)ml_goBack {
    
    if (_qyParm_isBack) {
        [self.navigationController popToRootViewControllerAnimated:true];
        return;
    }
    self.webView.qyParm_isGoingBack = YES;
    if (self.webView.webView.canGoBack==YES) {
        [self.webView.webView goBack];
    }else{
        [self.navigationController popViewControllerAnimated:YES];
    }
}


- (void)ml_clickToClose {
    
    self.webView.qyParm_isGoingBack = YES;
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)qyFunc_webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation {
    
    if (self.gk_navTitle.length == 0 || self.webView.webView.canGoBack == YES) {
        [webView evaluateJavaScript:kHMD("document.title") completionHandler:^(NSString *titleSting, NSError * _Nullable error) {

            kLog(@"webview标题---%@", titleSting);
            self.gk_navTitle = titleSting;
        }];
    }
}

- (void)ml_reload {
    [self.webView qyFunc_removeWebCache];
    [self.webView.webView reload];
}

- (void)dealloc{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    kLog(@"%@销毁了", self);
}

- (QYCLA_ShareView *)qyParm_shareView {
    
    if (!_qyParm_shareView) {
        QYCLA_ShareView *qyParm_shareView = [[QYCLA_ShareView alloc] init];
        qyParm_shareView.frame = self.view.bounds;
        [self.view addSubview:qyParm_shareView];
        _qyParm_shareView = qyParm_shareView;
    }
    return _qyParm_shareView;
}

@end
