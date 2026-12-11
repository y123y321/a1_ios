
#import "QYCLA_XZZoneTagHeaderView.h"
#import "QYCLA_TagViewModel.h"


@interface QYCLA_XZZoneTagHeaderView ()

@property (strong, nonatomic) UIImageView *qyParm_bgImgView;

@property (strong, nonatomic) UIImageView *qyParm_leftImgView;

@property (strong, nonatomic) UIImageView *qyParm_maskView;

@property (strong, nonatomic) UILabel *titleLabel;

@property (strong, nonatomic) UILabel *bottomTitleLabel;

@property (strong, nonatomic) UILabel *qyParm_numCountLabel;

@property (strong, nonatomic) UILabel *qyParm_xzTextLabel;

@property (strong, nonatomic) UILabel *bottomLabel;

@end

@implementation QYCLA_XZZoneTagHeaderView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.qyParm_bgImgView = [[UIImageView alloc] init];
    [self addSubview:self.qyParm_bgImgView];
    
    self.qyParm_maskView = [[UIImageView alloc] init];
    self.qyParm_maskView.hidden = true;
    self.qyParm_maskView.backgroundColor = kRGBColor(0x000000, 0.2);
    [self.qyParm_bgImgView addSubview:self.qyParm_maskView];
    
    self.qyParm_leftImgView = [[UIImageView alloc] init];
    [self.qyParm_bgImgView addSubview:self.qyParm_leftImgView];
    
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.textColor = kColor(0xffffff);
    self.titleLabel.font = kGlobelRegularFont(16);
    [self.qyParm_bgImgView addSubview:self.titleLabel];
    
    self.qyParm_numCountLabel = [[UILabel alloc] init];
    self.qyParm_numCountLabel.textColor = kRGBColor(0xffffff, 0.8);
    self.qyParm_numCountLabel.font = kGlobelRegularFont(14);
    [self.qyParm_bgImgView addSubview:self.qyParm_numCountLabel];
    
    self.bottomTitleLabel = [[UILabel alloc] init];
    self.bottomTitleLabel.textColor = kRGBColor(0xffffff, 1);
    self.bottomTitleLabel.font = kGlobelMediumFont(17);
    self.bottomTitleLabel.alpha = 0;
    [self.qyParm_bgImgView addSubview:self.bottomTitleLabel];
    
    self.qyParm_xzTextLabel = [[UILabel alloc] init];
    self.qyParm_xzTextLabel.textColor = kColor(0xffffff);
    self.qyParm_xzTextLabel.font = kGlobelRegularFont(36);
    self.qyParm_xzTextLabel.alpha = 0;
    [self.qyParm_leftImgView addSubview:self.qyParm_xzTextLabel];
    
    self.bottomLabel = [[UILabel alloc] init];
    self.bottomLabel.backgroundColor = [UIColor whiteColor];
    [self.qyParm_bgImgView addSubview:self.bottomLabel];
    
    
    
    CGFloat leftWH = kScaleWidth(72);
    
    kCornerViewBorderRadius(self.qyParm_leftImgView, 10, 1, [UIColor whiteColor]);
    
    [self.qyParm_bgImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    [self.qyParm_leftImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_bgImgView).multipliedBy(1.25);
        make.size.mas_equalTo(CGSizeMake(leftWH, leftWH));
        make.left.offset(kMargin16);
    }];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_leftImgView.mas_right).offset(kMargin16);
        make.centerY.equalTo(self.qyParm_leftImgView).multipliedBy(0.9);
    }];
    
    [self.qyParm_numCountLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.titleLabel);
        make.top.equalTo(self.titleLabel.mas_bottom).offset(5);
    }];
    
    
    [self.bottomTitleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.bottom.offset(-28);
    }];
    
    [self.qyParm_xzTextLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.qyParm_leftImgView);
    }];
    
    [self.bottomLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.qyParm_bgImgView);
        make.bottom.offset(10);
        make.height.offset(20);
    }];
    
    [self.qyParm_maskView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.qyParm_bgImgView);
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.bottomLabel qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:12];
    });
}

- (void)setModel:(XZTagModel *)model {
    _model = model;
    
    if (model.short_posts_tag_bg.isNotBlank) {
        self.qyParm_maskView.hidden = false;
        [self.qyParm_bgImgView sd_setImageWithURL:[NSURL URLWithString:model.short_posts_tag_bg] completed:^(UIImage * _Nullable image, NSError * _Nullable error, SDImageCacheType cacheType, NSURL * _Nullable imageURL) {
            self.qyParm_bgImgView.image = [UIImage qyFunc_boxblurImage:image withBlurNumber:2.5];
        }];
        
        [self.qyParm_leftImgView qyFunc_setImageWithUrl:model.short_posts_tag_img];
    } else {
        self.qyParm_maskView.hidden = true;
        NSArray *imgs = [QYCLA_YZEGlobalTool getTagBg];
        self.qyParm_leftImgView.image = imgs.firstObject;
        self.qyParm_bgImgView.image = imgs.lastObject;
        self.qyParm_xzTextLabel.text = [model.short_posts_tag_text substringWithRange:NSMakeRange(0, 1)];
        self.qyParm_xzTextLabel.alpha = 1;
    }
    
    
    self.titleLabel.text = model.short_posts_tag_text;
    self.qyParm_numCountLabel.text = kstrForMat(model.short_posts_num, @"条动态");
    self.bottomTitleLabel.text = model.short_posts_tag_text;
}

- (void)hide {
    [UIView animateWithDuration:0.5 animations:^{
        self.qyParm_leftImgView.alpha = 0;
        self.titleLabel.alpha = 0;
        self.qyParm_numCountLabel.alpha = 0;
        self.bottomTitleLabel.alpha = 1;
    }];
}

- (void)show {
    [UIView animateWithDuration:0.5 animations:^{
        self.qyParm_leftImgView.alpha = 1;
        self.titleLabel.alpha = 1;
        self.qyParm_numCountLabel.alpha = 1;
        self.bottomTitleLabel.alpha = 0;
    }];
}

@end
