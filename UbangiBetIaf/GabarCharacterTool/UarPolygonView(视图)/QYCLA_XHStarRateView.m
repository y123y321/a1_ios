
#import "QYCLA_XHStarRateView.h"

#define ForegroundStarImage @"pj_Seleted"
#define BackgroundStarImage @"pj_Nomore"

typedef void(^completeBlock)(CGFloat qyParm_currentScore);

@interface QYCLA_XHStarRateView()

@property (nonatomic, strong) UIView *qyParm_foregroundStarView;
@property (nonatomic, strong) UIView *qyParm_backgroundStarView;

@property (nonatomic, assign) NSInteger numberOfStars;
@property (nonatomic,assign)CGFloat qyParm_currentScore;   

@property (nonatomic,strong)completeBlock complete;

@end

@implementation QYCLA_XHStarRateView

- (instancetype)initWithCoder:(NSCoder *)coder {
    if (self == [super initWithCoder:coder]) {
        _numberOfStars = 5;
        _qyParm_rateStyle = WholeStar;
        [self createStarView];
    }
    return self;
}

-(instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        _numberOfStars = 5;
        _qyParm_rateStyle = WholeStar;
        [self createStarView];
    }
    return self;
}

-(instancetype)initWithFrame:(CGRect)frame numberOfStars:(NSInteger)numberOfStars qyParm_rateStyle:(RateStyle)qyParm_rateStyle isAnination:(BOOL)qyParm_isAnimation delegate:(id)delegate{
    if (self = [super initWithFrame:frame]) {
        _numberOfStars = numberOfStars;
        _qyParm_rateStyle = qyParm_rateStyle;
        _qyParm_isAnimation = qyParm_isAnimation;
        _delegate = delegate;
        [self createStarView];
    }
    return self;
}

-(instancetype)initWithFrame:(CGRect)frame finish:(finishBlock)finish{
    if (self = [super initWithFrame:frame]) {
        _numberOfStars = 5;
        _qyParm_rateStyle = WholeStar;
        _complete = ^(CGFloat qyParm_currentScore){
            finish(qyParm_currentScore);
        };
        [self createStarView];
    }
    return self;
}

-(instancetype)initWithFrame:(CGRect)frame numberOfStars:(NSInteger)numberOfStars qyParm_rateStyle:(RateStyle)qyParm_rateStyle isAnination:(BOOL)qyParm_isAnimation finish:(finishBlock)finish{
    if (self = [super initWithFrame:frame]) {
        _numberOfStars = numberOfStars;
        _qyParm_rateStyle = qyParm_rateStyle;
        _qyParm_isAnimation = qyParm_isAnimation;
        _complete = ^(CGFloat qyParm_currentScore){
            finish(qyParm_currentScore);
        };
        [self createStarView];
    }
    return self;
}

-(void)createStarView{
    
    self.qyParm_foregroundStarView = [self createStarViewWithImage:ForegroundStarImage];
    self.qyParm_backgroundStarView = [self createStarViewWithImage:BackgroundStarImage];
    self.qyParm_foregroundStarView.frame = CGRectMake(0, 0, self.bounds.size.width*_qyParm_currentScore/self.numberOfStars, self.bounds.size.height);
    
    [self addSubview:self.qyParm_backgroundStarView];
    [self addSubview:self.qyParm_foregroundStarView];
    
    UITapGestureRecognizer *tapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(userTapRateView:)];
    tapGesture.numberOfTapsRequired = 1;
    [self addGestureRecognizer:tapGesture];

}

- (UIView *)createStarViewWithImage:(NSString *)imageName {
    UIView *view = [[UIView alloc] initWithFrame:self.bounds];
    view.clipsToBounds = YES;
    view.backgroundColor = [UIColor clearColor];
    for (NSInteger i = 0; i < self.numberOfStars; i ++)
    {
        UIImageView *imageView = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:imageName]];
        imageView.frame = CGRectMake(i * self.bounds.size.width / self.numberOfStars, 0, self.bounds.size.width / self.numberOfStars, self.bounds.size.height);
        imageView.contentMode = UIViewContentModeScaleAspectFit;
        [view addSubview:imageView];
    }
    return view;
}

- (void)userTapRateView:(UITapGestureRecognizer *)gesture {
    CGPoint tapPoint = [gesture locationInView:self];
    CGFloat offset = tapPoint.x;
    CGFloat realStarScore = offset / (self.bounds.size.width / self.numberOfStars);
    switch (_qyParm_rateStyle) {
        case WholeStar:
        {
            self.qyParm_currentScore = ceilf(realStarScore);
            break;
        }
        case HalfStar:
            self.qyParm_currentScore = roundf(realStarScore)>realStarScore ? ceilf(realStarScore):(ceilf(realStarScore)-0.5);
            break;
        case IncompleteStar:
            self.qyParm_currentScore = realStarScore;
            break;
        default:
            break;
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    __weak QYCLA_XHStarRateView *weakSelf = self;
    CGFloat animationTimeInterval = self.qyParm_isAnimation ? 0.2 : 0;
    [UIView animateWithDuration:animationTimeInterval animations:^{
        weakSelf.qyParm_foregroundStarView.frame = CGRectMake(0, 0, weakSelf.bounds.size.width * weakSelf.qyParm_currentScore/self.numberOfStars, weakSelf.bounds.size.height);
    }];
}


-(void)setQyParm_currentScore:(CGFloat)qyParm_currentScore {
    if (_qyParm_currentScore == qyParm_currentScore) {
        return;
    }
    if (qyParm_currentScore < 0) {
        _qyParm_currentScore = 0;
    } else if (qyParm_currentScore > _numberOfStars) {
        _qyParm_currentScore = _numberOfStars;
    } else {
        _qyParm_currentScore = qyParm_currentScore;
    }
    
    if ([self.delegate respondsToSelector:@selector(qyFunc_starRateView:qyParm_currentScore:)]) {
        [self.delegate qyFunc_starRateView:self qyParm_currentScore:_qyParm_currentScore];
    }
    
    if (self.complete) {
        _complete(_qyParm_currentScore);
    }
    
    [self setNeedsLayout];
}

@end
