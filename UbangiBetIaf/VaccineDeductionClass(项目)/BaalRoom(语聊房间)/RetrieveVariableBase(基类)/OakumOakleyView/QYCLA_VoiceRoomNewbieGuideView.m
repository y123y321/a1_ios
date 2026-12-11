
#import "QYCLA_VoiceRoomNewbieGuideView.h"
#import "QYCLA_VoiceRoomBaseController.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_VoiceRoomNewbieGuideView ()
@property (nonatomic, weak) UIView *qyParm_maskView;
@property (nonatomic, weak) UIButton *qyParm_knowButton;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@end
@implementation QYCLA_VoiceRoomNewbieGuideView

- (instancetype)initWithFrame:(CGRect)frame qyParm_baseModel:(nonnull QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    if (self = [super initWithFrame:frame]) {
        
        BOOL qyParm_do_not_need_newbie_guide = [[NSUserDefaults standardUserDefaults] boolForKey:DO_NOT_NEED_NEWBIE_GUIDE];
        
        if (qyParm_do_not_need_newbie_guide) {
            return nil;
        }
        
        QYCLA_VoiceRoomBaseController *vc = (QYCLA_VoiceRoomBaseController *)[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];

        
        UIView *qyParm_maskView = [[UIView alloc] init];
        qyParm_maskView.backgroundColor = kRGBColor(0x000000, 0.5);
        [self addSubview:qyParm_maskView];
        self.qyParm_maskView = qyParm_maskView;
        qyParm_maskView.userInteractionEnabled = true;
        
 

       
        UIImageView *light = [UIImageView qyFunc_markImageByName:kHMD("guide_top")];

        UIImageView *light2 = [UIImageView qyFunc_markImageByName:kHMD("guide_up")];


        UIImageView *light3 = [UIImageView qyFunc_markImageByName:kHMD("guide_left1")];

        UIImageView *light4 = [UIImageView qyFunc_markImageByName:kHMD("guide_host1")];

        

        
        [self addSubview:light];
        [self addSubview:light2];
        [self addSubview:light3];
        [self addSubview:light4];

        
        
        CGFloat navigationViewY = kStatusBarHeight;
       if (kStatusBarHeight > 20 && !kIsiPhoneX) {
           navigationViewY = 20;
       }
        
        CGRect hostfram = [vc qyFunc_getHostSeatFrame];
        hostfram.origin.y += navigationViewY;
        hostfram.origin.y += kScaleWidth(40);
        
        
        light.center = CGPointMake(CGRectGetCenter(hostfram).x, hostfram.origin.y - light.size.height);
        light2.center = CGPointMake(CGRectGetCenter(hostfram).x, CGRectGetMaxY(hostfram) + light.size.height);
        
        light3.origin = CGPointMake(0, light2.mj_y+40);
        light4.origin = CGPointMake(CGRectGetMaxX(light3.frame)-15, CGRectGetMaxY(light3.frame)-30);
        
        CAShapeLayer *qyParm_shapeLayer = [CAShapeLayer layer];
        qyParm_shapeLayer.path = [self backPath:hostfram radius:hostfram.size.width/2].CGPath;
        qyParm_maskView.layer.mask = qyParm_shapeLayer;

        MJWeakSelf
        __block NSInteger index = 0;
        [qyParm_maskView addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
            if (index == 0) {
                [weakSelf changeImg:light4 image:kHMD("guide_host2")];

                [weakSelf changeImg:light3 image:kHMD("guide_right1")];

                [weakSelf changeImg:light2 image:kHMD("guide_line_r1")];

                
                [UIView animateWithDuration:0.3 animations:^{
                    CGRect chatFram = CGRectMake(kScaleWidth(13), kHeight - kScaleWidth(49) - kSafeAreaBottomHeight, kScaleWidth(66), kScaleWidth(34));
                    CAShapeLayer *qyParm_shapeLayer2 = [CAShapeLayer layer];
                    qyParm_shapeLayer2.path = [weakSelf backPath:chatFram radius:kScaleWidth(17)].CGPath;
                    qyParm_maskView.layer.mask = qyParm_shapeLayer2;

                    light2.origin = CGPointMake(kScaleWidth(80), chatFram.origin.y - kScaleWidth(30)-light2.height);
                    light4.origin = CGPointMake(kScaleWidth(60), light2.origin.y - kScaleWidth(58)-light4.height);
                    light3.origin = CGPointMake(kWidth - light3.width, light2.origin.y -light3.height);
                    light.center = CGPointMake(CGRectGetCenter(chatFram).x, chatFram.origin.y - light.size.height);
                }];

                index = 1;
            }else if(index == 1){
                index = 2;

                [weakSelf changeImg:light4 image:kHMD("guide_host3")];

                [weakSelf changeImg:light3 image:kHMD("guide_left2")];

                [weakSelf changeImg:light2 image:kHMD("guide_line_l1")];

                
                [UIView animateWithDuration:0.3 animations:^{
                    CGRect chatFram = CGRectMake(kWidth -  kScaleWidth(10 + 40), kHeight - kScaleWidth(52) - kSafeAreaBottomHeight, kScaleWidth(40), kScaleWidth(40));
                    CAShapeLayer *qyParm_shapeLayer2 = [CAShapeLayer layer];
                    qyParm_shapeLayer2.path = [weakSelf backPath:chatFram radius:kScaleWidth(20)].CGPath;
                    qyParm_maskView.layer.mask = qyParm_shapeLayer2;
                    

                    light2.origin = CGPointMake(kScaleWidth(190), chatFram.origin.y - kScaleWidth(30)-light2.height);
                    light4.origin = CGPointMake(kScaleWidth(135), light2.origin.y - kScaleWidth(90)-light4.height);
                    light3.origin = CGPointMake(0, light2.origin.y -light3.height);
                    light.center = CGPointMake(CGRectGetCenter(chatFram).x, chatFram.origin.y - light.size.height);
                }];

            }else{
                [weakSelf qyFunc_tap];
            }
        }]];

        



        
        
  
        
        UIButton *qyParm_knowButton = [[UIButton alloc] init];
        [qyParm_knowButton setImage:kIMAGEMake(kHMD("guide_skip")) forState:UIControlStateNormal];


        [qyParm_knowButton addTarget:self action:@selector(qyFunc_tap) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:qyParm_knowButton];
        self.qyParm_knowButton = qyParm_knowButton;
        qyParm_knowButton.whc_RightSpace(20).whc_TopSpace(kScaleWidth(60));

    }
    return self;
}



- (UIBezierPath *)backPath:(CGRect)frame radius:(CGFloat)cornerRadius{
    UIBezierPath *basePath = [UIBezierPath bezierPathWithRoundedRect:self.bounds cornerRadius:0];

    UIBezierPath *announceImageViewPath = [[UIBezierPath bezierPathWithRoundedRect:frame cornerRadius:cornerRadius] bezierPathByReversingPath];
    [basePath appendPath:announceImageViewPath];
    return basePath;
}

- (void)changeImg:(UIImageView *)img image:(NSString *)imgName {
    [UIView transitionWithView:img duration:0.3 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{
        UIImage *im2 = kIMAGEMake(imgName);
        img.image = im2;
        img.size = im2.size;
    } completion:nil];
}


- (void)qyFunc_tap {
    [[NSUserDefaults standardUserDefaults] setBool:YES forKey:DO_NOT_NEED_NEWBIE_GUIDE];
    
    [QYCLA_MGJRouter openURL:qyParm_MCORoomNewUserGiftCardRouter withUserInfo:nil completion:nil];
    
    MJWeakSelf
    [UIView animateWithDuration:0.2 animations:^{
        weakSelf.alpha = 0;
    } completion:^(BOOL finished) {
        [weakSelf removeFromSuperview];
    }];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_maskView.frame = self.bounds;
}

@end
