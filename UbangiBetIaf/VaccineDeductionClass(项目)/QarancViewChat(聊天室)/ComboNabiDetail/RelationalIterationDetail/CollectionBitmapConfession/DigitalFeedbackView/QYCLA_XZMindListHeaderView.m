
#import "QYCLA_XZMindListHeaderView.h"
#import "QYCLA_MindModel.h"

@interface XZMindNoView : UIView

@property (strong, nonatomic) UIImageView *qyParm_leftImgView;
@property (strong, nonatomic) UILabel *qyParm_leftNameLabel;

@property (strong, nonatomic) UIImageView *qyParm_rigthImgView;
@property (strong, nonatomic) UILabel *qyParm_rigthNameLabel;

@property (strong, nonatomic) UIButton *qyParm_heartbeatView;

- (instancetype)initWithFrame:(CGRect)frame withTag:(NSInteger)tag;

@property (strong, nonatomic) QYCLA_MindModel *model;

@property (copy, nonatomic) void(^qyParm_iconUserAction)(NSString *userId);

@end

@implementation XZMindNoView

- (instancetype)initWithFrame:(CGRect)frame withTag:(NSInteger)tag{
    if (self == [super initWithFrame:frame]) {
        self.tag = tag;
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    float qyParm_imgWH = (48);
    
    float top = (20);
    
    float centertop = (31);
    
    float qyParm_fixMarign = (29);
    
    float qyParm_marign = (14);
    
    NSString *loveImg = kHMD("img_love");

    
    switch (self.tag) {
        case 1:
        case 2:
            qyParm_imgWH = (36);
            top = (16);
            centertop = (25);
            qyParm_fixMarign = (21);
            loveImg = kHMD("icon_love");

            qyParm_marign = (8);
            break;
            
        default:
            break;
    }
    
    NSString *imgName = [NSString stringWithFormat:kHMD("no%ld"),self.tag + 1];

    
    UIImageView *no1ImgBg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:imgName]];
    no1ImgBg.userInteractionEnabled = YES;
    [self addSubview:no1ImgBg];
    
    [no1ImgBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    for (int i = 0; i < 2; i++) {
        UIImageView *qyParm_img = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"img"]];

        [no1ImgBg addSubview:qyParm_img];
        
        [qyParm_img mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.offset(top);
            if (i == 0) {
                make.centerX.equalTo(no1ImgBg).multipliedBy(0.6);
                self.qyParm_leftImgView = qyParm_img;
            } else {
                make.centerX.equalTo(no1ImgBg).multipliedBy(1.4);
                self.qyParm_rigthImgView = qyParm_img;
            }
            make.size.mas_equalTo(CGSizeMake(qyParm_imgWH, qyParm_imgWH));
        }];
    }
    
    UIImageView *loveImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:loveImg]];
    [self addSubview:loveImgView];
    
    [loveImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(no1ImgBg);
        make.top.offset(centertop);
    }];
    
    
    self.qyParm_leftNameLabel = [[UILabel alloc] init];
    self.qyParm_leftNameLabel.text = @"虚位以待";
    self.qyParm_leftNameLabel.textAlignment = NSTextAlignmentCenter;
    self.qyParm_leftNameLabel.textColor = kTitleColor666;
    self.qyParm_leftNameLabel.font = [UIFont systemFontOfSize:12];
    [no1ImgBg addSubview:self.qyParm_leftNameLabel];
    
    self.qyParm_rigthNameLabel = [[UILabel alloc] init];
    self.qyParm_rigthNameLabel.text = @"虚位以待";
    self.qyParm_rigthNameLabel.textAlignment = NSTextAlignmentCenter;
    self.qyParm_rigthNameLabel.textColor = kTitleColor222;
    self.qyParm_rigthNameLabel.font = [UIFont systemFontOfSize:12];
    [no1ImgBg addSubview:self.qyParm_rigthNameLabel];
    
    _qyParm_heartbeatView = [[UIButton alloc] init];
    [self.qyParm_heartbeatView setImage:[UIImage imageNamed:kHMD("icon_love-1")] forState:(UIControlStateNormal)];

    [self.qyParm_heartbeatView setTitle:@" 0" forState:(UIControlStateNormal)];




    [self.qyParm_heartbeatView setTitleColor:kThemeColor forState:(UIControlStateNormal)];
    self.qyParm_heartbeatView.titleLabel.font = [UIFont systemFontOfSize:12];
    [no1ImgBg addSubview:self.qyParm_heartbeatView];
    
    [self.qyParm_leftNameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.qyParm_leftImgView);
       make.top.equalTo(self.qyParm_leftImgView.mas_bottom).offset(qyParm_fixMarign);
        make.width.offset(qyParm_imgWH*1.6);
    }];
    
    [self.qyParm_rigthNameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.qyParm_rigthImgView);
        make.top.equalTo(self.qyParm_rigthImgView.mas_bottom).offset(qyParm_fixMarign);
        make.width.offset(qyParm_imgWH*1.6);
    }];
    
    [self.qyParm_heartbeatView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(no1ImgBg);
        make.bottom.offset(kScaleWidth(-qyParm_marign));
    }];
    
    self.qyParm_leftImgView.userInteractionEnabled = YES;
    [self.qyParm_leftImgView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_tapAction:)]];
    
    self.qyParm_rigthImgView.userInteractionEnabled = YES;
    [self.qyParm_rigthImgView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_tapAction:)]];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_leftImgView qyFunc_cornerAllCornersWithCornerRadius:qyParm_imgWH/2];
        [self.qyParm_rigthImgView qyFunc_cornerAllCornersWithCornerRadius:qyParm_imgWH/2];
    });
}

- (void)setModel:(QYCLA_MindModel *)model {
    _model = model;
    if (model.user_avatar.isNotBlank) {
        [_qyParm_leftImgView qyFunc_setImageWithUrl:model.user_avatar];
    }
    
    if (model.gu_user_avatar.isNotBlank) {
        [_qyParm_rigthImgView qyFunc_setImageWithUrl:model.gu_user_avatar];
    }
    
    _qyParm_leftNameLabel.text = model.user_nickname;
    _qyParm_rigthNameLabel.text = model.gu_user_nickname;


    
    [_qyParm_heartbeatView setTitle:kstrForMat(@" ", model.total_coin) forState:(UIControlStateNormal)];




}

- (void)qyParm_tapAction:(UITapGestureRecognizer *)tap {
    if (_qyParm_iconUserAction) {
        _qyParm_iconUserAction([tap.view isEqual:self.qyParm_rigthImgView] ? self.model.gu_user_id : self.model.user_id);
    }
}


@end

@interface QYCLA_XZMindListHeaderView()

@property (strong ,nonatomic) NSMutableArray<XZMindNoView *> *qyParm_noViews;

@end

@implementation QYCLA_XZMindListHeaderView


- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    UIImageView *no1ImgBg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_bg")]];

    [self addSubview:no1ImgBg];
    [no1ImgBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    NSInteger no = 3;
    MJWeakSelf;
    for (int i = 0; i < no; i++) {
        XZMindNoView *noView = [[XZMindNoView alloc] initWithFrame:CGRectZero withTag:i];
        noView.qyParm_iconUserAction = ^(NSString *userId) {
            [weakSelf psuhUserInfo:userId];
        };
        [self addSubview:noView];
        [self.qyParm_noViews addObject:noView];
    }
    
    XZMindNoView *fistView = self.qyParm_noViews.firstObject;
    [fistView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self).offset(kNavigationBarHeight + kScaleWidth(10));
        make.centerX.equalTo(self);
    }];
    
    NSArray *views = @[self.qyParm_noViews[1],self.qyParm_noViews[2]];
    [views mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:kScaleWidth(28) leadSpacing:kScaleWidth(28) tailSpacing:kScaleWidth(28)];
    
    [views mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_noViews.firstObject.mas_bottom).offset(kScaleWidth(8));
    }];
    
}


- (void)setDatas:(NSArray *)datas {
    _datas = datas;
    
    [self.datas enumerateObjectsUsingBlock:^(QYCLA_MindModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (self.qyParm_noViews.count > idx) {
            self.qyParm_noViews[idx].model = obj;
        }
    }];
    
}

- (NSMutableArray *)qyParm_noViews {
    if (!_qyParm_noViews) {
        _qyParm_noViews = [@[] mutableCopy];
    }
    return _qyParm_noViews;
}

- (void)psuhUserInfo:(NSString *)userId {
    
    if (userId.intValue != 0) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: userId];
    }
}

@end
