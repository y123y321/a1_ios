
#import <UIKit/UIKit.h>
#import "QYCLA_ZFLoadingView.h"

@interface QYCLA_ZFSpeedLoadingView : UIView

@property (nonatomic, strong) QYCLA_ZFLoadingView *loadingView;

@property (nonatomic, strong) UILabel *qyParm_speedTextLabel;




- (void)startAnimating;




- (void)stopAnimating;

@end
