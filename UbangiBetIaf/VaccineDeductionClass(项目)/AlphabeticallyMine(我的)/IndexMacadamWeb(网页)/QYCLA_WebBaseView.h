
#import <UIKit/UIKit.h>
#import <WebKit/WebKit.h>
#import "GameModel.h"

NS_ASSUME_NONNULL_BEGIN



@interface QYCLA_WebBaseView : UIView<WKNavigationDelegate, WKUIDelegate>

@property (nonatomic, assign) BOOL qyParm_isGoingBack;
@property (nonatomic, copy) NSString *url;
@property (nonatomic, weak) WKWebView *webView;

@property (nonatomic, copy) void(^qyParm_backUrl)(void);

@property (nonatomic, copy) void(^qyParm_didFinishNavigation)(WKWebView *webView, WKNavigation *navigation);


- (void)qyFunc_removeWebCache;

- (instancetype)initWithFrame:(CGRect)frame roomId:(NSString *)roomId gameModel:(GameModel *)gameModel;

@end

NS_ASSUME_NONNULL_END
