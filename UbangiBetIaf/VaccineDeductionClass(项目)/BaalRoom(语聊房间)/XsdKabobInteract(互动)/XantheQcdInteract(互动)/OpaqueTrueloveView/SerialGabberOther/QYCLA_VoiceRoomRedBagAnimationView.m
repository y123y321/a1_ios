
#import "QYCLA_VoiceRoomRedBagAnimationView.h"

#import "WHC_AutoLayout.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_VoiceRoomTool.h"


@interface YZERedBagScrollView : UIView

@property (nonatomic, strong) UILabel *qyParm_userNameLab;
@property (nonatomic, strong) UIImageView *iconView;
@property (nonatomic, strong) UIImageView *starView;

- (void)startSubviewAnimate;
@end

@implementation YZERedBagScrollView


- (instancetype)init{
    
    if (self = [super init]) {
        
        
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    UIButton *bgButton = [UIButton new];
    bgButton.userInteractionEnabled = false;
    [self addSubview:bgButton];
    
    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_redpacket_banner_icon")]];
    self.iconView = qyParm_img;
    [self addSubview:qyParm_img];
    CGFloat marg = kScaleWidth(1);
    
    UILabel *nLab = [UILabel new];

    [self addSubview:nLab];
    self.qyParm_userNameLab = nLab;

    QYCLA_CustomButton *qyParm_rightBtn = [QYCLA_CustomButton new];
    [qyParm_rightBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_welcome_arrow")] forState:UIControlStateNormal];
    qyParm_rightBtn.margin = kScaleWidth(4);
    [qyParm_rightBtn setTitle:@"去围观" forState:UIControlStateNormal];
    [qyParm_rightBtn.titleLabel setFont:kGlobelMediumFont(12)];
    [qyParm_rightBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    qyParm_rightBtn.qyParm_customType = YZECustomTypeTitleLeftImageRightCenter;
    qyParm_rightBtn.layer.masksToBounds = true;
    qyParm_rightBtn.layer.cornerRadius = kScaleWidth(8);
    [self addSubview:qyParm_rightBtn];
    
    [bgButton setBackgroundImage:[UIImage imageNamed:@"room_redpacket_banner"] forState:UIControlStateNormal];
    
    UIImageView *img1 = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"room_redpacket_banner_star"]];
    [self addSubview:img1];
    self.starView = img1;
    
    [bgButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.centerY.offset(0);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(363), kScaleWidth(69)));
    }];
    
    [qyParm_img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(58), kScaleWidth(48)));
        make.top.equalTo(bgButton).offset(kScaleWidth(4));
        make.left.offset(marg);
    }];
    
    [nLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_img.mas_right).offset(marg);
        make.centerY.offset(0);
    }];
    
    [qyParm_rightBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.offset(0);
        make.right.equalTo(bgButton).offset(-kScaleWidth(20));
        make.left.greaterThanOrEqualTo(nLab.mas_right);
        make.width.offset(kScaleWidth(48));
    }];
    
    [img1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(24), kScaleWidth(19)));
        make.top.equalTo(bgButton).offset(kScaleWidth(6));
        make.right.equalTo(bgButton).offset(-kScaleWidth(9));
    }];
}

- (void)startSubviewAnimate {
    [self shakeIconView];
    [self animateScaleStarView];
}

- (void)shakeIconView {
    // 创建动画，围绕 Z 轴旋转
    CAKeyframeAnimation *shakeAnimation = [CAKeyframeAnimation animationWithKeyPath:@"transform.rotation.z"];

    // 设置动画的关键帧
    CGFloat angle = M_PI / 10;
    shakeAnimation.values = @[@(0), @(angle), @(-angle), @(0)];

    // 设置动画时长
    shakeAnimation.duration = 0.6;

    // 设置重复次数（这里只抖动一次，不重复）
    shakeAnimation.repeatCount = 1;

    // 将动画添加到视图的 layer 上
    [self.iconView.layer addAnimation:shakeAnimation forKey:@"shake"];
}

- (void)animateScaleStarView {
    // 创建关键帧动画
    CAKeyframeAnimation *scaleAnimation = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale"];
    
    // 设置关键帧的值：原始大小 -> 放大 -> 缩小 -> 恢复
    scaleAnimation.values = @[@1.0, @1.8, @0.8, @1.0];
    
    // 设置每一帧的时间点
    scaleAnimation.keyTimes = @[@0.0, @0.33, @0.66, @1.0];
    
    // 动画时长
    scaleAnimation.duration = 0.6;

    // 将动画添加到视图的 layer
    [self.starView.layer addAnimation:scaleAnimation forKey:@"scaleAnimation"];
}

@end

@interface QYCLA_VoiceRoomRedBagAnimationView ()
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, strong) NSMutableArray *scrollArray;
@property (nonatomic, assign) BOOL qyParm_isScrolling;

@property (nonatomic, copy) NSString *room_id;

@property (nonatomic, strong) YZERedBagScrollView *scrollView;
@property (nonatomic, strong) UIView *qyParm_topView;
@end

@implementation QYCLA_VoiceRoomRedBagAnimationView

- (instancetype)init {
    
    if (self = [super init]) {

        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIView *containerView = [[UIView alloc] init];
    [self addSubview:containerView];
    _containerView = containerView;
    
    self.qyParm_topView = [[UIView alloc] init];
    self.qyParm_topView.userInteractionEnabled = true;
    [self.qyParm_topView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_pushRoom)]];
    self.qyParm_topView.hidden = true;
    [self addSubview:self.qyParm_topView];
    self.containerView.whc_CenterY(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(60));
    self.qyParm_topView.whc_SizeEqualView(self.containerView).whc_CenterToView(CGPointZero, self.containerView);
}
- (void)qyFunc_pushRoom {
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:self.room_id room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel * _Nonnull qyParm_baseModel) {




    }];
}


- (void)qyFunc_addNewRedBagWithData:(NSDictionary *)data{
    [self.scrollArray addObject:data];

    kLog(@"---需要运动的个数%ld", self.scrollArray.count);

    [self qyFunc_startScroll];
}

- (void)qyFunc_startScroll {
    
   
    if (self.scrollArray.count <= 0) {
        kLog(@"---动画完成");
        return;
    }
    
    if (self.qyParm_isScrolling == YES) {
        kLog(@"---当前正在滚动");
        return;
    }
    
    self.qyParm_isScrolling = YES;

    NSDictionary *first = [self.scrollArray firstObject];

    [self.scrollArray removeObject:first];

    kLog(@"---开始滚动--%@", first);


    self.qyParm_topView.hidden = false;
    [self setHeight:kScaleWidth(60)];
    [self layoutIfNeeded];

    
    if (!self.scrollView) {
        YZERedBagScrollView *scrollView = [YZERedBagScrollView new];
        [self.containerView addSubview:scrollView];
        self.scrollView = scrollView;
    }
    
    self.scrollView.top = 0;
    self.scrollView.left = self.containerView.right;
    self.scrollView.height = self.containerView.height;
    self.room_id = [first objectForKey:@"room_id"];



    
    
    NSString *userName = [first objectForKey:kHMD("userName")];


    if (userName.length > 4) {
        userName = [NSString stringWithFormat:@"%@...",[userName substringWithRange:NSMakeRange(0, 4)]];
    }
    NSString *roomName = [first objectForKey:kHMD("room_name")];

    if (roomName.length > 5) {
        roomName = [NSString stringWithFormat:@"%@...",[roomName substringWithRange:NSMakeRange(0, 5)]];
    }
    NSMutableAttributedString *qyParm_str = [QYCLA_YZEGlobalTool qyFunc_markString:userName color:kYellowColor font:kGlobelMediumFont(12)];

    [qyParm_str appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@" 在【%@】发了一个红包",roomName] color:kColor(0xFFFFFF) font:kGlobelMediumFont(12)]];
    NSTextAttachment *attach = [[NSTextAttachment alloc] init];
    attach.image = [UIImage imageNamed:@"room_redpacket_banner_zuanshi"];
    attach.bounds = CGRectMake(0, kScaleWidth(-5), kScaleWidth(18), kScaleWidth(19));
    [qyParm_str appendAttributedString:[NSAttributedString attributedStringWithAttachment:attach]];
    [self.scrollView.qyParm_userNameLab setAttributedText:qyParm_str];



    self.hidden = NO;
    [UIView animateWithDuration:1 delay:0 usingSpringWithDamping:0.8f initialSpringVelocity:10.f options:UIViewAnimationOptionCurveEaseOut animations:^{
        self.scrollView.left = kScaleWidth(6);
    } completion:^(BOOL finished) {
        [self.scrollView startSubviewAnimate];
        [UIView animateWithDuration:0.5 delay:3.5 options:UIViewAnimationOptionCurveEaseOut animations:^{
            self.scrollView.left = - kWidth;
        } completion:^(BOOL finished) {
            self.scrollView.left = self.containerView.right;
            self.qyParm_isScrolling = NO;
            kLog(@"---结束滚动--%@---还需要运动个数%ld", first, self.scrollArray.count);
            self.qyParm_topView.hidden = YES;
            self.hidden = YES;
            [self layoutIfNeeded];
            [self qyFunc_startScroll];
        }];
    }];
    
}



- (NSMutableArray *)scrollArray {
    if (!_scrollArray) {
        _scrollArray = [NSMutableArray array];
    }
    return _scrollArray;
}


@end

