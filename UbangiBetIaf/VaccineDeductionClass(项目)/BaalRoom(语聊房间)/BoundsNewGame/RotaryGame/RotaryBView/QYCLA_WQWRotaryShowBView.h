
#import <UIKit/UIKit.h>
#import "WHC_AutoLayout.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWRotaryShowBView : UIView
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIImageView *containerTopImg;
- (void)qyFunc_hideView ;

@property (nonatomic, weak) UILabel *containerLeftLab;
@property (nonatomic, weak) UIImageView *cotCoinImg;
@property (nonatomic, weak) UIButton *buyBtn;
@property (nonatomic, weak) UILabel *cotCoinLab;

@property(nonatomic, weak) UILabel *qyParm_countLab;


@property(nonatomic, assign) NSInteger cin;
@property(nonatomic, copy) NSString *singePic;


@property(nonatomic, copy) void (^clickExc)(NSString *count);

@end

NS_ASSUME_NONNULL_END
