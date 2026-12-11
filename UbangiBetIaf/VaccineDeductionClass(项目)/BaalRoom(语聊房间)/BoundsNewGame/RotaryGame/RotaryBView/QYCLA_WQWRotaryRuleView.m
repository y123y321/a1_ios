
#import "QYCLA_WQWRotaryRuleView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWRotaryModel.h"
#import "QYCLA_WQWMiningRuleView.h"
#import "QYCLA_WebBaseView.h"

@interface QYCLA_WQWRotaryRuleView()

@end

@implementation QYCLA_WQWRotaryRuleView


- (instancetype)initWithUrl:(NSString *)url
{
    self = [super initWithDream:false];
    if (self) {
        self.containerBGImg.image = [kHMD("rot_rule_bg") qyFunc_defaultCapInsetsResizableImage];
        self.containerTopImg.image = kIMAGEMake(kHMD("rot_rule_t2"));
        
        QYCLA_WebBaseView *webView = [[QYCLA_WebBaseView alloc] init];
        webView.backgroundColor = [UIColor clearColor];
        webView.webView.backgroundColor = [UIColor clearColor];
        [webView.webView setOpaque:false];
        webView.webView.scrollView.bounces = false;
        webView.qyParm_isGoingBack = false;
        webView.url = url;
        [self.containerView addSubview:webView];
        
        [webView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.left.right.equalTo(self.containerView);
            make.top.offset(kScaleWidth(50));
        }];
        [self.containerView bringSubviewToFront:self.containerTopImg];
        [self.containerView bringSubviewToFront:self.containerBackBtn];

    }
    return self;
}





@end


