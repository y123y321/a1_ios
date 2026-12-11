
#import "QYCLA_ZoneEnterRoomView.h"
#import "QYCLA_AmplitudeView.h"
@interface QYCLA_ZoneEnterRoomView ()

@property (nonatomic, weak) UIImageView *qyParm_backgroundImageView;
@property (nonatomic, weak) QYCLA_AmplitudeView *qyParm_amplitudeView;

@property (nonatomic, weak) UILabel *roomNameLabel;

@end

@implementation QYCLA_ZoneEnterRoomView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    

    
    
    QYCLA_AmplitudeView *qyParm_amplitudeView = [[QYCLA_AmplitudeView alloc] init];
    qyParm_amplitudeView.qyParm_amplitudeSize = CGSizeMake(kScaleWidth(2), kScaleWidth(14));
    qyParm_amplitudeView.qyParm_amplitudeColor = kThemeColor;
    qyParm_amplitudeView.qyParm_amplitudeInstanceWidth = kScaleWidth(5);
    qyParm_amplitudeView.qyParm_amplitudePosition = CGPointMake(0, kScaleWidth(14));
    [self addSubview:qyParm_amplitudeView];

    self.qyParm_amplitudeView = qyParm_amplitudeView;
    [qyParm_amplitudeView qyFunc_showAnimation];
    
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    

    self.qyParm_amplitudeView.frame = self.bounds;
    
    
}


@end
