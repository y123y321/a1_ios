
#import "WSkillHome3MainVC.h"
#import "QYCLA_Home3VC.h"
#import "WSkillBossListVC.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_WQWHomeRecomdVC.h"

@interface WSkillHome3MainVC ()<CAAnimationDelegate>
@property(nonatomic, strong) QYCLA_Home3VC *homeVC1;
@property(nonatomic, strong) WSkillBossListVC *homeVC2;

@property(nonatomic, assign) BOOL showSkill;
@property(nonatomic, strong) UIView *showView;


@property(nonatomic, strong) QYCLA_WQWHomeRecomdVC *ttprcomdVc;

@end

@implementation WSkillHome3MainVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    
    QYCLA_Home3VC *vc = [QYCLA_Home3VC new];
    self.homeVC1 = vc;
    vc.view.backgroundColor = kWhiteColor;

    [self addChildViewController:vc];
    [self.view addSubview:vc.view];

    return;;
    QYCLA_UserModel *user = [QYCLA_UserDefaults qyFunc_getUserModel];
    if ([user.technician_user_status isEqualToString:@"Y"]) {


        UIView *toView;
        WSkillBossListVC *vc2 = [WSkillBossListVC new];
        vc2.type = WHomeVCTypeRecommend;
        self.homeVC2 = vc2;
        if ([user.showSkill isEqualToString:@"Y"]) {



            [self addChildViewController:vc2];
            [self.view addSubview:vc2.view];
            [self addChildViewController:vc];
            [self.view addSubview:vc.view];
            toView = vc.view;
        }else{
            [self addChildViewController:vc];
            [self.view addSubview:vc.view];
            [self addChildViewController:vc2];
            [self.view addSubview:vc2.view];
            toView = vc2.view;
        }
        CAShapeLayer *shapeLayer = [CAShapeLayer layer];
        [toView.layer setMask:shapeLayer];
        toView.hidden = true;
        
        self.showView = toView;
        
        UIButton *but = [UIButton new];
        [but setImage:kIMAGEMake(kHMD("main_home_changge_btn_icon")) forState:UIControlStateNormal];

        [self.view addSubview:but];
        but.whc_RightSpace(0).whc_BottomSpace(kScaleWidth(60)).whc_Size(kScaleWidth(62), kScaleWidth(62));
        self.showSkill = false;
        [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            if ([user.showSkill isEqualToString:@"Y"]) {



                user.showSkill = @"N";



            }else{
                user.showSkill = @"Y";



            }
            [QYCLA_UserDefaults qyFunc_storeUserModel:user];
            self.showSkill = !self.showSkill;
            [self animationToView:toView];
        }];
        but.tag = 9999;

        
    }else{
        [self addChildViewController:vc];
        [self.view addSubview:vc.view];
    }
        
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    
    return;
    QYCLA_UserModel *user = [QYCLA_UserDefaults qyFunc_getUserModel];
    if (![user.technician_user_status isEqualToString:@"Y"]) {


        if ([user.showSkill isEqualToString:@"N"]) {


            [self.view viewWithTag:9999].hidden = true;
        }else{
            [self.view viewWithTag:9999].hidden = true;
            user.showSkill = @"N";


            [QYCLA_UserDefaults qyFunc_storeUserModel:user];
            if (self.showSkill) {
                self.showSkill = !self.showSkill;
                [self animationToView:self.showView];
            }
        }
    }

}


- (void)animationDidStop:(CAAnimation *)qyParm_anim finished:(BOOL)flag {
    if (!self.showSkill) {
        CAShapeLayer *shapeLayer = [CAShapeLayer layer];
        [self.showView.layer setMask:shapeLayer];
        self.showView.hidden = true;
    }
}

- (void)animationToView:(UIView *)toView{
    
    
    
    toView.hidden = false;
    CGPoint center = [self.view viewWithTag:9999].center;
    UIBezierPath *bPath = [UIBezierPath bezierPathWithArcCenter:center
                                                         radius:50
                                                     startAngle:0
                                                       endAngle:M_PI * 2
                                                      clockwise:YES];
    UIBezierPath *bPath2 = [UIBezierPath bezierPathWithArcCenter:center
                                                          radius:[self maxRadius:center frame:toView.frame]
                                                      startAngle:0
                                                        endAngle:M_PI * 2
                                                       clockwise:YES];
    if (self.showSkill) {
        [self addAnimation:bPath targetPath:bPath2 animationView:toView];
    }else{
        [self addAnimation:bPath2 targetPath:bPath animationView:toView];
    }
}

- (CGFloat)maxRadius:(CGPoint)center frame:(CGRect)frame {
    CGFloat HSpace = CGRectGetWidth(frame) - center.x;
    CGFloat VSpace = CGRectGetHeight(frame) - center.y;
    return sqrt(pow(MAX(HSpace, center.x), 2) + pow(MAX(center.y, VSpace), 2));
}

- (void)addAnimation:(UIBezierPath *)originPath targetPath:(UIBezierPath *)targetPath animationView:(UIView *)animationView {
    CAShapeLayer *shapeLayer = [CAShapeLayer layer];
    CABasicAnimation *baseAnimation = [CABasicAnimation animationWithKeyPath:kHMD("path")];

    baseAnimation.duration = 0.4;
    baseAnimation.delegate = self;
    baseAnimation.removedOnCompletion = NO;
    baseAnimation.fillMode = kCAFillModeForwards;
        baseAnimation.fromValue = (__bridge id)(originPath.CGPath);
        baseAnimation.toValue = (__bridge id)(targetPath.CGPath);
    [animationView.layer setMask:shapeLayer];
    [shapeLayer addAnimation:baseAnimation forKey:kHMD("pushAnimation")];

}




- (void)viewToTop {
    [self.homeVC1 performSelector:@selector(viewToTop)];
    if (self.homeVC2) {
        [self.homeVC2 performSelector:@selector(viewToTop)];
    }
}


- (UIView *)listView{
    return self.view;
}

@end
