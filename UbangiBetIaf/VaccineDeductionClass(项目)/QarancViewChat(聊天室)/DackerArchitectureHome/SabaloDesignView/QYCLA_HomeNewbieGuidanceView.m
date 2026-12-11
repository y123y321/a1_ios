



#import "QYCLA_HomeNewbieGuidanceView.h"
#import "AppDelegate.h"
#import "QYCLA_VoiceRoomTool.h"
#import "WHC_AutoLayout.h"






@interface QYCLA_HomeNewbieGuidanceView ()

@property (nonatomic, weak) UIView *qyParm_maskView;

@property(nonatomic, assign) NSInteger index;
@end

@implementation QYCLA_HomeNewbieGuidanceView

+ (instancetype)qyFunc_homeNewbieGuidanceView {
    
    BOOL status = [QYCLA_UserDefaults qyFunc_needHomeGuidance];
    if (!status) {
        return [[self alloc] initBaseWithIndex:0];
    } else {
        return nil;
    }
    
}

+ (instancetype)qyFunc_partyNewbieGuidanceView{
    
    BOOL status = [[NSUserDefaults standardUserDefaults]   boolForKey:kHMD("qyParm_tabbarparty_newbie")];

    if (!status) {
        return [[self alloc] initBaseWithIndex:1];
    } else {
        return nil;
    }
}
+ (instancetype)qyFunc_liveNewbieGuidanceView{
    BOOL status = [[NSUserDefaults standardUserDefaults]   boolForKey:kHMD("qyParm_tabbarlive_newbie")];

    if (!status) {
        return [[self alloc] initBaseWithIndex:2];
    } else {
        return nil;
    }
}



- (instancetype)initBaseWithIndex:(NSInteger)index{
    if (self = [super initWithFrame:[UIScreen mainScreen].bounds]) {
        self.index = index;
        if (index == 0) {
            [QYCLA_UserDefaults qyFunc_storeHomeGuidance:true];
        }else if (index == 1){
            [[NSUserDefaults standardUserDefaults] setBool:true forKey:kHMD("qyParm_tabbarparty_newbie")];

        }else{
            [[NSUserDefaults standardUserDefaults] setBool:true forKey:kHMD("qyParm_tabbarlive_newbie")];

        }
        [[NSUserDefaults standardUserDefaults] synchronize];


        if (index == 0) {
            if (kISTechnician) {
                return self;
            }

            [self jj_setUpView];
        }else if (index == 1){
            [self jj_setUpView2];
        }else{
            [self jj_setUpView3];
        }
        AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
        [delegate.window addSubview:self];
    }
    return self;

}





- (void)jj_setUpView {
    
    UIView *qyParm_maskView = [[UIView alloc] init];
    qyParm_maskView.backgroundColor = kRGBColor(0x000000, 0.5);
    [self addSubview:qyParm_maskView];
    self.qyParm_maskView = qyParm_maskView;
    qyParm_maskView.userInteractionEnabled = true;
    


   
    UIImageView *light = [UIImageView qyFunc_markImageByName:kHMD("guide_top")];

    UIImageView *light2 = [UIImageView qyFunc_markImageByName:kHMD("guide_up")];

    light.size = CGSizeMake(50, 14);
    light2.size = CGSizeMake(50, 14);
    UIImageView *light3 = [UIImageView qyFunc_markImageByName:kHMD("guide_left1")];

    UIImageView *light4 = [UIImageView qyFunc_markImageByName:kHMD("guide_home1")];

    

    
    [self addSubview:light];
    [self addSubview:light2];
    [self addSubview:light3];
    [self addSubview:light4];

    UIButton *qyParm_knowButton = [[UIButton alloc] init];
    [qyParm_knowButton setImage:kIMAGEMake(kHMD("guide_skip")) forState:UIControlStateNormal];


    [qyParm_knowButton addTarget:self action:@selector(qyFunc_tap) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_knowButton];
    qyParm_knowButton.whc_TopSpace(kScaleWidth(60)).whc_RightSpace(30);

    
    CGFloat navigationViewY = kStatusBarHeight;
   if (kStatusBarHeight > 20 && !kIsiPhoneX) {
       navigationViewY = 20;
   }
    
    
    CGRect hostfram = CGRectMake(kScaleWidth(10), kScaleWidth(68)+navigationViewY, kScaleWidth(355), kScaleWidth(320));

    light.center = CGPointMake(CGRectGetCenter(hostfram).x, hostfram.origin.y - light.size.height);
    light2.center = CGPointMake(CGRectGetCenter(hostfram).x, CGRectGetMaxY(hostfram) + light.size.height);
    
    light3.origin = CGPointMake(0, light2.mj_y+20);
    light4.origin = CGPointMake(CGRectGetMaxX(light3.frame)-15, light3.mj_y+35);
    
    CAShapeLayer *qyParm_shapeLayer = [CAShapeLayer layer];
    qyParm_shapeLayer.path = [self backPath:hostfram radius:15].CGPath;
    qyParm_maskView.layer.mask = qyParm_shapeLayer;


    
    MJWeakSelf
    __block NSInteger index = 0;
    [qyParm_maskView addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
        if (index == 0) {
            [weakSelf changeImg:light4 image:kHMD("guide_home2")];

            [weakSelf changeImg:light3 image:kHMD("guide_left2")];

            [qyParm_knowButton setImage:kIMAGEMake(kHMD("guide_know")) forState:UIControlStateNormal];




            [UIView animateWithDuration:0.3 animations:^{
                CGRect chatFram = CGRectMake(kScaleWidth(10), kScaleWidth(368)+kStatusBarHeight, kScaleWidth(355), kScaleWidth(135));
                CAShapeLayer *qyParm_shapeLayer2 = [CAShapeLayer layer];
                qyParm_shapeLayer2.path = [weakSelf backPath:chatFram radius:kScaleWidth(10)].CGPath;
                qyParm_maskView.layer.mask = qyParm_shapeLayer2;
                
                light.center = CGPointMake(CGRectGetCenter(chatFram).x, chatFram.origin.y - light.size.height);
                light2.center = CGPointMake(CGRectGetCenter(chatFram).x, CGRectGetMaxY(chatFram) + light.size.height);
                light3.origin = CGPointMake(0, light.mj_y- 50-light3.height);
                light4.origin = CGPointMake(CGRectGetMaxX(light3.frame)-15, light3.mj_y);
                
                qyParm_knowButton.whc_ClearLayoutAttr();
                qyParm_knowButton.whc_CenterX(0).whc_TopSpaceToView(50, light2).whc_Size(140, 60);

            }];
            index = 1;
            [QYCLA_MGJRouter openURL:kHMD("newbie_Next")];

            

        }else if(index == 1){



            [weakSelf qyFunc_tap];

        }else{
            [weakSelf qyFunc_tap];
        }
    }]];
}


- (void)jj_setUpView2 {
    UIView *qyParm_maskView = [[UIView alloc] init];
    qyParm_maskView.backgroundColor = kRGBColor(0x000000, 0.5);
    [self addSubview:qyParm_maskView];
    self.qyParm_maskView = qyParm_maskView;
    qyParm_maskView.userInteractionEnabled = true;
    

    UIImageView *light = [UIImageView qyFunc_markImageByName:kHMD("guide_top")];

    UIImageView *light2 = [UIImageView qyFunc_markImageByName:kHMD("guide_up")];

    light.size = CGSizeMake(50, 14);
    light2.size = CGSizeMake(50, 14);
    UIImageView *light3 = [UIImageView qyFunc_markImageByName:kHMD("guide_right2")];

    UIImageView *light4 = [UIImageView qyFunc_markImageByName:kHMD("guide_home3")];

    

    
    [self addSubview:light];
    [self addSubview:light2];
    [self addSubview:light3];
    [self addSubview:light4];


    
    CGFloat navigationViewY = kStatusBarHeight;
   if (kStatusBarHeight > 20 && !kIsiPhoneX) {
       navigationViewY = 20;
   }
    
    CGRect hostfram = CGRectMake(kScaleWidth(10), kScaleWidth(44 + 35)+navigationViewY, kScaleWidth(355), kScaleWidth(160));
    
    
    light.center = CGPointMake(CGRectGetCenter(hostfram).x, hostfram.origin.y - light.size.height);
    light2.center = CGPointMake(CGRectGetCenter(hostfram).x, CGRectGetMaxY(hostfram) + light.size.height);
    
    light3.origin = CGPointMake(kWidth - light3.width, CGRectGetMaxY(hostfram) + 50);

    light4.origin = CGPointMake(kScaleWidth(48), light3.mj_y+95);
    
    CAShapeLayer *qyParm_shapeLayer = [CAShapeLayer layer];
    qyParm_shapeLayer.path = [self backPath:hostfram radius:8].CGPath;
    qyParm_maskView.layer.mask = qyParm_shapeLayer;


    
    MJWeakSelf
    [qyParm_maskView addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf qyFunc_tap];
    }]];

}

- (void)jj_setUpView3 {
    UIView *qyParm_maskView = [[UIView alloc] init];
    qyParm_maskView.backgroundColor = kRGBColor(0x000000, 0.5);
    [self addSubview:qyParm_maskView];
    self.qyParm_maskView = qyParm_maskView;
    qyParm_maskView.userInteractionEnabled = true;
    

    UIImageView *light = [UIImageView qyFunc_markImageByName:kHMD("guide_top")];

    UIImageView *light2 = [UIImageView qyFunc_markImageByName:kHMD("guide_up")];

    light.size = CGSizeMake(50, 14);
    light2.size = CGSizeMake(50, 14);
    UIImageView *light3 = [UIImageView qyFunc_markImageByName:kHMD("guide_right2")];

    UIImageView *light4 = [UIImageView qyFunc_markImageByName:kHMD("guide_home4")];

    

    
    [self addSubview:light];
    [self addSubview:light2];
    [self addSubview:light3];
    [self addSubview:light4];


    
    CGFloat navigationViewY = kStatusBarHeight;
   if (kStatusBarHeight > 20 && !kIsiPhoneX) {
       navigationViewY = 20;
   }
    
    CGRect hostfram = CGRectMake(kScaleWidth(10), kScaleWidth(44 + 35)+navigationViewY, kScaleWidth(175), kScaleWidth(200));
    
    
    light.center = CGPointMake(CGRectGetCenter(hostfram).x, hostfram.origin.y - light.size.height);
    light2.center = CGPointMake(CGRectGetCenter(hostfram).x, CGRectGetMaxY(hostfram) + light.size.height);
    
    light3.origin = CGPointMake(kWidth - light3.width, CGRectGetMaxY(hostfram) + 50);

    light4.origin = CGPointMake(kScaleWidth(48), light3.mj_y+95);
    
    CAShapeLayer *qyParm_shapeLayer = [CAShapeLayer layer];
    qyParm_shapeLayer.path = [self backPath:hostfram radius:8].CGPath;
    qyParm_maskView.layer.mask = qyParm_shapeLayer;


    
    MJWeakSelf
    [qyParm_maskView addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf qyFunc_tap];
    }]];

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



- (void)qyFunc_tap{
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

