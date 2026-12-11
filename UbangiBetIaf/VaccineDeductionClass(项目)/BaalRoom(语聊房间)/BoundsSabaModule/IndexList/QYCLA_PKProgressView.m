
#import "QYCLA_PKProgressView.h"
#import "QYCLA_SVGPas.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_PKProgressView ()

@property (strong, nonatomic) UIImageView *leftView;
@property (strong, nonatomic) UIImageView *rightView;

@property (strong, nonatomic) UILabel *qyParm_leftLab;
@property (strong, nonatomic) UILabel *qyParm_rightLab;


@property (nonatomic, strong) SVGAPlayer *player;

@property(nonatomic, strong) UIImage *qyParm_leftImg;
@property(nonatomic, strong) UIImage *qyParm_rightImg;
@end

@implementation QYCLA_PKProgressView

- (instancetype)init {
    if (self == [super init]) {
        _qyParm_leftValue = 0;
        _qyParm_rightValue = 0;
        [self initUI];
        
        
    }
    return self;
}


- (void)initUI {
    UIView *contView = [UIView new];
    [self addSubview:contView];
    [contView whc_AutoSize:0 top:0 right:0 bottom:0];

    _leftView = [[UIImageView alloc] init];
    _leftView.contentMode = UIViewContentModeLeft;
    _leftView.layer.masksToBounds = YES;
    [contView addSubview:_leftView];
    
    _leftView.whc_TopSpace(0).whc_LeftSpace(0).whc_BottomSpace(0).whc_WidthEqualViewRatio(self, 0.5);
    
    _rightView = [[UIImageView alloc] init];
    _rightView.contentMode = UIViewContentModeRight;
    _rightView.layer.masksToBounds = YES;
    [contView addSubview:_rightView];

    _rightView.whc_TopSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_LeftSpaceToView(0, _leftView);
    
    _qyParm_leftLab = [UILabel new];
    _qyParm_leftLab.text = @"0";



    _qyParm_leftLab.textColor = [[UIColor whiteColor] colorWithAlphaComponent:0.8];
    _qyParm_leftLab.font = kGlobelRegularFont(12);
    _qyParm_leftLab.textAlignment = NSTextAlignmentLeft;
    [contView addSubview:_qyParm_leftLab];
    
    [_qyParm_leftLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(_leftView);
        make.left.offset(self.islive ? kScaleWidth(10) : kScaleWidth(34.5));
    }];
    
    _qyParm_rightLab = [UILabel new];
    _qyParm_rightLab.text = @"0";



    _qyParm_rightLab.textColor = [[UIColor whiteColor]colorWithAlphaComponent:0.8];
    _qyParm_rightLab.font = kGlobelRegularFont(12);
    _qyParm_rightLab.textAlignment = NSTextAlignmentRight;
    [contView addSubview:_qyParm_rightLab];
    
    [_qyParm_rightLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(_rightView);
        make.right.offset(self.islive ? -kScaleWidth(10) : -kScaleWidth(34.5));
    }];
    
    
    [self addSubview:self.player];
    self.player.whc_Size(kScaleWidth(120), kScaleWidth(54)).whc_CenterY(0).whc_RightSpaceEqualViewOffset(_leftView,-kScaleWidth(120/2));
    
    
    MJWeakSelf
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.05 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        kCornerViewBorderRadius(contView, weakSelf.height/2, 0, [UIColor clearColor]);
        
        CGFloat cor = weakSelf.leftView.height/2;
        //        weakSelf.qyParm_leftImg = [UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        //            graColor.fromColor = kColor(0xFF7FC1);
        //            graColor.toColor = kColor(0xFF488D);
        //            graColor.type = QQGradualChangeTypeUpToDown;
        //        } size:CGSizeMake(weakSelf.leftView.width, weakSelf.leftView.height) cornerRadius:QQRadiusZero];
        weakSelf.qyParm_leftImg = [UIImage imageNamed:@"pk_progress_bg_left"];
        [weakSelf.leftView setImage:weakSelf.qyParm_leftImg];
        
//        weakSelf.qyParm_rightImg = [UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
//            graColor.fromColor = kColor(0x66DBFD);
//            graColor.toColor = kColor(0x20AFFF);
//            graColor.type = QQGradualChangeTypeUpToDown;
//        } size:CGSizeMake(weakSelf.rightView.width, weakSelf.leftView.height) cornerRadius:QQRadiusZero];
        weakSelf.qyParm_rightImg = [UIImage imageNamed:@"pk_progress_bg_right"];
        [weakSelf.rightView setImage:weakSelf.qyParm_rightImg];

        
        if (!self.islive) {
            [KKPSVG parseUrl:qyParm_MCOSVGA15 completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                if (videoItem != nil) {
                    weakSelf.player.videoItem = videoItem;
                    [weakSelf.player startAnimation];
                }
            }];
        }else{
            [self playCentSvga:0];
        }
    });
}


- (void)playCentSvga:(NSInteger)index {
    NSString *str = @"pk_in";
    if (index == 1) {
        str = @"pk_right";
    }else if (index == 2){
        str = @"pk_left";
    }
    MJWeakSelf
    [KKPSVG playByName2:str completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        if (videoItem != nil) {
            weakSelf.player.videoItem = videoItem;
            [weakSelf.player startAnimation];
        }
    }];
}

- (void)changeLoseByRoomType:(XZPKRoomType)roomtype{
    UIImageView *img = roomtype == XZPKRoomTypeLeft?self.leftView :self.rightView;
    CGFloat cor = img.height/2;
    UIImage *image = [UIImage imageNamed:@"pk_progress_bg_lose"];
    if(roomtype == XZPKRoomTypeLeft){
        image = [UIImage imageWithCGImage:image.CGImage
                                        scale:image.scale
                                  orientation:UIImageOrientationUpMirrored];
    }
    [img setImage:image];
//    [img setImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
//        graColor.fromColor = roomtype == XZPKRoomTypeLeft? kColor(0x8C8C8C):kColor(0xC7C7C7);
//        graColor.toColor = roomtype == XZPKRoomTypeLeft? kColor(0xC7C7C7):kColor(0x8C8C8C);
//        graColor.type = QQGradualChangeTypeLeftToRight;
//    } size:CGSizeMake(img.width, img.height) cornerRadius:QQRadiusZero]];
}

- (void)layoutSubviews {
    [super layoutSubviews];
}

- (void)updatePKRoomType:(XZPKRoomType)qyParm_roomType value:(float)value {
    value = value == 0 ? 0.5 : value;
    if (qyParm_roomType == XZPKRoomTypeLeft) {
        _qyParm_leftValue = value;
    } else {
        _qyParm_rightValue = value;
    }
    
    float qyParm_leftnewValue = _qyParm_leftValue;
    float qyParm_rightnewValue = _qyParm_rightValue;
    if (qyParm_leftnewValue < 0 && qyParm_rightnewValue < 0) {
        qyParm_leftnewValue = fabs(_qyParm_rightValue);
        qyParm_rightnewValue = fabs(_qyParm_leftValue);
    } else if (qyParm_leftnewValue < 0 && qyParm_rightnewValue >= 0) {
        qyParm_leftnewValue = 0;
        qyParm_rightnewValue = _qyParm_rightValue;
    } else if (qyParm_rightnewValue < 0 && qyParm_leftnewValue >= 0) {
        qyParm_rightnewValue = 0;
        qyParm_leftnewValue = _qyParm_leftValue;
    }
    
    if (self.islive) {
        if (qyParm_leftnewValue == qyParm_rightnewValue) {
            [self playCentSvga:0];
        }else if (qyParm_leftnewValue > qyParm_rightnewValue){
            [self playCentSvga:1];
        }else if (qyParm_leftnewValue < qyParm_rightnewValue){
            [self playCentSvga:2];
        }
    }
    
    float qyParm_countNum = qyParm_leftnewValue + qyParm_rightnewValue;
    qyParm_leftnewValue = qyParm_leftnewValue / qyParm_countNum * self.width;
    qyParm_rightnewValue = qyParm_rightnewValue / qyParm_countNum * self.width;
    
    if(isnan(qyParm_leftnewValue) || isinf(qyParm_leftnewValue)) qyParm_leftnewValue = 0.5;
    if(isnan(qyParm_rightnewValue) || isinf(qyParm_rightnewValue)) qyParm_rightnewValue = 0.5;
    
    CGFloat minsapce = kScaleWidth(50);
    if ((self.width - qyParm_leftnewValue) < minsapce) {
        qyParm_leftnewValue = self.width - minsapce;
        qyParm_rightnewValue = minsapce;
    } else if ((self.width - qyParm_rightnewValue) < minsapce) {
        qyParm_rightnewValue = self.width - minsapce;
        qyParm_leftnewValue = minsapce;
    }
    
    
    self.qyParm_leftLab.text = [NSString stringWithFormat:@"%d",(int)_qyParm_leftValue];



    self.qyParm_rightLab.text = [NSString stringWithFormat:@"%d",(int)_qyParm_rightValue];



    
    if ((int)_qyParm_leftValue == 0 && (int)_qyParm_rightValue == 0) {
        [self.leftView setImage:self.qyParm_leftImg];
        [self.rightView setImage:self.qyParm_rightImg];
    }

    
    [UIView animateWithDuration:0.1 animations:^{
        self.leftView.whc_Width(qyParm_leftnewValue);
        
        [self layoutIfNeeded];
    }];
    
  
}




- (SVGAPlayer *)player {
    if (!_player) {
        
        float w = kScaleWidth(40);
        float h = self.height+20;
        float x = (self.width - w) * 0.5;
        float y = -5;
        _player = [[SVGAPlayer alloc]initWithFrame:CGRectMake(x, y, w, h)];
        _player.contentMode = UIViewContentModeScaleAspectFit;
    }
    return _player;
}


- (void)hidde {
    _player.hidden = true;
    _qyParm_leftLab.hidden = true;
    _qyParm_rightLab.hidden = true;
}

@end
