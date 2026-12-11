
#import "QYCLA_EnterRoomAnimationView.h"
#import "QYCLA_VoiceRoomBaseUserModel.h"
#import "QYCLA_GradientView.h"
#import "QYCLA_XZLevelLabelView.h"
#import "WHC_AutoLayout.h"


@interface YZEEnterRoomScrollView : UIView
@property (nonatomic, weak) QYCLA_GradientView *containerView;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, weak) QYCLA_XZLevelLabelView *qyParm_levelView;
@property (nonatomic, weak) UILabel *qyParm_contentLabel;
@property (nonatomic, weak) CAGradientLayer *qyParm_gradientLayer;

@property (nonatomic, weak) UIImageView *bgImageView;

@property (nonatomic, strong) QYCLA_VoiceRoomBaseUserModel * model;
@end

@implementation YZEEnterRoomScrollView



- (instancetype)init{
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    QYCLA_GradientView *containerView = [[QYCLA_GradientView alloc] init];
    containerView.qyParm_gradientType = YZEGradientTypeLeftToRight;
    containerView.layer.masksToBounds = YES;
    

    CAGradientLayer *qyParm_gradientLayer  = [CAGradientLayer layer];
    NSArray *colors = [NSArray arrayWithObjects:(id)[[UIColor colorWithWhite:0 alpha:1] CGColor],
                       (id)[[UIColor colorWithWhite:0 alpha:0.6] CGColor],
                       (id)[[UIColor colorWithWhite:0 alpha:0] CGColor] ,
                       nil];
    [qyParm_gradientLayer setColors:colors];

    [qyParm_gradientLayer setStartPoint:CGPointMake(0.5f, 1.0f)];
    [qyParm_gradientLayer setEndPoint:CGPointMake(1.0f, 1.0f)];
    [containerView.layer setMask:qyParm_gradientLayer];
    self.qyParm_gradientLayer = qyParm_gradientLayer;
    [self addSubview:containerView];
    self.containerView = containerView;
    
    UIImageView *bgImageView = [[UIImageView alloc] init];
    bgImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self addSubview:bgImageView];
    self.bgImageView = bgImageView;
 
    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleToFill;
    [self addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    QYCLA_XZLevelLabelView *qyParm_levelView = [[QYCLA_XZLevelLabelView alloc] init];
    [self addSubview:qyParm_levelView];
    self.qyParm_levelView = qyParm_levelView;
    
    
    UILabel *qyParm_contentLabel = [[UILabel alloc] init];
    qyParm_contentLabel.textColor = kColor(0xffffff);
    qyParm_contentLabel.font = kGlobelMediumFont(12);
    [self addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
    
    
}


- (void)qyFunc_setViewDataWithDic:(QYCLA_VoiceRoomBaseUserModel *)dic {
    self.model = dic;
    //背景
    if (dic.user_entrance_effects_source.isNotBlank){
        self.containerView.layer.cornerRadius = kScaleWidth(0);

        self.bgImageView.hidden = false;
        [self.bgImageView qyFunc_setImageWithUrl:dic.user_entrance_effects_source];
    }else{
        self.containerView.layer.cornerRadius = kScaleWidth(16);
        self.bgImageView.hidden = true;
        self.containerView.qyParm_gradientColorArrays = @[kRGBColor(0xAF52DE, 1), kRGBColor(0xBB3EBA, 1)];
    }
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:dic.user_avatar];
    
    [self.qyParm_levelView setLevle:dic.user_rich_level qyParm_user_charm_level:dic.user_charm_level KnighthoodUrl:dic.user_nobility_source];
    
    if (dic.user_mount.isNotBlank && ![dic.user_mount isEqualToString:@"0"]) {
        NSString *nickname;
        if (dic.user_nickname.length <= 4) {
            nickname = dic.user_nickname;
        } else {
            nickname = [dic.user_nickname substringWithRange:NSMakeRange(0, 4)];
        }
        
       self.qyParm_contentLabel.text = [NSString stringWithFormat:@"%@ 乘着 %@ 来了", nickname, dic.user_mount_name];
    }else {
        self.qyParm_contentLabel.text = [NSString stringWithFormat:@"%@ 进入了聊天室", dic.user_nickname];
    }
    

    [self.containerView setNeedsDisplay];
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat avatarImageViewH;
    CGFloat avatarImageViewW;
    CGFloat avatarImageViewX;
    
    if (self.model.user_entrance_effects_source.isNotBlank){
        avatarImageViewH = kScaleWidth(32);
        avatarImageViewW = kScaleWidth(32);
        avatarImageViewX = kScaleWidth(30);
    }else{
        avatarImageViewH = kScaleWidth(30);
        avatarImageViewW = kScaleWidth(30);
        avatarImageViewX = kScaleWidth(1);
    }
    CGFloat avatarImageViewY = (self.height - avatarImageViewH) * 0.5;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
    
    CGFloat richImageViewW = self.qyParm_levelView.width;
    CGFloat richImageViewH = self.qyParm_levelView.height;
    CGFloat richImageViewX = self.qyParm_avatarImageView.right + kScaleWidth(5);
    CGFloat richImageViewY = (self.height - richImageViewH) * 0.5;
    self.qyParm_levelView.frame = CGRectMake(richImageViewX, richImageViewY, richImageViewW, richImageViewH);
    
    
    CGFloat contentLabelX = self.qyParm_levelView.right + kScaleWidth(5);
    CGFloat contentLabelY = 0;
    CGFloat contentLabelW = [self.qyParm_contentLabel.text qyFunc_sizeWithFont:self.qyParm_contentLabel.font].width;
    CGFloat contentLabelH = self.height - contentLabelY * 2;
    self.qyParm_contentLabel.frame = CGRectMake(contentLabelX, contentLabelY, contentLabelW, contentLabelH);
    
    
    self.width =  self.qyParm_contentLabel.right + kScaleWidth(2) + kScaleWidth(60);
    
    CGFloat containerViewH = CGRectGetHeight(self.frame);
    CGFloat containerViewX = 0;
    CGFloat containerViewY = (self.height - containerViewH) * 0.5;
    CGFloat containerViewW = self.width;
    
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);

    if (self.model.user_entrance_effects_source.isNotBlank){
        self.qyParm_gradientLayer.frame = CGRectZero;
    }else{
        self.qyParm_gradientLayer.frame = self.containerView.bounds;
    }
    
    self.bgImageView.frame = self.bounds;

}

@end

@interface QYCLA_EnterRoomAnimationView ()
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, strong) NSMutableArray *scrollArray;
@property (nonatomic, assign) BOOL qyParm_isScrolling;

@property (nonatomic,strong)YZEEnterRoomScrollView *scrollView;

@end

@implementation QYCLA_EnterRoomAnimationView

- (instancetype)init {
    
    if (self = [super init]) {

        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIView *containerView = [[UIView alloc] init];
    containerView.clipsToBounds = YES;
    [self addSubview:containerView];
    _containerView = containerView;
    
    
}

- (void)qyFunc_addNewEnterWithUserInfo:(QYCLA_VoiceRoomBaseUserModel *)userInfo {

    [self.scrollArray addObject:userInfo];
    kLog(@"---需要运动的个数%ld", self.scrollArray.count);
    [self qyFunc_startScroll];
  
}


- (void)qyFunc_startScroll {
    
   
    if (self.scrollArray.count <= 0) {
        kLog(@"---动画完成");
        
        self.hidden = YES;
        return;
    }
    
    if (self.qyParm_isScrolling == YES) {
        kLog(@"---当前正在滚动");
        return;
    }
    
    self.hidden = false;
    self.qyParm_isScrolling = YES;
    
    QYCLA_VoiceRoomBaseUserModel *first = [self.scrollArray firstObject];
    [self.scrollArray removeObject:first];
    
    kLog(@"---开始滚动--%@", first);
    
    if (first.user_entrance_effects_source.isNotBlank){
        self.containerView.frame = CGRectMake(0, 0, self.width, kScaleWidth(90));
    }else{
        self.containerView.frame = CGRectMake(0, 0, self.width, kScaleWidth(32));
    }
    self.scrollView.size = self.containerView.bounds.size;
    self.scrollView.left = self.containerView.right;
    
    [self.scrollView qyFunc_setViewDataWithDic:first];
    
    kWeakSelf
    [UIView animateWithDuration:0.5 delay:0 usingSpringWithDamping:0.8f initialSpringVelocity:10.f options:UIViewAnimationOptionCurveEaseOut animations:^{
        weakSelf.scrollView.left = kScaleWidth(15);
    } completion:^(BOOL finished) {
  
        [UIView animateWithDuration:2 animations:^{
            
            weakSelf.scrollView.left = kScaleWidth(5);
            
        } completion:^(BOOL finished) {
            
            [UIView animateWithDuration:0.5 delay:0 usingSpringWithDamping:0.5f initialSpringVelocity:10.f options:UIViewAnimationOptionCurveEaseIn animations:^{
                weakSelf.scrollView.left = 0 - weakSelf.width;
            } completion:^(BOOL finished) {
                weakSelf.scrollView.left = weakSelf.containerView.right;
                weakSelf.qyParm_isScrolling = NO;
                
                kLog(@"---结束滚动--%@---还需要运动个数%ld", first, weakSelf.scrollArray.count);
                [weakSelf qyFunc_startScroll];
            }];
            
        }];
    }];
    
}

-(YZEEnterRoomScrollView *)scrollView{
    if (!_scrollView){
        YZEEnterRoomScrollView *scrollView = [[YZEEnterRoomScrollView alloc] init];
        scrollView.top = 0;
        [self.containerView addSubview:scrollView];
        _scrollView = scrollView;
    }
    return _scrollView;
}

- (NSMutableArray *)scrollArray {
    if (!_scrollArray) {
        _scrollArray = [NSMutableArray array];
    }
    return _scrollArray;
}

-(void)dealloc{
    kLog(@"入场特效关闭");
}
@end

