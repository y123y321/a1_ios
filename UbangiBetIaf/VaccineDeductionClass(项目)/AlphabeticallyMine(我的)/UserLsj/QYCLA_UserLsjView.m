
#import "QYCLA_UserLsjView.h"
#import "WHC_AutoLayout.h"
#import "XJTypeWriterLabel.h"
#import "QYCLA_CZHAvRelationTool.h"

@interface QYCLA_UserLsjView()

@property(nonatomic, assign) BOOL isMale;

@property(nonatomic, weak) XJTypeWriterLabel *textView;
@property(nonatomic, weak) QYCLA_BUserImageView *userImg;
@end


@implementation QYCLA_UserLsjView


- (instancetype)init
{
    self = [super init];
    if (self) {
        self.isMale = [[QYCLA_UserDefaults qyFunc_getUserModel].user_gender isEqualToString:kMale];

        [self setupView];
        self.size = CGSizeMake(kWidth, kScaleWidth(530));
        
    }
    return self;
}

- (instancetype)initWithSex:(BOOL)isMale{
    self = [super init];
    if (self) {
        self.isMale = isMale;
        [self setupView];
        self.size = CGSizeMake(kWidth, kScaleWidth(530));
    }
    return self;
}

- (void)closae {
    [QYCLA_CZHAvRelationTool czh_stopAudio];
    [QYCLA_YZEGlobalTool qyFunc_closeLee];
}

- (void)setupView {
    MJWeakSelf
    UIButton *rightBtn = [UIButton new];
    [rightBtn setBackgroundImage:kIMAGEMake(kHMD("quick_icon_close")) forState:UIControlStateNormal];

    [self addSubview:rightBtn];
    rightBtn.whc_SizeWH(kScaleWidth(15)).whc_RightSpace(kScaleWidth(24)).whc_TopSpace(14);
    [rightBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf closae];
    }];
    
    NSString *str1 = self.isMale?kHMD("lsjn_"):kHMD("lsjv_");


    
    UIImageView *icon1 = [UIImageView qyFunc_markImageByName:[str1 stringByAppendingString:kHMD("icon1")]];

    UIImageView *icon2 = [UIImageView qyFunc_markImageByName:[str1 stringByAppendingString:kHMD("icon2")]];


    UIImageView *cenImg = [UIImageView qyFunc_markImageByName:[str1 stringByAppendingString:kHMD("bg2")]];

    [self addSubview:cenImg];
    
    UIImageView *cenImg2 = [UIImageView qyFunc_markImageByName:[str1 stringByAppendingString:@"rg"]];

    [self addSubview:cenImg2];
    
    
    [self addSubview:icon1];
    [self addSubview:icon2];

    QYCLA_BUserImageView *userImg = [QYCLA_BUserImageView new];
    userImg.contentMode = UIViewContentModeScaleAspectFill;

    [self addSubview:userImg];

    [userImg setImage:kIMAGEMake(kHMD("man_selete"))];


    self.userImg = userImg;
    

    UIImageView *topImg = [UIImageView qyFunc_markImageByName:kHMD("lsj_tbgt")];

    [self addSubview:topImg];

    UIImageView *textImg = [[UIImageView alloc]initWithImage: [kIMAGEMake(kHMD("lsj_tbg"))qyFunc_defaultCapInsetsResizableImage]];

    [self addSubview:textImg];
    textImg.userInteractionEnabled = true;

    XJTypeWriterLabel *textView = [XJTypeWriterLabel new];
    textView.font = kGlobelRegularFont(12);
    textView.textAlignment = NSTextAlignmentCenter;
    textView.backgroundColor = [UIColor clearColor];
    textView.textColor = [UIColor clearColor];
    textView.numberOfLines = 0;
    textView.typewriteEffectColor = kTitleColor222;
    textView.typewriteTimeInterval = 0.3;
    [textView setTypewriteEffectBlock:^{

    }];
    [textImg addSubview:textView];
    textView.whc_LeftSpace(18).whc_RightSpace(18).whc_TopSpace(14).whc_HeightAuto();
    self.textView = textView;


    
    
    
    UIImageView *aximg = [UIImageView qyFunc_markImageByName:[str1 stringByAppendingString:kHMD("ctax")]];

    UIImageView *xximg = [UIImageView qyFunc_markImageByName:kHMD("lsjn_ctxx")];

    UIImageView *xximg2 = [UIImageView qyFunc_markImageByName:kHMD("lsjn_ctxx")];

    [self addSubview:aximg];
    [self addSubview:xximg];
    [self addSubview:xximg2];

    UILabel *nameLab = [UILabel new];
    nameLab.textAlignment = NSTextAlignmentCenter;
    nameLab.numberOfLines = 0;
    [self addSubview:nameLab];
    nameLab.tag = 75465;
    
    UIButton *bute32 = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:@"开启浪漫之旅"];
    [self addSubview:bute32];
    bute32.backgroundColor = kThemeColor;
    bute32.layer.cornerRadius = 20;
    bute32.whc_BottomSpace(0).whc_CenterX(0).whc_Size(240, 40);
    bute32.alpha = 0;
    bute32.tag = 9999;
    [bute32 addTarget:self action:@selector(touchEnter) forControlEvents:UIControlEventTouchUpInside];

    cenImg.whc_SizeWH(kScaleWidth(287)).whc_CenterX(0).whc_TopSpace(kScaleWidth(10)+kNavigationBarHeight);
    cenImg2.whc_Size(kScaleWidth(80), kScaleWidth(140)).whc_TopSpace(kScaleWidth(13)+kNavigationBarHeight).whc_RightSpaceEqualViewOffset(cenImg, -20);
    userImg.whc_SizeWH(kScaleWidth(100)).whc_CenterToView(CGPointZero, cenImg);
    
    topImg.whc_Size(kScaleWidth(20), kScaleWidth(6)).whc_CenterX(0).whc_BottomSpaceToView(0, textImg);
    textImg.whc_Width(kScaleWidth(218)).whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(20), cenImg).whc_BottomSpaceEqualViewOffset(textView, -14);;
    [userImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(50)];
    nameLab.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(22), userImg);
    
    aximg.whc_Size(kScaleWidth(28), kScaleWidth(46)).whc_RightSpaceToView(5, textImg).whc_BottomSpaceEqualViewOffset(textImg, 5);
    xximg.whc_SizeWH(kScaleWidth(9)).whc_RightSpaceToView(3, textImg).whc_TopSpaceEqualViewOffset(textImg, -9);
    xximg2.whc_SizeWH(kScaleWidth(16)).whc_LeftSpaceToView(2, textImg).whc_BottomSpaceEqualViewOffset(textImg, 14);


    

    icon1.whc_SizeWH(kScaleWidth(23)).whc_CenterToView(CGPointZero, userImg);
    icon2.whc_Size(kScaleWidth(19), kScaleWidth(23)).whc_CenterToView(CGPointZero, userImg);

    [UIView animateWithDuration:1 animations:^{
        cenImg2.layer.anchorPoint = CGPointMake(0.9, 0.5);
        cenImg2.transform = CGAffineTransformMakeRotation(0.5);
    }completion:^(BOOL finished) {
        [userImg.layer addAnimation:[QYCLA_YZEGlobalTool qyFunc_backRoteAnimationByDuration:6] forKey:kHMD("213")];

        
        CAKeyframeAnimation *anim230 = [CAKeyframeAnimation animationWithKeyPath:kHMD("opacity")];

        anim230.values = @[@(0),@(1),@(0)];
        anim230.duration = 2;
        anim230.removedOnCompletion = NO;
        anim230.fillMode = kCAFillModeForwards;
        anim230.repeatCount = MAXFLOAT;
        [xximg.layer addAnimation:anim230 forKey:@"12"];

        
        
        CGFloat duc = 2;
        CABasicAnimation *anim0 = [CABasicAnimation animationWithKeyPath:kHMD("opacity")];

        anim0.fromValue = @(1);
        anim0.toValue = @(0);
        anim0.duration = duc;
        anim0.removedOnCompletion = NO;
        anim0.fillMode = kCAFillModeForwards;
        anim0.repeatCount = MAXFLOAT;

        CABasicAnimation *ani3m20 = [CABasicAnimation animationWithKeyPath:kHMD("position")];

        
        CGPoint poij1 = userImg.center;
        ani3m20.fromValue = [NSValue valueWithCGPoint:CGPointMake(poij1.x - 40, poij1.y + 20)];
        ani3m20.toValue = [NSValue valueWithCGPoint:CGPointMake(poij1.x - 80,poij1.y + 40)];
        ani3m20.duration = duc;
        ani3m20.removedOnCompletion = NO;
        ani3m20.fillMode = kCAFillModeForwards;
        ani3m20.repeatCount = MAXFLOAT;


        CABasicAnimation *ani3m202 = [CABasicAnimation animationWithKeyPath:kHMD("position")];

        ani3m202.fromValue = [NSValue valueWithCGPoint:CGPointMake(poij1.x + 30, poij1.y - 25)];
        ani3m202.toValue = [NSValue valueWithCGPoint:CGPointMake(poij1.x + 60,poij1.y - 50)];
        ani3m202.duration = duc;
        ani3m202.removedOnCompletion = NO;
        ani3m202.fillMode = kCAFillModeForwards;
        ani3m202.repeatCount = MAXFLOAT;

        [icon1.layer addAnimation:anim0 forKey:@"23"];

        [icon2.layer addAnimation:anim0 forKey:@"23"];


        [icon1.layer addAnimation:ani3m20 forKey:kHMD("123")];

        [icon2.layer addAnimation:ani3m202 forKey:kHMD("1233")];

    }];
    
}

- (void)setUserInfo:(NSString *)text1 :(NSString *)text2{
    UILabel *lab = [self viewWithTag:75465];
    NSMutableAttributedString *atr1 = [QYCLA_YZEGlobalTool qyFunc_markString:text1 color:kColor(0x585986) font:kGlobelMediumFont(12)];
    [atr1 yy_appendString:@"\n"];

    [atr1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:text2 color:[kColor(0x585986)colorWithAlphaComponent:0.5] font:kGlobelRegularFont(10)]];
    lab.attributedText = atr1;
}

- (void)setContent:(NSString *)content{
    _content = content;
    
    self.textView.text = content;
    [self.textView startTypewrite];
}

- (void)touchEnter {
    if (self.clickEnterRoom) {
        self.clickEnterRoom();
    }
}

- (void)ksetImgUrl:(NSString *)url{
    [self.userImg qyFunc_setImageUserWithUrl:url];
}

- (void)ksetVoiceUrl:(NSString *)url{
    if (url.isNotBlank) {
        [QYCLA_CZHAvRelationTool czh_playAudioWithVoiceUrl:url qyParm_startPlayingHandler:^{
        } qyParm_finishPlayingHandler:^{
            if (self.clickEnterRoom) {
                self.clickEnterRoom();
            }
        }];
    }
}


- (void)setClickEnterRoom:(void (^)(void))clickEnterRoom{
    _clickEnterRoom = clickEnterRoom;
    [UIView animateWithDuration:1 delay:5 options:(UIViewAnimationOptionCurveEaseInOut) animations:^{
        [self viewWithTag:9999].alpha = 1;
    } completion:^(BOOL finished) {
    }];
}

- (void)dealloc {
    [QYCLA_CZHAvRelationTool czh_stopAudio];

    kLog(@"---%@销毁了", self);
    [self removeObserverBlocks];
}

@end
