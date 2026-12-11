
#import "QYCLA_JPGiftShowView.h"
#import "JPGiftModel.h"
#import "UIImageView+WebCache.h"
#import "WHC_AutoLayout.h"

static const NSInteger animationTime = 4;

@interface QYCLA_JPGiftShowView()

@end

@implementation QYCLA_JPGiftShowView

- (instancetype)init
{
    self = [super init];
    if (self) {
        
    }
    return self;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        self.hidden = YES;
        [self p_SetUI];
    }
    return self;
}

- (void)p_SetUI {
    self.qyParm_bgImgaeView = [[UIImageView alloc]initWithFrame:CGRectMake(10, 0, kScaleWidth(210), showGiftView_GiftIcon_H)];
    [self addSubview:self.qyParm_bgImgaeView];
    
    self.qyParm_userIconView = [[UIImageView alloc] initWithFrame:CGRectMake(CGRectGetMinX(self.qyParm_bgImgaeView.frame)+showGiftView_UserIcon_LT, showGiftView_UserIcon_LT, showGiftView_UserIcon_WH, showGiftView_UserIcon_WH)];
    self.qyParm_userIconView.layer.cornerRadius = showGiftView_UserIcon_WH*0.5;
    self.qyParm_userIconView.layer.masksToBounds = YES;
    [self addSubview:self.qyParm_userIconView];
    
    CGFloat showGiftView_UserName_W = kScaleWidth(115);
    self.qyParm_userNameLabel = [[UILabel alloc] initWithFrame:CGRectMake(CGRectGetMaxX(self.qyParm_userIconView.frame)+showGiftView_UserName_L, (showGiftView_GiftIcon_H-2*showGiftView_UserName_H-5)*0.5, showGiftView_UserName_W, showGiftView_UserName_H)];
    self.qyParm_userNameLabel.text = @"";

    self.qyParm_userNameLabel.textColor = [UIColor whiteColor];
    self.qyParm_userNameLabel.font = kGlobelRegularFont(12);
    [self addSubview:self.qyParm_userNameLabel];
    
    self.qyParm_giftNameLabel = [[UILabel alloc] initWithFrame:CGRectMake(CGRectGetMinX(self.qyParm_userNameLabel.frame),CGRectGetMaxY(self.qyParm_userNameLabel.frame)+5, showGiftView_UserName_W, showGiftView_UserName_H)];
    self.qyParm_giftNameLabel.text = @"礼物";
    self.qyParm_giftNameLabel.textColor = [UIColor colorWithRed:255/255.0 green:214/255.0 blue:84/255.0 alpha:1];
    self.qyParm_giftNameLabel.font = kGlobelRegularFont(10);
    [self addSubview:self.qyParm_giftNameLabel];
    
    self.qyParm_giftImageView = [[UIImageView alloc] initWithFrame:CGRectMake(CGRectGetMaxX(self.qyParm_userNameLabel.frame), 0, showGiftView_GiftIcon_W, showGiftView_GiftIcon_H)];
    [self addSubview:self.qyParm_giftImageView];
    
    
    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("chat_gift_bg_right_x")]];

    [self addSubview:qyParm_img];
    qyParm_img.whc_LeftSpace(10 +4 + kScaleWidth(210)).whc_TopSpace(kScaleWidth(30)).whc_Size(kScaleWidth(9), kScaleWidth(10));
    
    self.qyParm_countLabel = [QYCLA_JPGiftCountLabel new];
    self.qyParm_countLabel.textColor = kYellowColor;
    self.qyParm_countLabel.font = [UIFont fontWithName:kHMD("Impact") size:kScaleWidth(24)];
    
    self.qyParm_countLabel.text = @"";

    [self addSubview:self.qyParm_countLabel];
    self.qyParm_countLabel.whc_BottomSpaceEqualView(self.qyParm_giftImageView).whc_LeftSpaceToView(showGiftView_XNum_L, qyParm_img);


}

- (void)showGiftShowViewWithModel:(JPGiftModel *)qyParm_giftModel completeBlock:(completeShowViewBlock)completeBlock{
    self.qyParm_finishModel = qyParm_giftModel;
    [self.qyParm_userIconView sd_setImageWithURL:[NSURL URLWithString:qyParm_giftModel.userIcon] placeholderImage:[UIImage imageNamed:@""]];

    self.qyParm_userNameLabel.text = qyParm_giftModel.userName;
    NSString *showName = [qyParm_giftModel.sendUserName qyFunc_returnMaxLengthStr:4];
    NSString *str = [NSString stringWithFormat:@"送给 %@ %@",showName,qyParm_giftModel.giftName];
    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:str color:[UIColor whiteColor] font:kGlobelRegularFont(10)];
    [attr yy_setColor:kYellowColor range:[str rangeOfString:showName]];
    [self.qyParm_giftNameLabel setAttributedText:attr];
    
    [self.qyParm_giftImageView sd_setImageWithURL:[NSURL URLWithString:qyParm_giftModel.giftImage] placeholderImage:[UIImage imageNamed:@""]];

    self.hidden = NO;
    self.showViewFinishBlock = completeBlock;
    if (self.showViewKeyBlock && self.qyParm_currentGiftCount == 0) {
        self.showViewKeyBlock(qyParm_giftModel);
    }
    [UIView animateWithDuration:0.3 animations:^{
        self.frame =CGRectMake(0, self.frame.origin.y, self.frame.size.width, self.frame.size.height);
    } completion:^(BOOL finished) {
        
        
    }];
    self.qyParm_currentGiftCount = 0;
    [self setQyParm_giftCount:qyParm_giftModel.defaultCount];
}

- (void)hiddenGiftShowView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.frame =CGRectMake(-self.frame.size.width, self.frame.origin.y, self.frame.size.width, self.frame.size.height);
    } completion:^(BOOL finished) {
        
        if (self.showViewFinishBlock) {
            self.showViewFinishBlock(YES, self.qyParm_finishModel.giftKey,self.qyParm_currentGiftCount,self.qyParm_finishModel);
            self.qyParm_finishModel = nil;
        }
        self.frame =CGRectMake(-self.frame.size.width, self.frame.origin.y, self.frame.size.width, self.frame.size.height);

        self.hidden = YES;
        self.qyParm_currentGiftCount = 0;
        self.qyParm_countLabel.text = @"";

    }];
}

- (void)setQyParm_giftCount:(NSInteger)qyParm_giftCount {
    
    _qyParm_giftCount = qyParm_giftCount;
    self.qyParm_currentGiftCount += qyParm_giftCount;
    self.qyParm_countLabel.text = [NSString stringWithFormat:kHMD("%zd"),self.qyParm_currentGiftCount];

    
    NSString *qyParm_img = @"0";

    if (self.qyParm_currentGiftCount >= 66 ){
        qyParm_img = @"66";

    }
    if (self.qyParm_currentGiftCount >= 520 ){
        qyParm_img = kHMD("520");

    }
    if (self.qyParm_currentGiftCount >= 1314) {
        qyParm_img = kHMD("1314");

    }
   [self.qyParm_bgImgaeView setImage:[QYCLA_Image qyFunc_imageNamed:[NSString stringWithFormat:@"chat_gift_bg_%@",qyParm_img]]];



    kLog(@"累计礼物数 %zd",self.qyParm_currentGiftCount);
    if (self.qyParm_currentGiftCount > 1) {
        [self p_SetAnimation:self.qyParm_countLabel];
        [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(hiddenGiftShowView) object:nil];
        [self performSelector:@selector(hiddenGiftShowView) withObject:nil afterDelay:animationTime];
        
    }else {
        [self performSelector:@selector(hiddenGiftShowView) withObject:nil afterDelay:animationTime];
    }
}

- (void)p_SetAnimation:(UIView *)view {
    
    CABasicAnimation*pulse = [CABasicAnimation animationWithKeyPath:kHMD("transform.scale")];

    pulse.timingFunction= [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
    pulse.duration = 0.08;
    pulse.repeatCount= 1;
    pulse.autoreverses= YES;
    pulse.fromValue= [NSNumber numberWithFloat:1.0];
    pulse.toValue= [NSNumber numberWithFloat:1.5];
    [[view layer] addAnimation:pulse forKey:nil];
}


@end
