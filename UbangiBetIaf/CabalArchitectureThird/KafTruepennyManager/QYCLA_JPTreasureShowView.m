
#import "QYCLA_JPTreasureShowView.h"
#import "JPGiftModel.h"
#import "UIImageView+WebCache.h"
#import "WHC_AutoLayout.h"
#import "TreasureNumView.h"


@interface QYCLA_JPTreasureShowView()
{
    NSInteger animationTime;
}
//默认位置
@property(nonatomic,assign) NSInteger position;
@property(nonatomic,strong) TreasureNumView *numView;
@property(nonatomic,assign) BOOL hiddenAnima;

@property(nonatomic,assign) NSInteger currentIndex;
@property(nonatomic,strong) NSTimer * timer;
@end

@implementation QYCLA_JPTreasureShowView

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
        self.hiddenAnima = false;
        [self p_SetUI];
    }
    return self;
}

- (void)p_SetUI {
    self.qyParm_bgImgaeView = [[UIImageView alloc]initWithFrame:CGRectMake(kScaleWidth(10), 0, kScaleWidth(210), kScaleWidth(50))];
    [self.qyParm_bgImgaeView setImage:[QYCLA_Image qyFunc_imageNamed:[NSString stringWithFormat:@"chat_treasure_bg"]]];
    [self addSubview:self.qyParm_bgImgaeView];
    
    self.qyParm_userIconView = [[UIImageView alloc] init];
    self.qyParm_userIconView.layer.cornerRadius = kScaleWidth(15);
    self.qyParm_userIconView.layer.masksToBounds = YES;
    [self addSubview:self.qyParm_userIconView];
    [self.qyParm_userIconView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(34));
        make.width.height.offset(kScaleWidth(30));
        make.centerY.offset(0);
    }];
    
    UIView *view = [[UIView alloc] init];
    view.backgroundColor = [UIColor clearColor];
    [self addSubview:view];
    [view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_userIconView.mas_right).offset(kScaleWidth(6));
        make.top.offset(kScaleWidth(12));
        make.height.offset(kScaleWidth(40));
    }];
    
    self.qyParm_userNameLabel = [[UILabel alloc] init];
    self.qyParm_userNameLabel.text = @"";
    self.qyParm_userNameLabel.textColor = kColor(0x5A3F16);
    self.qyParm_userNameLabel.font = kGlobelSemiboldFont(10);
    [view addSubview:self.qyParm_userNameLabel];
    [self.qyParm_userNameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.offset(0);
        make.width.mas_lessThanOrEqualTo(kScaleWidth(70));
    }];
    
    self.qyParm_giftNameLabel = [[UILabel alloc] init];
    self.qyParm_giftNameLabel.text = @"送给礼物";
    self.qyParm_giftNameLabel.textColor = kColor(0x5A3F16);
    self.qyParm_giftNameLabel.font = kGlobelSemiboldFont(9);
    [view addSubview:self.qyParm_giftNameLabel];
    [self.qyParm_giftNameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_userNameLabel.mas_bottom).offset(kScaleWidth(0));
        make.left.right.offset(0);
    }];
    
    
    self.qyParm_giftImageView = [[UIImageView alloc] init];
    [self addSubview:self.qyParm_giftImageView];
    [self.qyParm_giftImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(view.mas_right).offset(kScaleWidth(4));
        make.width.offset(kScaleWidth(40));
        make.height.offset(kScaleWidth(40));
        make.centerY.offset(0);
    }];

    
    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("chat_treasure_bg_right")]];
    [self addSubview:qyParm_img];
    [qyParm_img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(10));
        make.left.equalTo(self.qyParm_giftImageView.mas_right).offset(kScaleWidth(2));
        make.centerY.offset(kScaleWidth(6));
    }];
    
    self.numView = [[TreasureNumView alloc] initWithFrame:CGRectZero];
    self.numView.size = CGSizeMake(kScaleWidth(84), kScaleWidth(30));
    [self addSubview:self.numView];
    [self.numView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(qyParm_img.mas_bottom).offset(kScaleWidth(4));
        make.left.equalTo(qyParm_img.mas_right).offset(kScaleWidth(4));
        make.width.offset(kScaleWidth(80));
        make.height.offset(kScaleWidth(30));
    }];
    
    self.comboImg = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:@"treasure_commbo"]];
    self.comboImg.hidden = true;
    [self addSubview:self.comboImg];
    [self.comboImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(qyParm_img.mas_bottom).offset(kScaleWidth(2));
        make.left.equalTo(qyParm_img);
        make.width.offset(kScaleWidth(42));
        make.height.offset(kScaleWidth(12));
    }];
    
}
- (void)showGiftShowViewWithModel:(JPGiftModel *)qyParm_giftModel position:(NSInteger)position
                    completeBlock:(completeShowViewBlock)completeBlock{
    self.qyParm_finishModel = qyParm_giftModel;
    self.showViewFinishBlock = completeBlock;
    self.position = position;
    
    [self.qyParm_userIconView sd_setImageWithURL:[NSURL URLWithString:qyParm_giftModel.userIcon] placeholderImage:[UIImage imageNamed:@""]];

    self.qyParm_userNameLabel.text = qyParm_giftModel.userName;
    
    NSString *showName = [qyParm_giftModel.sendUserName qyFunc_returnMaxLengthStr:4];
    NSString *str = [NSString stringWithFormat:@"送给 %@",showName];
    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:str color:kColor(0xAB6D0F) font:kGlobelRegularFont(8)];
    [attr yy_setColor:kColor(0x5A3F16) range:[str rangeOfString:showName]];
    [self.qyParm_giftNameLabel setAttributedText:attr];

    
    [self.qyParm_giftImageView sd_setImageWithURL:[NSURL URLWithString:qyParm_giftModel.giftImage] placeholderImage:[UIImage imageNamed:@""]];
    
    //显示出来 最好是等动画播放完毕以后再执行后面的操作
    self.currentIndex = 1;
    animationTime = qyParm_giftModel.treasure_float_creen_time + 0.5;
    
    [UIView animateWithDuration:0.32 animations:^{
        self.frame =CGRectMake(0, self.frame.origin.y, self.frame.size.width, self.frame.size.height);
    } completion:^(BOOL finished) {
        [self hiddenAnimate];
    }];
    
    self.qyParm_currentGiftCount = 0;
    self.qyParm_currentGiftCount = self.qyParm_finishModel.sendCount;
    [self.numView updateNumberDisplay:self.qyParm_currentGiftCount];
    self.qyParm_finishModel.defaultCount = self.qyParm_currentGiftCount;
}

- (void)showGiftUPViewWithModel:(JPGiftModel *)qyParm_giftModel
                  completeBlock:(completeShowViewBlock)completeBlock{
    CGFloat showGiftView_up_space = kScaleWidth(56);
    [UIView animateWithDuration:0.16 animations:^{
        self.frame =CGRectMake(0, self.frame.origin.y - showGiftView_up_space, self.frame.size.width, self.frame.size.height);
    } completion:^(BOOL finished) {
        [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(hiddenGiftShowView) object:nil];
        [self performSelector:@selector(hiddenGiftShowView) withObject:nil afterDelay:self->animationTime];
    }];
}
- (void)hiddenGiftShowView {
    
    CGFloat showGiftView_up_space = kScaleWidth(56);
    CGFloat showGiftViewY = showGiftView_up_space + kScaleWidth(16);

    if (self.hiddenAnima) {
        self.alpha = 1;
        [self.layer removeAllAnimations];
        self.hiddenAnima = false;
    }

    [UIView animateWithDuration:0.16 animations:^{
        self.hiddenAnima = true;
        if (self.position == 1) {
            self.frame = CGRectMake(0, self.frame.origin.y - showGiftView_up_space, self.frame.size.width, self.frame.size.height);
        }else{
            self.frame = CGRectMake(0, showGiftViewY - 2 *showGiftView_up_space, self.frame.size.width, self.frame.size.height);
        }
        self.alpha = 0;
    } completion:^(BOOL finished) {
        
    
        self.hiddenAnima = false;

        [self.timer invalidate];
        self.timer = nil;
        self.frame = CGRectMake(-self.frame.size.width, showGiftViewY, self.frame.size.width, self.frame.size.height);
        
        if (self.showViewFinishBlock) {
            self.showViewFinishBlock(YES, self.qyParm_finishModel.giftKey,self.qyParm_currentGiftCount,self.qyParm_finishModel);
        }
        [self removeFromSuperview];
    }];
}

- (void)setQyParm_giftCount:(NSInteger)qyParm_giftCount {
    _qyParm_giftCount = qyParm_giftCount;
    
    self.qyParm_currentGiftCount = self.qyParm_giftCount;
    self.qyParm_finishModel.defaultCount = self.qyParm_currentGiftCount;
    kLog(@"累计礼物数 %zd",self.qyParm_currentGiftCount);
    
    if (!self.timer) {
        self.timer = [NSTimer scheduledTimerWithTimeInterval:1 target:self selector:@selector(startDelayedTasks) userInfo:nil repeats:YES];
        [[NSRunLoop mainRunLoop] addTimer:self.timer forMode: NSRunLoopCommonModes];
    }
}

- (void)startDelayedTasks{
        
    if (self.currentIndex >= self.qyParm_currentGiftCount) {
        [self.timer invalidate];
        self.timer = nil;
        return;
    }
    
    self.currentIndex ++;
    [self.numView updateNumberDisplay:self.currentIndex];
    [self hiddenAnimate];
}



-(void)hiddenAnimate{
    
    if (self.qyParm_currentGiftCount > 1) {
        self.comboImg.hidden = false;
        [self p_SetAnimation:self.numView];
        [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(hiddenGiftShowView) object:nil];
        [self performSelector:@selector(hiddenGiftShowView) withObject:nil afterDelay:animationTime];
        
    }else {
        self.comboImg.hidden = true;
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
