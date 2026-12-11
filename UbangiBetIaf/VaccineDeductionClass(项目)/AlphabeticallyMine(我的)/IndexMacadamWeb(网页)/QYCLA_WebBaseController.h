typedef NS_ENUM(NSInteger, YZEWebTargetCategory) {
    YZEWebActivity,
    
    YZEWebCarousel,
    
    YZEWebStartAd
};

#import <UIKit/UIKit.h>
#import "QYCLA_WebBaseView.h"
NS_ASSUME_NONNULL_BEGIN
@interface QYCLA_WebBaseController : UIViewController
@property (nonatomic, strong) QYCLA_WebBaseView *webView;
@property (nonatomic, copy) NSString *url;
@property (nonatomic, copy) NSString *htmlString;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) UIButton *qyParm_backButton;
@property (nonatomic, copy) NSString *qyParm_share_flg;
@property (nonatomic, copy) NSString *qyParm_infoId;


@property (nonatomic, copy) void(^qyParm_backUrl)(void);

@property (nonatomic, assign) YZEWebTargetCategory category;

@property (nonatomic, assign) BOOL qyParm_isBack;
@end

NS_ASSUME_NONNULL_END
