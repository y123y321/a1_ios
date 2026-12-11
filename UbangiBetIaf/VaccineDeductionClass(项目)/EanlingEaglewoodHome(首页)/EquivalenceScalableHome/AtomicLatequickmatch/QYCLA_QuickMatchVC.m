
#import "QYCLA_QuickMatchVC.h"
#import "WHC_AutoLayout.h"
#import <SVGAPlayer.h>
#import <SVGAParser.h>

#import "WLocationManage.h"

#import <POP.h>

@interface MatchSuccModel :NSObject
@property (nonatomic , copy) NSString              * user_avatar;
@property (nonatomic , copy) NSString              * success_user_nickname;
@property (nonatomic , copy) NSString              * success_user_id;
@property (nonatomic , copy) NSString              * user_nickname;
@property (nonatomic , copy) NSString              * success_user_avatar;
@property (nonatomic , copy) NSString              * quick_match_id;
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSString              * user_number;
@property (nonatomic , copy) NSString              * success_user_number;

@end
@implementation MatchSuccModel


@end

@interface QYCLA_QuickMatchVC ()<CAAnimationDelegate>
@property(nonatomic, strong) SVGAPlayer *play;
@property(nonatomic, strong) SVGAParser *qyParm_pars;

@property(nonatomic, strong) UILabel *lab1;
@property(nonatomic, strong) UILabel *lab2;

@property(nonatomic, strong) UIButton *qyParm_reBtn;
@property(nonatomic, strong) UIButton *qyParm_cancelBtn;

@property(nonatomic, strong) NSMutableArray *qyParm_placeArray;


@property(nonatomic, strong) UIImageView *qyParm_SucImg;


@property(nonatomic, strong) QYCLA_BUserImageView *qyParm_userImg;

@property(nonatomic, assign) BOOL qyParm_waitStatus;
@property(nonatomic, strong) NSDictionary *qyParm_succData;

@property(nonatomic, strong) UIView *headAnimView;
@property(nonatomic, strong) NSArray *headImgArray;
@end

@implementation QYCLA_QuickMatchVC


- (void)setupHeadView :(UIView*)view {
    [view removeAllSubviews];
    NSArray *poinArr = @[@(CGPointMake(kScaleWidth(22), kScaleWidth(130))),@(CGPointMake(kScaleWidth(104), kScaleWidth(186))),@(CGPointMake(kScaleWidth(248), kScaleWidth(83))),@(CGPointMake(kScaleWidth(320), kScaleWidth(250)))];
    
    for (int i =0; i < poinArr.count; i++) {
        UIImageView *img = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("match_stat_icon"))];

        [view addSubview:img];
        img.size = CGSizeMake(kScaleWidth(32), kScaleWidth(32));
        img.origin = [poinArr[i] CGPointValue];
        
        float f = (float)(arc4random()%15+10) / 10 ;
        
        CAKeyframeAnimation *anim1 = [CAKeyframeAnimation animation];
        anim1.keyPath = kHMD("transform.scale");

        anim1.values = @[@0,@1,@0];
        anim1.duration = f;
        anim1.repeatCount = MAXFLOAT;
        anim1.removedOnCompletion = NO;
        anim1.fillMode = kCAFillModeForwards;
        [img.layer addAnimation:anim1 forKey:kHMD("key1")];

        
        CAKeyframeAnimation *anim12 = [CAKeyframeAnimation animation];
        anim12.keyPath = kHMD("opacity");


        anim12.values = @[@0.3,@1,@0.3];
        anim12.duration = f;
        anim12.repeatCount = MAXFLOAT;
        anim12.removedOnCompletion = NO;
        anim12.fillMode = kCAFillModeForwards;
        [img.layer addAnimation:anim12 forKey:kHMD("key2")];

    }
    
    NSMutableArray *arr1 = [NSMutableArray array];
    for (int i = 0; i <= 20; i++) {
        NSString *str = [NSString stringWithFormat:@"match_ico_%@",@(i)];
        [arr1 addObject:kIMAGEMake(str)];
    }
    self.headImgArray = arr1;
    [self startIconAnim];
}

- (void)startIconAnim {
    NSArray *xArray = @[@(34),@(86),@(207),@(298),@(170)];
    
    if (self.headImgArray.count == 0) {
        return;
    }
    NSMutableArray *arr = [NSMutableArray array];
    while (arr.count < 6) {
        NSInteger index = arc4random()%self.headImgArray.count;
        if (index == 0) {
            index = 1;
        }
        __block BOOL isHav = false;
        [arr enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if ([obj  isEqual:@(index)]) {
                isHav = true;
                *stop = true;
            }
        }];
        if (!isHav) {
            [arr addObject:@(index)];
        }
    }

    
    for (int i = 0; i<5; i++) {
        UIImageView *img = [[UIImageView alloc]initWithImage:self.headImgArray[[arr[i] intValue]]];
        [self.headAnimView addSubview:img];
        img.size = CGSizeMake(kScaleWidth(40), kScaleWidth(40));
        img.origin = CGPointMake(kScaleWidth([xArray[i] intValue]), kScaleWidth(300));
        img.alpha = 0;
        
        POPBasicAnimation *anim2 = [POPBasicAnimation easeInAnimation];
        anim2.property = [POPAnimatableProperty propertyWithName:kPOPLayerOpacity];
        anim2.fromValue = @0;
        anim2.toValue = @1;
        anim2.duration = 1.5;

        POPBasicAnimation *anim = [POPBasicAnimation easeInAnimation];
        anim.property = [POPAnimatableProperty propertyWithName:kPOPLayerPositionY];
        int heig = arc4random()%150+20;
        anim.toValue = @(kScaleWidth(heig)+kNavigationBarHeight);
        anim.duration = 1.5;
        anim.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut];
        CFTimeInterval time = CACurrentMediaTime();
        switch (i) {
            case 0:
                time = CACurrentMediaTime() + 0.8f;
                break;
            case 1:
                time = CACurrentMediaTime() + 0.4f;
                break;
            case 2:
                time = CACurrentMediaTime();
                break;
            case 3:
                time = CACurrentMediaTime() + 0.2f;
                break;
            case 4:
                anim2.name = kHMD("nextAnim");

                time = CACurrentMediaTime() + 1.8f;
                break;
            default:
                break;
        }
        anim.beginTime = time;
        anim2.beginTime = time;
        [img.layer pop_addAnimation:anim forKey:kHMD("transy")];

        [img.layer pop_addAnimation:anim2 forKey:kHMD("alpha1")];

        
        [anim2 setCompletionBlock:^(POPAnimation *anim, BOOL finished) {
            POPBasicAnimation *anim5 = [POPBasicAnimation easeInAnimation];
            anim5.property = [POPAnimatableProperty propertyWithName:kPOPLayerScaleXY];
            anim5.fromValue = [NSValue valueWithCGPoint:CGPointMake(1, 1)];
            anim5.toValue = [NSValue valueWithCGPoint:CGPointMake(0.f, 0.f)];;
            anim5.duration = 1.5;
            [img.layer pop_addAnimation:anim5 forKey:kHMD("alpha0")];

            if (self.headImgArray.count == 0) {
                return;
            }
            UIImageView *im23232g = [[UIImageView alloc]initWithImage:self.headImgArray[0]];
            [self.headAnimView addSubview:im23232g];
            im23232g.size = CGSizeMake(kScaleWidth(40), kScaleWidth(40));
            im23232g.center = img.center;
            
            POPBasicAnimation *anim6 = [POPBasicAnimation easeInAnimation];
            anim6.property = [POPAnimatableProperty propertyWithName:kPOPLayerScaleXY];
            anim6.fromValue = [NSValue valueWithCGPoint:CGPointMake(1, 1)];
            anim6.toValue = [NSValue valueWithCGPoint:CGPointMake(1.4f, 1.4f)];;
            anim6.duration = 1.2;
            [im23232g.layer pop_addAnimation:anim6 forKey:kHMD("transs")];

            POPBasicAnimation *anim7 = [POPBasicAnimation easeInAnimation];
            anim7.property = [POPAnimatableProperty propertyWithName:kPOPLayerOpacity];
            anim7.fromValue = @1;
            anim7.toValue = @0;
            anim7.duration = 1.2;
            [im23232g.layer pop_addAnimation:anim7 forKey:kHMD("apl3")];

            if ([anim.name isEqualToString:kHMD("nextAnim")]) {

                [self startIconAnim];
            }
        }];
    }
}

- (void)animationDidStop:(CAAnimation *)anim finished:(BOOL)flag{
    NSString *animationValue = [anim valueForKey:kHMD("AnimationKey")];

    if([animationValue isEqualToString:kHMD("animation_background")]){

        
    }else if([animationValue isEqualToString:kHMD("animation_opacity")]){

        
    }
}



- (NSString *)voicepp_pointUpLoadPage_id{
    return kHMD("home_match");

}

- (NSMutableArray *)qyParm_placeArray{
    if (!_qyParm_placeArray) {
        _qyParm_placeArray = [@[] mutableCopy];
    }
    return _qyParm_placeArray;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    
    [self initUI];
    
    [self startMatch];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(matchSucc:) name:kHMD("quick_match_success") object:nil];

}

- (void)initUI {
    
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("home_match_bg"))];

    [self.view addSubview:img];
    [img whc_AutoSize:0 top:0 right:0 bottom:0];

    UILabel *lab1 = [UILabel new];
    lab1.textColor = kTitleColor222;
    lab1.font = kGlobelMediumFont(18);
    self.lab1 = lab1;

    UILabel *lab2 = [UILabel new];
    lab2.font = kGlobelRegularFont(12);
    lab2.textColor = kTitleColor999;
    self.lab2 = lab2;

    [self.view addSubview:lab1];
    [self.view addSubview:lab2];
    UIImageView *imgbot = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("match_bottom_bo"))];

    [self.view addSubview:imgbot];
    imgbot.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(152));
    

    UIView *headView = [UIView new];
    self.headAnimView = headView;
    [self.view addSubview:headView];
    headView.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(300));
    
    SVGAPlayer *qyParm_amplitudeView = [[SVGAPlayer alloc]initWithFrame:CGRectZero];
    [self.view addSubview:qyParm_amplitudeView];
    SVGAParser *qyParm_parser = [[SVGAParser alloc] init];
    
    self.play = qyParm_amplitudeView;
    self.qyParm_pars = qyParm_parser;
        
    
    lab1.whc_TopSpace(kNavigationBarHeight + kScaleWidth(310)).whc_CenterX(0);
    lab2.whc_TopSpaceToView(6, lab1).whc_CenterX(0);
    
    
    qyParm_amplitudeView.whc_Size(kScaleWidth(160), kScaleWidth(160)).whc_CenterX(0).whc_BottomSpaceToView(kScaleWidth(40), imgbot);

    
    UIImageView *imgBot32 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("match_suc_bot"))];

    [self.view addSubview:imgBot32];
    self.qyParm_SucImg = imgBot32;
    imgBot32.whc_SizeEqualView(qyParm_amplitudeView).whc_CenterToView(CGPointZero, qyParm_amplitudeView);
    imgBot32.hidden = true;
    
    UIButton *but = [UIButton new];
    [but setImage:kIMAGEMake(kHMD("navigationbar_close")) forState:UIControlStateNormal];

    [self.view addSubview:but];
    [but setEnlargeEdgeWithTop:30 right:30 bottom:30 left:30];
    MJWeakSelf
    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        weakSelf.headImgArray = @[];
        [WLocationManage stop];
        [NSObject cancelPreviousPerformRequestsWithTarget:weakSelf];
        kRemove_Observer(weakSelf);
        [weakSelf dismissViewControllerAnimated:true completion:nil];
    }];
    self.qyParm_cancelBtn = but;
    
    UIButton *but2 = [UIButton new];
    [but2 setTitle:@"重试" forState:UIControlStateNormal];
    [but2.titleLabel setFont:kRegularF14];
    [but2 setBackgroundColor:kThemeColor];
    [but2 setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [self.view addSubview:but2];
    [but2 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf startMatch];
    }];
    kCornerViewBorderRadius(but2, 20, 0, [UIColor whiteColor]);
    self.qyParm_reBtn = but2;

    but.whc_RightSpace(20).whc_TopSpace(kStatusBarHeight+20);

    but2.whc_Size(100, 40).whc_TopSpaceToView(50, lab2).whc_CenterX(0);
    
    QYCLA_BUserImageView *img2 = [QYCLA_BUserImageView new];
    img2.contentMode = UIViewContentModeScaleAspectFill;

    [self.view addSubview:img2];
    self.qyParm_userImg = img2;
    img2.whc_Size(kScaleWidth(108), kScaleWidth(108)).whc_BottomSpaceToView(-kScaleWidth(28), lab1).whc_CenterX(0);
    kCornerViewBorderRadius(img2, kScaleWidth(108/2), 1, [UIColor blackColor]);
    img2.alpha = 0;
}

- (void)startMatch {
    [self setupHeadView:self.headAnimView];
    self.play.hidden = false;
    self.qyParm_SucImg.hidden = true;
    self.qyParm_reBtn.hidden = true;

    self.lab1.text = @"匹配中";
    self.lab2.text = @"正在为你寻找合拍的好友，请耐心等候哦~";
    
    MJWeakSelf
    [self.qyParm_pars parseWithURL:[NSURL URLWithString:qyParm_MCOSVGA1] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {

        weakSelf.play.videoItem = videoItem;
        [weakSelf.play startAnimation];
    } failureBlock:^(NSError * _Nonnull error) {
    }];

    if (weakSelf.qyParm_placeArray.count == 0) {
        [WLocationManage getMoLocationWithSuccess:^(double qyParm_lat, double lng) {
            if (weakSelf.qyParm_placeArray.count == 0) {
                [weakSelf setLocation:qyParm_lat Longitude:lng];
            }
            if (weakSelf.qyParm_placeArray.count > 0) {
                [weakSelf updateLocation];
                [WLocationManage stop];
            }
        } Failure:^(NSError *error) {
            [weakSelf matchLocation];
        }];
    }else{
        [self matchLocation];
    }
}

- (void)updateLocation {
    NSDictionary *par = @{kHMD("province"):self.qyParm_placeArray[0],

                          @"city":self.qyParm_placeArray[1],
                          @"zone":self.qyParm_placeArray[2]
    };
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/updateUserLocation") pamameters:par qySucHandler:^(id  _Nonnull responseObject) {

        [weakSelf matchLocation];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


- (void)matchLocation {
    NSDictionary *par = @{};
    if (self.qyParm_placeArray.count > 0) {
        par = @{kHMD("province"):self.qyParm_placeArray[0],

                @"city":self.qyParm_placeArray[1],
                @"zone":self.qyParm_placeArray[2]
        };
    }
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/quickMatch") pamameters:par qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *dic = responseObject[@"d"];



        NSNumber * min = [dic objectForKey:kHMD("min_wait_seconds")];

        NSNumber * max = [dic objectForKey:kHMD("max_wait_seconds")];

        [weakSelf performSelector:@selector(showSucc) withObject:nil afterDelay:min.integerValue];
        [weakSelf performSelector:@selector(showFailure) withObject:nil afterDelay:max.integerValue];
    }otherCodeHandler:^(id  _Nonnull responseObject) {
        [weakSelf dismissViewControllerAnimated:true completion:^{
        }];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [weakSelf dismissViewControllerAnimated:true completion:^{
        }];
    } qyParm_endRefresh:^{
    } showLoading:false];
}


- (void)showSucc {
    self.qyParm_waitStatus = true;
    [self showSuccData];
}

- (void)matchSucc:(NSNotification *)noti {
    
    NSDictionary *d = noti.object;
    self.qyParm_succData = d;
    [self showSuccData];
}


- (void)showSuccData {
    MJWeakSelf

    if (self.qyParm_waitStatus) {
        if (self.qyParm_succData) {
            [NSObject cancelPreviousPerformRequestsWithTarget:self];
            
            [self.headAnimView removeAllSubviews];
            self.headImgArray = @[];
            [self.play stopAnimation];
            self.play.hidden = true;
            self.qyParm_SucImg.hidden = false;
            self.qyParm_SucImg.image = kIMAGEMake(kHMD("match_suc_bot"));

            self.qyParm_SucImg.whc_CenterToView(CGPointZero, self.play);
            MatchSuccModel *model = [MatchSuccModel yy_modelWithDictionary:self.qyParm_succData];
            [self.qyParm_userImg qyFunc_setImageWithUrl:model.success_user_avatar];
            [UIView animateWithDuration:0.9 animations:^{
                self.lab1.text = model.success_user_nickname;
                self.lab2.text = @"匹配成功，快去找ta聊天吧~";
                self.qyParm_cancelBtn.hidden = true;
                self.qyParm_userImg.alpha = 1;
            }completion:^(BOOL finished) {
                [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/confirmQuickMatch") pamameters:@{kHMD("match_id"):model.quick_match_id} qySucHandler:^(id  _Nonnull responseObject) {

                    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                        [self dismissViewControllerAnimated:true completion:^{
                            [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:model.success_user_id];
                        }];
                    });
                } qyFiaHandler:^(NSError * _Nonnull error) {
                    self.qyParm_cancelBtn.hidden = false;
                }];
            }];
        }
    }
}

- (void)showFailure {
    
    self.qyParm_reBtn.hidden = false;
    self.lab1.text = @"匹配失败T_T";
    self.lab2.text = @"匹配失败啦，晚点再来吧~";
    [self.headAnimView removeAllSubviews];
    self.headImgArray = @[];
    [self.play stopAnimation];
    self.play.hidden = true;
    self.qyParm_SucImg.hidden = false;
    self.qyParm_SucImg.image = kIMAGEMake(kHMD("match_fail_bot"));

    self.qyParm_SucImg.whc_CenterX(0).whc_CenterYToView(-kScaleWidth(30), self.qyParm_userImg);
    MJWeakSelf
}


- (void)setLocation:(double)Latitude Longitude:(double)Longitude {
    
    
    CLLocation* location = [[CLLocation alloc] initWithLatitude:Latitude longitude:Longitude];
    
    
    CLGeocoder *geocoder = [[CLGeocoder alloc]init];
    
    MJWeakSelf
    [geocoder reverseGeocodeLocation:location completionHandler:^(NSArray<CLPlacemark *> * _Nullable placemarks, NSError * _Nullable error) {
        
        for(CLPlacemark*placemark in placemarks) {
            
            kLog(@"位置:%@", placemark.name);
            
            kLog(@"街道:%@", placemark.thoroughfare);
            
            kLog(@"子街道:%@", placemark.subThoroughfare);
            
            kLog(@"行政区:%@", placemark.administrativeArea);

            kLog(@"市:%@", placemark.locality);
            
            kLog(@"区\\县:%@", placemark.subLocality);
            
            
            kLog(@"国家:%@", placemark.country);
            
            [weakSelf.qyParm_placeArray removeAllObjects];
            [weakSelf.qyParm_placeArray addObject:placemark.administrativeArea];
            [weakSelf.qyParm_placeArray addObject:placemark.locality];
            [weakSelf.qyParm_placeArray addObject:placemark.subLocality];
        }
    }];

}





@end
