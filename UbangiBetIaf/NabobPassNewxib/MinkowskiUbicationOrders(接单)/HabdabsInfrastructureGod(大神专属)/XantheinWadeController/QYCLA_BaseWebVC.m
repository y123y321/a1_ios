
#import "QYCLA_BaseWebVC.h"
#import "QYCLA_WebBaseView.h"
#import "WSkillHomeModel.h"

@interface QYCLA_BaseWebVC ()

@property (strong, nonatomic) QYCLA_WebBaseView *webView;

@end

@implementation QYCLA_BaseWebVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self initDataSource];
}

- (void)initDataSource {
    [self.webView.webView loadHTMLString:self.model.skill_intro baseURL:nil];
}

- (void)setupUI {
    [super setupUI];
    
    UIView *ctView = [[UIView alloc] init];
    ctView.backgroundColor = [UIColor whiteColor];
    
    _webView = [[QYCLA_WebBaseView alloc] init];
    [self.view addSubview:_webView];
    
    
    [ctView addSubview:self.webView];
    [self.view addSubview:ctView];
    
    
    [ctView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kMargin16);
        make.right.bottom.offset(-kMargin16);
    }];
    
    
    
    [self.webView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kMargin16);
        make.right.bottom.offset(-kMargin16);
    }];
    kCornerViewBorderRadius(ctView, kScaleWidth(12), 0, [UIColor clearColor]);
    
}


- (UIView *)listView {
    return self.view;
}

@end
