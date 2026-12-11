
#import "QYCLA_XZConfessionDetailHeaderView.h"
#import "QYCLA_XZLevelLabelView.h"
#import "QYCLA_ConfessionModel.h"
#import "QYCLA_AvatarView.h"

#import "QYCLA_XZTimeCountdown.h"
#import "UIView+ZHNFirework.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_XZConfessionDetailHeaderView ()


@property (strong, nonatomic) QYCLA_AvatarView *qyParm_leftImgBtn;
@property (strong, nonatomic) UILabel *qyParm_leftNickLabel;
@property (strong, nonatomic) QYCLA_XZLevelLabelView *qyParm_leftLevelView;

@property (strong, nonatomic) QYCLA_AvatarView *qyParm_rigthImgBtn;
@property (strong, nonatomic) UILabel *qyParm_rigthNickLabel;
@property (strong, nonatomic) QYCLA_XZLevelLabelView *qyParm_rigthLevelView;

@property (strong, nonatomic) UIImageView *centerImgView;

@property (strong, nonatomic) UILabel *qyParm_timeLabel;

@property (strong, nonatomic) UILabel *qyParm_contenLabel;

@property (strong, nonatomic) UIButton *qyParm_commentBtn;

@property (strong, nonatomic) UIButton *qyParm_likeBtn;

@property (strong, nonatomic) UIButton *qyParm_countdownBtn;



@end

@implementation QYCLA_XZConfessionDetailHeaderView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self setupUI];
        self.backgroundColor = [UIColor clearColor];
    }
    return self;
}

- (void)setupUI {
    
    float margin = kScaleWidth(16);
    
    UIView *bgcontentView = [[UIView alloc] init];
    [self addSubview:bgcontentView];
    bgcontentView.backgroundColor = kWhiteColor;
    bgcontentView.layer.cornerRadius = kScaleWidth(12);
    bgcontentView.layer.masksToBounds = true;
    [bgcontentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self);
        make.left.offset(kScaleWidth(16));
        make.height.offset(kScaleWidth(259));
        make.width.offset(kScaleWidth(343));
    }];

    
    UIView *bottomView = [[UIView alloc] init];
    [bgcontentView addSubview:bottomView];
    
    [bottomView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.left.right.equalTo(bgcontentView);
        make.height.offset(kScaleWidth(42));
    }];

    
    UIView *contentView = [[UIView alloc] init];
    [bgcontentView addSubview:contentView];

    [contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.right.left.equalTo(bgcontentView);
        make.bottom.equalTo(bottomView.mas_top);
    }];
    
    
    
    UIView *qyParm_lineView = [[UIView alloc] init];
    qyParm_lineView.backgroundColor = kColor(0xf4f5fa);
    [bottomView addSubview:qyParm_lineView];
    
    [qyParm_lineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(bottomView);
        make.height.offset(1);
    }];

    
    
    UIImageView *qyParm_bgImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@""]];




    [contentView addSubview:qyParm_bgImgView];
    
    [qyParm_bgImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(contentView);
    }];
    
    UIImageView *centerBgimg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@""]];




    [contentView addSubview:centerBgimg];
    
    [centerBgimg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(contentView);
        make.top.equalTo(contentView);
    }];
    
    
    
    self.qyParm_timeLabel = [[UILabel alloc] init];
    self.qyParm_timeLabel.textColor = kTitleColor666;
    self.qyParm_timeLabel.font = kGlobelRegularFont(12);
    [contentView addSubview:self.qyParm_timeLabel];
    
    [self.qyParm_timeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(margin);
        make.top.offset(kScaleWidth(9));
    }];
    
    self.qyParm_leftImgBtn = [[QYCLA_AvatarView alloc] init];
    self.qyParm_leftImgBtn.userInteractionEnabled = YES;
    [self.qyParm_leftImgBtn addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_tapAction:)]];
    [contentView addSubview:self.qyParm_leftImgBtn];
    
    float qyParm_iconWH = kScaleWidth(65);
    [self.qyParm_leftImgBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_timeLabel.mas_bottom).offset(margin);
        make.centerX.equalTo(contentView).multipliedBy(0.45);
        make.size.mas_equalTo(CGSizeMake(qyParm_iconWH, qyParm_iconWH));
    }];
    
    
    self.centerImgView = [[UIImageView alloc] init];
    [contentView addSubview:self.centerImgView];
    
    float qyParm_lwWH = kScaleWidth(58);
    [self.centerImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(contentView);
        make.top.equalTo(self.qyParm_leftImgBtn).offset(kScaleWidth(5));
        make.size.mas_equalTo(CGSizeMake(qyParm_lwWH, qyParm_lwWH));
    }];
    
    NSArray *qyParm_imgArr = @[[UIImage imageNamed:kHMD("icon_send")],[UIImage imageNamed:kHMD("icon_closed")]];

    
    [qyParm_imgArr enumerateObjectsUsingBlock:^(UIImage *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        UIImageView *qyParm_imgView = [[UIImageView alloc] initWithImage:obj];
        [contentView addSubview:qyParm_imgView];
        [qyParm_imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.centerImgView);
            if (idx == 0) {
                make.right.equalTo(self.centerImgView.mas_left).offset(kScaleWidth(-8));
            } else {
                make.left.equalTo(self.centerImgView.mas_right).offset(kScaleWidth(8));
            }
        }];
    }];
    
    
    self.qyParm_leftNickLabel = [[UILabel alloc] init];
    
    self.qyParm_leftNickLabel.textColor = kTitleColor222;
    self.qyParm_leftNickLabel.font = kGlobelRegularFont(12);
    [contentView addSubview:self.qyParm_leftNickLabel];
    
    [self.qyParm_leftNickLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.qyParm_leftImgBtn);
        make.top.equalTo(self.qyParm_leftImgBtn.mas_bottom).offset(kScaleWidth(3));
    }];
    
    self.qyParm_leftLevelView = [[QYCLA_XZLevelLabelView alloc] init];
    
    [contentView addSubview:self.qyParm_leftLevelView];
    
    [self.qyParm_leftLevelView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.qyParm_leftImgBtn);
        make.top.equalTo(self.qyParm_leftNickLabel.mas_bottom).offset(kScaleWidth(3));
        make.width.offset(0);
        make.height.offset(kScaleWidth(30));
    }];
    
    
    
    self.qyParm_rigthImgBtn = [[QYCLA_AvatarView alloc] init];
    self.qyParm_rigthImgBtn.userInteractionEnabled = YES;
    [self.qyParm_rigthImgBtn addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_tapAction:)]];
    [contentView addSubview:self.qyParm_rigthImgBtn];
    
    [self.qyParm_rigthImgBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(_qyParm_leftImgBtn);
        make.centerX.equalTo(contentView).multipliedBy(1.55);
        make.size.mas_equalTo(CGSizeMake(qyParm_iconWH, qyParm_iconWH));
    }];
    
    self.qyParm_rigthNickLabel = [[UILabel alloc] init];
    
    self.qyParm_rigthNickLabel.textColor = kTitleColor222;
    self.qyParm_rigthNickLabel.font = kGlobelRegularFont(12);
    [contentView addSubview:self.qyParm_rigthNickLabel];
    
    [self.qyParm_rigthNickLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.qyParm_rigthImgBtn);
        make.top.equalTo(self.qyParm_rigthImgBtn.mas_bottom).offset(kScaleWidth(3));
    }];
    
    self.qyParm_rigthLevelView = [[QYCLA_XZLevelLabelView alloc] init];
    
    [contentView addSubview:self.qyParm_rigthLevelView];
    
    [self.qyParm_rigthLevelView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.qyParm_rigthImgBtn);
        make.top.equalTo(self.qyParm_rigthNickLabel.mas_bottom).offset(kScaleWidth(3));
        make.width.offset(0);
        make.height.offset(kScaleWidth(30));
    }];
    
    UILabel *tipOneLabel = [[UILabel alloc] init];
    tipOneLabel.textColor = kColor(0x2b273a);
    tipOneLabel.font = kGlobelRegularFont(14);
    tipOneLabel.text = @"对TA说: ";
    [contentView addSubview:tipOneLabel];
    
    [tipOneLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_timeLabel);
        make.bottom.offset(kScaleWidth(-20));
    }];
    
    self.qyParm_contenLabel = [[UILabel alloc] init];
    self.qyParm_contenLabel.textColor = kTitleColor222;
    self.qyParm_contenLabel.font = kGlobelRegularFont(14);
    self.qyParm_contenLabel.backgroundColor = kThemeAlphaColor( 0.15);
    self.qyParm_contenLabel.textAlignment = NSTextAlignmentCenter;
    [contentView addSubview:self.qyParm_contenLabel];
    
    [self.qyParm_contenLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(tipOneLabel);
        make.left.equalTo(tipOneLabel.mas_right).offset(kScaleWidth(3));
        make.height.offset(kScaleWidth(30));
        make.width.offset(kScaleWidth(55));
    }];
    
    
    
    NSArray<NSString *> *leftImgName = @[kHMD("timeline_comment"),kHMD("timeline_praise_no")];

    for (int i = 0; i < leftImgName.count; i++) {
        UIButton *button = [[UIButton alloc] init];
        [button setImage:[QYCLA_Image qyFunc_imageNamed:leftImgName[i]] forState:(UIControlStateNormal)];
        [button setTitleColor:kTitleColor999 forState:(UIControlStateNormal)];
        button.titleLabel.font = kGlobelRegularFont(14);
        if ([leftImgName[i] containsString:@"no"]) {




            [button setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("timeline_praise_yes")] forState:UIControlStateSelected];

            [button setTitleColor:kColor(0x333333) forState:(UIControlStateSelected)];
            [button setTitleColor:kColor(0x333333) forState:(UIControlStateNormal)];
            [button addTarget:self action:@selector(buttonClick:) forControlEvents:(UIControlEventTouchUpInside)];
            self.qyParm_likeBtn = button;
        } else {
            self.qyParm_commentBtn = button;
        }
        
        [bottomView addSubview:button];
    }
    
    NSArray *arr = @[self.qyParm_commentBtn,self.qyParm_likeBtn];
    
    [arr mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
    [arr mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(42));
    }];
    
    [self.qyParm_commentBtn setTitle:@" 评论" forState:(UIControlStateNormal)];
    [self.qyParm_likeBtn setTitle:@" 0" forState:(UIControlStateNormal)];




    
    CGSize countdownSize = CGSizeMake(kScaleWidth(74), kScaleWidth(21));
    UIImage *qyParm_bgImg = [UIImage qyFunc_gradientColorImageFromColors:@[kThemeColor2,kThemeColor3] qyParm_gradientType:(GradientTypeLeftToRight) imgSize:countdownSize];
    
    self.qyParm_countdownBtn = [[UIButton alloc] init];
    [self.qyParm_countdownBtn setBackgroundImage:qyParm_bgImg forState:(UIControlStateNormal)];
    [self.qyParm_countdownBtn setImage:[UIImage imageNamed:kHMD("icon_countdown")] forState:(UIControlStateNormal)];

    [self.qyParm_countdownBtn setTitle:kHMD("   ") forState:(UIControlStateNormal)];

    [self.qyParm_countdownBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    self.qyParm_countdownBtn.titleLabel.font = kGlobelRegularFont(12);
    [contentView addSubview:self.qyParm_countdownBtn];
    
    [self.qyParm_countdownBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(countdownSize);
        make.right.offset(-margin/2);
        make.centerY.equalTo(self.qyParm_timeLabel);
    }];
    
    UIView *view123 = [[UIView alloc]init];
    view123.tag = 888123;
    view123.backgroundColor = [UIColor clearColor];
    [self addSubview:view123];
    view123.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_BottomSpace(0).whc_Height(kScaleWidth(45));
    UIImage *flipImage = kIMAGEMake(kHMD("skill_pingjia_bottom"));

    UIImage *fimg1 = [UIImage imageWithCGImage:flipImage.CGImage scale:flipImage.scale orientation:UIImageOrientationDownMirrored];
    UIImageView *img = [[UIImageView alloc]initWithImage:fimg1];
    [view123 addSubview:img];
    img.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(0).whc_Height(kScaleWidth(18));

    
    UILabel *lab1 = [UILabel new];
    lab1.textColor = kTitleColor222;
    lab1.font = kGlobelMediumFont(14);
    lab1.text = @"    全部评论";
    [view123 addSubview:lab1];
    lab1.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(kScaleWidth(12)).whc_BottomSpace(0);
    lab1.backgroundColor = kWhiteColor;

    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        [self.qyParm_countdownBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(2)];
    });
}


- (void)setModel:(QYCLA_ConfessionModel *)model {
    _model = model;
    
    [_qyParm_leftImgBtn qyFunc_setViewDataWithAvatarUrl:model.user_avatar decorationUrl:model.user_frame_source];
    _qyParm_leftNickLabel.text = model.user_nickname;
    [_qyParm_leftLevelView setLevle:model.user_rich_level qyParm_user_charm_level:model.user_charm_level KnighthoodUrl:model.user_nobility_source qyParm_userNum:model.user_number role:@"" medal:@"" qyParm_isNew:@""];




    
    [_qyParm_rigthImgBtn qyFunc_setViewDataWithAvatarUrl:model.get_user_avatar decorationUrl:model.get_user_frame_source];
    _qyParm_rigthNickLabel.text = model.get_user_nickname;
    [_qyParm_rigthLevelView setLevle:model.get_user_rich_level qyParm_user_charm_level:model.get_user_charm_level KnighthoodUrl:model.get_user_nobility_source qyParm_userNum:model.get_user_number role:@"" medal:@"" qyParm_isNew:@""];




    
    [self.qyParm_leftLevelView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.width.offset(self.qyParm_leftLevelView.width);
    }];
    
    [self.qyParm_rigthLevelView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.width.offset(self.qyParm_rigthLevelView.width);
    }];
    
    [self.centerImgView qyFunc_setImageWithUrl:model.love_wall_gift_logo];
    _qyParm_timeLabel.text = [model.love_wall_create_time qyFunc_returnChatDateFromTimeStamp];
    _qyParm_contenLabel.text = model.love_wall_content;
    
    [_qyParm_contenLabel mas_updateConstraints:^(MASConstraintMaker *make) {
        make.width.offset([_qyParm_contenLabel.text widthForFont:kGlobelRegularFont(14)] + 30);
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_contenLabel qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_contenLabel.height/2];
    });
    
    [self layoutIfNeeded];
    
    [_qyParm_likeBtn setTitle:kstrForMat(@" ", model.love_wall_like_number) forState:(UIControlStateNormal)];




    
    NSString *desc = model.love_wall_comment_number.intValue == 0 ? @" 评论" : kstrForMat(@" ", model.love_wall_comment_number);
    [self.qyParm_commentBtn setTitle:desc forState:(UIControlStateNormal)];
    
    self.qyParm_likeBtn.selected = [model.my_like_flg isEqualToString:@"Y"] ? YES : NO;




    
    [self.qyParm_countManger StarTime:model.love_wall_surplus_time.intValue qyParm_timeCallBack:^(NSString * _Nonnull time) {
        
        time = [time stringByReplacingOccurrencesOfString:@"时" withString:@":"];
        time = [time stringByReplacingOccurrencesOfString:@"分" withString:@":"];
        time = [time stringByReplacingOccurrencesOfString:@"秒" withString:@""];
        
        [self.qyParm_countdownBtn setTitle:kstrForMat(@" ", time) forState:(UIControlStateNormal)];




    } type:(XZTimeCountdownTimeTypeHHMMSS)];
}


- (void)qyParm_tapAction:(UITapGestureRecognizer *)tap {
    
    if (_qyParm_iconUserAction) {
        _qyParm_iconUserAction([tap.view isEqual:self.qyParm_rigthImgBtn] ? self.model.get_user_id : self.model.user_id);
    }
}

- (void)buttonClick:(UIButton *)sender {
    
    QYCLA_ConfessionModel *commentsModel = self.model;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("love_wall_id")] = commentsModel.love_wall_id;

    parameters[kHMD("add_flg")] = [commentsModel.my_like_flg isEqualToString:@"Y"] ? @"N" : @"Y";




    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/like") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSInteger count = [commentsModel.love_wall_like_number integerValue];
        
        if ([commentsModel.my_like_flg isEqualToString:@"Y"]) {




            count--;
            commentsModel.my_like_flg = @"N";




        } else {
            count++;
            commentsModel.my_like_flg = @"Y";




        }
        
        commentsModel.love_wall_like_number = @(count).stringValue;
        
        self.qyParm_likeBtn.selected = [commentsModel.my_like_flg isEqualToString:@"Y"] ? YES : NO;




        [self.qyParm_likeBtn setTitle:kstrForMat(@" ", commentsModel.love_wall_like_number) forState:(UIControlStateNormal)];




        if (self.qyParm_likeBtn.selected) {
            [self.qyParm_likeBtn qyFunc_fireInTheHole];
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
    
    
    
}


- (QYCLA_XZTimeCountdown *)qyParm_countManger {
    if (!_qyParm_countManger) {
        _qyParm_countManger = [[QYCLA_XZTimeCountdown alloc] init];
    }
    return _qyParm_countManger;
}

@end
