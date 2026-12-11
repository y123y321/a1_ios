
#import "QYCLA_XZRecordSusheaderView.h"

@interface QYCLA_XZRecordSusheaderView ()

@property (strong, nonatomic) UIImageView *qyParm_handleImg;
@property (strong, nonatomic) UIImageView *qyParm_cdImgView;

@property (strong, nonatomic) UILabel *qyParm_infoLabel;

@property (strong, nonatomic) NSMutableArray<UIImageView *> *qyParm_musicImgArr;

@end

@implementation QYCLA_XZRecordSusheaderView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    UIImageView *qyParm_cdImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("icon_dish")]];

    [self addSubview:qyParm_cdImgView];
    self.qyParm_cdImgView = qyParm_cdImgView;
    
    [qyParm_cdImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self);
    }];
    
    self.qyParm_handleImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("icon_handle")]];

    [self addSubview:self.qyParm_handleImg];
    self.qyParm_handleImg.layer.anchorPoint = CGPointMake(0, 0);
    [self.qyParm_handleImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_cdImgView.mas_right).offset(-kScaleWidth(44));
        make.top.equalTo(qyParm_cdImgView).offset(-kScaleWidth(80));
    }];
    
    NSArray *imgs = @[kHMD("icon_one_notes"),kHMD("img_notes–two"),kHMD("icon_three_notes")];

    for (int i = 0; i < imgs.count; i++) {
        UIImageView *qyParm_imgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:imgs[i]]];
        [self addSubview:qyParm_imgView];
        [self.qyParm_musicImgArr addObject:qyParm_imgView];
    }
    
    
    [self.qyParm_musicImgArr.firstObject mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.equalTo(self.qyParm_cdImgView);
    }];
    
    [self.qyParm_musicImgArr[1] mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_cdImgView);
        make.left.equalTo(self.qyParm_cdImgView.mas_right).offset(kMargin15);
    }];
    
    [self.qyParm_musicImgArr.lastObject mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_musicImgArr[1].mas_bottom);
        make.right.equalTo(self.qyParm_cdImgView.mas_left).offset(-kMargin20);
    }];
    
    self.qyParm_infoLabel = [[UILabel alloc] init];
    self.qyParm_infoLabel.textColor = [UIColor whiteColor];
    self.qyParm_infoLabel.font = kGlobelMediumFont(17);
    [self addSubview:self.qyParm_infoLabel];
    
    [self.qyParm_infoLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.equalTo(qyParm_cdImgView.mas_bottom).offset(kMargin20);
    }];
}

- (void)setQyParm_songName:(NSString *)qyParm_songName {
    _qyParm_songName = qyParm_songName;
    self.qyParm_infoLabel.text = [NSString stringWithFormat:@"《%@》 录制完成",self.qyParm_songName];
}

- (void)Start {
    [self Spin];
    [self Fluctuating];
    [self move1:true];
}

- (void)stop {
    [self move1:false];
    [self.qyParm_cdImgView.layer removeAnimationForKey:kHMD("fix")];

    [self.qyParm_musicImgArr enumerateObjectsUsingBlock:^(UIImageView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [obj.layer removeAnimationForKey:kHMD("roundView")];

    }];
}

- (void)move1:(BOOL)isMove {
    
    CABasicAnimation* animation = [CABasicAnimation animationWithKeyPath:kHMD("transform.rotation.z")];

    if (!isMove) {
        animation.fromValue = [NSNumber numberWithFloat:M_PI/5.5];
    }
    animation.toValue = [NSNumber numberWithFloat:isMove ? M_PI/5.5 : 0];
    animation.duration = 1.1;  
    animation.repeatCount = 1.0;  
    animation.removedOnCompletion = false;
    animation.fillMode = kCAFillModeForwards;
    [self.qyParm_handleImg.layer addAnimation:animation forKey:kHMD("animation")];

}

- (void)Spin {
    CABasicAnimation* rotateAnimation = [CABasicAnimation animationWithKeyPath:kHMD("transform.rotation")];

    rotateAnimation.fromValue = [NSNumber numberWithFloat:0.0];
    rotateAnimation.toValue = [NSNumber numberWithFloat:M_PI * 2];   
    rotateAnimation.duration = 10.0;
    rotateAnimation.repeatCount = MAXFLOAT;
    rotateAnimation.removedOnCompletion = false;
    rotateAnimation.fillMode = kCAFillModeForwards;
    [self.qyParm_cdImgView.layer addAnimation:rotateAnimation forKey:kHMD("fix")];

}

- (void)Fluctuating {
    [self.qyParm_musicImgArr enumerateObjectsUsingBlock:^(UIImageView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        CABasicAnimation *upanddownAnimation = [CABasicAnimation animationWithKeyPath:kHMD("transform.translation.y")];

        upanddownAnimation.removedOnCompletion = NO;
        upanddownAnimation.duration = 2 +(idx == 0 ? 0.5 : 0.3);
        upanddownAnimation.autoreverses = YES;
        upanddownAnimation.repeatCount = MAXFLOAT;
        upanddownAnimation.fromValue = [NSNumber numberWithFloat:0];
        upanddownAnimation.toValue = [NSNumber numberWithFloat:+20];
        [obj.layer addAnimation:upanddownAnimation forKey:kHMD("roundView")];

    }];
}

- (NSMutableArray<UIImageView *> *)qyParm_musicImgArr {
    if (!_qyParm_musicImgArr) {
        _qyParm_musicImgArr = @[].mutableCopy;
    }
    return _qyParm_musicImgArr;
}

@end
