
#import "QYCLA_ZoneVideoContentView.h"
#import "HNZoneModel.h"
@interface QYCLA_ZoneVideoContentView ()


@property (nonatomic, weak) UIButton *qyParm_videoButton;

@end

@implementation QYCLA_ZoneVideoContentView

- (instancetype)init {
    
    if (self = [super init]) {
        self.hidden = YES;
        
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    self.backgroundColor = kBackgroundColor;
    self.contentMode = UIViewContentModeScaleAspectFill;
    self.layer.masksToBounds = YES;
    self.tag = 100;
    self.layer.cornerRadius = kScaleWidth(5);
    self.userInteractionEnabled = YES;
    
    
    UIButton *qyParm_videoButton = [[UIButton alloc] init];
    [qyParm_videoButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("zone_video_play")] forState:UIControlStateNormal];

    qyParm_videoButton.backgroundColor = kRGBColor(0x000000, 0.5);
    [qyParm_videoButton addTarget:self action:@selector(buttonClick) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_videoButton];
    self.qyParm_videoButton = qyParm_videoButton;
    
    
}

- (void)qyFunc_setVideoContentViewDataWithModel:(HNZoneModel *)qyParm_zoneModel {
    
    if (qyParm_zoneModel.zoneType == TTZZoneTypeVideo) {
        
        [self qyFunc_setImageWithUrl:qyParm_zoneModel.short_posts_images];
        
        self.hidden = NO;
        self.qyParm_videoButton.hidden = NO;
        
    } else {
        self.hidden = YES;
        self.qyParm_videoButton.hidden = YES;
    }
    
}


- (void)buttonClick {
    
    if (self.qyParm_touchVideoHandler) {
        self.qyParm_touchVideoHandler();
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    

    self.qyParm_videoButton.frame = self.bounds;
    
}

@end
