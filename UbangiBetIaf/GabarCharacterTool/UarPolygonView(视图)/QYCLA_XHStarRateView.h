
#import <UIKit/UIKit.h>
@class QYCLA_XHStarRateView;

typedef void(^finishBlock)(CGFloat qyParm_currentScore);

typedef NS_ENUM(NSInteger, RateStyle)
{
    WholeStar = 0, 
    HalfStar = 1,  
    IncompleteStar = 2  
};

@protocol XHStarRateViewDelegate <NSObject>

-(void)qyFunc_starRateView:(QYCLA_XHStarRateView *)qyFunc_starRateView qyParm_currentScore:(CGFloat)qyParm_currentScore;

@end

@interface QYCLA_XHStarRateView : UIView

@property (nonatomic,assign)BOOL qyParm_isAnimation;       
@property (nonatomic,assign)RateStyle qyParm_rateStyle;    
@property (nonatomic, weak) id<XHStarRateViewDelegate>delegate;


-(instancetype)initWithFrame:(CGRect)frame;
-(instancetype)initWithFrame:(CGRect)frame numberOfStars:(NSInteger)numberOfStars qyParm_rateStyle:(RateStyle)qyParm_rateStyle isAnination:(BOOL)qyParm_isAnimation delegate:(id)delegate;


-(instancetype)initWithFrame:(CGRect)frame finish:(finishBlock)finish;
-(instancetype)initWithFrame:(CGRect)frame numberOfStars:(NSInteger)numberOfStars qyParm_rateStyle:(RateStyle)qyParm_rateStyle isAnination:(BOOL)qyParm_isAnimation finish:(finishBlock)finish;

@end
