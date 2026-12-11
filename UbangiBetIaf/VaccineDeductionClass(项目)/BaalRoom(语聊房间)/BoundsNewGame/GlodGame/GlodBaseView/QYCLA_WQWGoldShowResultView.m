
#import "QYCLA_WQWGoldShowResultView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWNewGameModel.h"
#import "QYCLA_SVGPas.h"


@interface QYCLA_WQWGoldShowResultView()<UIGestureRecognizerDelegate,SVGAPlayerDelegate>
@property (nonatomic, weak) UIView *containerView;

@property(nonatomic, strong) WNewGameGiftModel *model;
@property(nonatomic, assign) KGoldShowResultType type;

@property (nonatomic, strong) SVGAPlayer *qyParm_bgplayer;

@end

@implementation QYCLA_WQWGoldShowResultView

- (instancetype)initType:(KGoldShowResultType)type withModel:(WNewGameGiftModel *)model
{
    self = [super init];
    if (self) {
        self.type = type;
        self.model = model;
        self.frame = CGRectMake(0, 0, kWidth, kHeight);
        MJWeakSelf
        [UIView animateWithDuration:0.2 animations:^{
            weakSelf.backgroundColor = kRGBColor(0x000000, 0.4);
        }];

            SVGAPlayer *bgplay1 = [[SVGAPlayer alloc]init];
            bgplay1.loops = 1;
            bgplay1.delegate = self;
            bgplay1.userInteractionEnabled = true;
            [self addSubview:bgplay1];
            [bgplay1 whc_AutoSize:0 top:0 right:0 bottom:0];
            self.qyParm_bgplayer = bgplay1;
            
        UIButton *skipBtn = [UIButton newBtnByPram:kColor(0xda8c56) font:kGlobelMediumFont(12) title:@"跳过"];
        [self addSubview:skipBtn];
        kCornerViewBorderRadius(skipBtn, 14, 1, kColor(0xda8c56));
        skipBtn.whc_Size(60, 28).whc_RightSpace(kMargin16).whc_TopSpace(kNavigationBarHeight+kMargin16);
        [skipBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            [bgplay1 stopAnimation];
            [weakSelf showInit];
        }];
        skipBtn.tag = 99999;
    }
    return self;
}

- (void)showAnimByCount:(NSArray<WNewGameGiftModel *>              *) alchemy_gift_setting_content{
    MJWeakSelf
    [alchemy_gift_setting_content enumerateObjectsUsingBlock:^(WNewGameGiftModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [weakSelf.qyParm_bgplayer setImageWithURL:[NSURL URLWithString:obj.gift_logo] forKey:kstrForMat(self.type == KGoldShowResultSyn?kHMD("img_"):@"img", @(idx+1).stringValue)];

    }];
    
    [KKPSVG play:kstrForMat(self.type == KGoldShowResultSyn?kHMD("gold_syn"):kHMD("gold_upg"), @(alchemy_gift_setting_content.count).stringValue) completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {

        weakSelf.qyParm_bgplayer.videoItem = videoItem;
        [weakSelf.qyParm_bgplayer startAnimation];
    } failureBlock:^(NSError * _Nullable error) {
        [weakSelf showInit];
    } ];

}
- (void)showInit {
    [self qyFunc_addGesture];
    [self setupUIbyType:self.type withModel:self.model];
    MJWeakSelf
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.qyParm_bgplayer.alpha = [weakSelf viewWithTag:99999].alpha = 0;
        weakSelf.containerView.alpha = 1;
        weakSelf.backgroundColor = kRGBColor(0x000000, 0.6);
    }];
}

- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player{
    [self showInit];
}

- (void)setupUIbyType:(KGoldShowResultType)type withModel:(WNewGameGiftModel *)model {
    UIView *conView = [UIView new];
    conView.alpha = 0;
    
    [self addSubview:conView];
    
    self.containerView = conView;
    conView.whc_Size(kWidth, kScaleWidth(type==KGoldShowResultUpdFail?350: 460)).whc_Center(0, 0);
    
    QYCLA_BUserImageView *giftImg = [QYCLA_BUserImageView new];
    giftImg.contentMode = UIViewContentModeScaleAspectFill;

    
    if (type == KGoldShowResultUpdFail) {
        UIImage *img1 = kIMAGEMake(kHMD("gold_resh_fail"));

        UIImageView *imview1 = [[UIImageView alloc]initWithImage:img1];
        [conView addSubview:imview1];
        
        UIImageView *imview12 = [[UIImageView alloc]initWithImage:img1];
        [conView addSubview:imview12];
        UIImageView *imview132 = [UIImageView qyFunc_markImageByName:kHMD("gold_resb_fail")];

        [conView addSubview:imview132];
        
        [conView addSubview:giftImg];

        UILabel *btmLab = [UILabel newLabByColor:kWhiteColor font:kRegularF14];
        [conView addSubview:btmLab];
        
        [btmLab setText:[NSString stringWithFormat:@"%@x%@",model.gift_name,model.count]];
        
        imview1.whc_Size(kScaleWidth(48), kScaleWidth(53)).whc_RightSpace(kScaleWidth(30)).whc_TopSpace(kScaleWidth(31));
        imview12.whc_SizeWH(kScaleWidth(40)).whc_LeftSpace(kScaleWidth(38)).whc_TopSpace(-kScaleWidth(10));
        imview132.whc_SizeWH(kScaleWidth(147)).whc_TopSpace(kScaleWidth(150)).whc_CenterX(0);
        giftImg.whc_SizeWH(kScaleWidth(100)).whc_CenterToView(CGPointZero, imview132);
        btmLab.whc_CenterX(0).whc_TopSpaceToView(9, imview132);
        
        [self addUpDownAnima:imview1 :2];
        [self addUpDownAnima:imview12 :4];
        giftImg.alpha = 0.9;
    }else{
        UIImageView *lighImg = [UIImageView qyFunc_markImageByName:kHMD("gold_res_light")];

        [conView addSubview:lighImg];
        
        UIImageView *imview132 = [UIImageView qyFunc_markImageByName:kHMD("gold_resb_suc")];

        [conView addSubview:imview132];
        [conView addSubview:giftImg];

        UIImageView *staImg = [UIImageView qyFunc_markImageByName:kHMD("gold_res_star")];

        [conView addSubview:staImg];

        UIImage *img1 = kIMAGEMake(kHMD("gold_resh_suc"));

        UIImageView *imview1 = [[UIImageView alloc]initWithImage:img1];
        [conView addSubview:imview1];
        UIImageView *imview12 = [[UIImageView alloc]initWithImage:img1];
        [conView addSubview:imview12];
        UIImageView *imview13 = [[UIImageView alloc]initWithImage:img1];
        [conView addSubview:imview13];
        
        
        UILabel *btmLab = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(16)];
        btmLab.backgroundColor = kColor(0x94563B);
        [conView addSubview:btmLab];
        btmLab.textAlignment = NSTextAlignmentCenter;
        [btmLab setText:model.gift_name];
        
        UILabel *btmLab2 = [UILabel newLabByColor:kColor(0xF2D5C1) font:kRegularF14];
        btmLab2.text = @"礼物已放入背包";
        [conView addSubview:btmLab2];

        
        lighImg.whc_SizeWH(kScaleWidth(339)).whc_CenterX(0).whc_TopSpace(kScaleWidth(54));
        imview132.whc_SizeWH(kScaleWidth(205)).whc_TopSpace(kScaleWidth(120)).whc_CenterX(0);
        giftImg.whc_SizeWH(kScaleWidth(100)).whc_CenterToView(CGPointZero, imview132);
        btmLab.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(51), imview132).whc_Size(kScaleWidth(220), kScaleWidth(40));
        btmLab.layer.cornerRadius = kScaleWidth(20);
        btmLab.layer.masksToBounds = true;
        btmLab2.whc_CenterX(0).whc_TopSpaceToView(kMargin16, btmLab);

        staImg.whc_CenterX(0).whc_SizeWH(250).whc_TopSpace(kScaleWidth(150));
        
        imview1.whc_LeftSpace(kScaleWidth(24)).whc_CenterY(0).whc_SizeWH(kScaleWidth(35));
        imview12.whc_LeftSpace(kScaleWidth(56)).whc_CenterY(-kScaleWidth(74)).whc_SizeWH(kScaleWidth(55));
        imview13.whc_RightSpace(kScaleWidth(35)).whc_CenterY(kScaleWidth(38)).whc_SizeWH(kScaleWidth(40));
        [self addUpDownAnima:imview1 :2];
        [self addUpDownAnima:imview12 :4];
        [self addUpDownAnima:imview13 :3];

        [lighImg.layer addAnimation:[QYCLA_YZEGlobalTool qyFunc_backRoteAnimation] forKey:@""];

        
        CAKeyframeAnimation *animation = [CAKeyframeAnimation animation];
        animation.keyPath = kHMD("opacity");

        animation.values = @[@(0),@(1),@(0)];
        animation.duration = 2;
        animation.repeatCount = MAXFLOAT;
        animation.removedOnCompletion = false;
        [staImg.layer addAnimation:animation forKey:nil];
    }
    
    UIImageView *topImg = [UIImageView qyFunc_markImageByName:kstrForMat(kHMD("gold_res_top"), @(type).stringValue)];

    [conView addSubview:topImg];
    topImg.whc_Size(kScaleWidth(271), kScaleWidth(85)).whc_TopSpace(0).whc_CenterX(0);

        [giftImg qyFunc_setImageWithUrl:model.gift_logo];
}

- (void)addUpDownAnima:(UIView *)view :(CGFloat)pading {
    CAKeyframeAnimation *animation = [CAKeyframeAnimation animation];
    animation.keyPath = kHMD("transform.translation.y");
    animation.values = @[@(0),@(-pading),@(0),@(pading),@(0)];
    animation.duration = 3;
    animation.repeatCount = MAXFLOAT;
    animation.removedOnCompletion = false;
    [view.layer addAnimation:animation forKey:nil];
}

- (void)addRoteAnima:(UIView *)view :(CGFloat)pading  :(CGFloat)x{
    CABasicAnimation *rotateAnimation = [CABasicAnimation animationWithKeyPath:kHMD("transform.rotation")];
    rotateAnimation.fromValue = [NSNumber numberWithFloat:0.0];
    rotateAnimation.toValue = [NSNumber numberWithFloat:pading];
    rotateAnimation.duration = 0.5;
    rotateAnimation.removedOnCompletion = NO;
    rotateAnimation.fillMode = kCAFillModeForwards;
    rotateAnimation.repeatCount = 1;
    [view.layer addAnimation:rotateAnimation forKey:kHMD("fix")];
    
    CAKeyframeAnimation *animation = [CAKeyframeAnimation animation];
    animation.keyPath = kHMD("transform.translation.x");
    animation.values = @[@(0),@(x)];
    animation.duration = 0.5;
    animation.removedOnCompletion = false;
    animation.fillMode = kCAFillModeForwards;
    [view.layer addAnimation:animation forKey:nil];

}



- (UIImage *)yp_imagecutWithOriginalImage:(UIImage *)originalImage withCutRect:(CGRect)rect {
    CGImageRef subImageRef = CGImageCreateWithImageInRect(originalImage.CGImage, rect);
    CGRect smallRect = CGRectMake(0, 0, CGImageGetWidth(subImageRef), CGImageGetHeight(subImageRef));
    UIGraphicsBeginImageContext(smallRect.size);
    CGContextRef context = UIGraphicsGetCurrentContext();
    CGContextDrawImage(context, smallRect, subImageRef);
    UIImage * image = [UIImage imageWithCGImage:subImageRef];
    UIGraphicsEndImageContext();
    
    CGImageRelease(subImageRef);
    return image;
}


- (void)qyFunc_hideView {
    MJWeakSelf
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.containerView.alpha = 0;
    } completion:^(BOOL finished) {
        [weakSelf removeFromSuperview];
    }];
}
- (void)qyFunc_addGesture {
    MJWeakSelf
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}


@end
