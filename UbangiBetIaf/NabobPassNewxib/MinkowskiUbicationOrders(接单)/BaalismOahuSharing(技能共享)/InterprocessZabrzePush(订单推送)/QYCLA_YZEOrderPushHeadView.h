
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_YZEOrderPushHeadView : UIView

- (void)setViewData:(NSDictionary *)data;

@property (nonatomic, assign) BOOL qyParm_canShow;

- (instancetype)initWithFrame2:(CGRect)frame ;

- (void)setViewData2:(NSDictionary *)data;

@property(nonatomic, copy) void (^canshowBlock)(BOOL);


- (instancetype)initWithFrame3:(CGRect)frame;
- (void)setViewData3:(NSDictionary *)data;


- (instancetype)initWithFrame4:(CGRect)frame;
- (void)setViewData4:(NSDictionary *)data;

@end

NS_ASSUME_NONNULL_END
