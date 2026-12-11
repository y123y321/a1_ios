
#import "QYCLA_XZZoneGiftUserView.h"
#import "HNZoneDetailModel.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_XZZoneGiftUserView ()

@end

@implementation QYCLA_XZZoneGiftUserView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    UIImageView *imdsbg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_default")]];

    [self addSubview:imdsbg];
    
    
    self.qyParm_coronetImgView = [[UIImageView alloc] init];
    [self addSubview:self.qyParm_coronetImgView];
    
    self.qyParm_userIconImgView = [UIImageView new];
    

    [self addSubview:self.qyParm_userIconImgView];
    imdsbg.whc_SizeEqualView(self.qyParm_userIconImgView).whc_CenterToView(CGPointZero, self.qyParm_userIconImgView);
    imdsbg.tag = 999;

    self.qyParm_nikeName = [[UILabel alloc] init];
    self.qyParm_nikeName.text = @"送礼";
    self.qyParm_nikeName.textColor = kThemeColor;
    self.qyParm_nikeName.font = kGlobelRegularFont(10);
    self.qyParm_nikeName.textAlignment = NSTextAlignmentCenter;
    [self addSubview:self.qyParm_nikeName];
    
    [self.qyParm_coronetImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(42), kScaleWidth(42)));
        make.top.centerX.equalTo(self);
    }];
    
    [self.qyParm_userIconImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.qyParm_coronetImgView);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(32), kScaleWidth(32)));
    }];

    
    [self.qyParm_nikeName mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.qyParm_userIconImgView);
        make.top.equalTo(self.qyParm_coronetImgView.mas_bottom).offset(0);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(42), kScaleWidth(18)));
    }];

    [self.qyParm_userIconImgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(16)];
    kCornerViewBorderRadius(self.qyParm_nikeName, kScaleWidth(9), 1, kThemeColor);
}

- (void)setTag:(NSInteger)tag {
    
    if (tag < 3) {
        NSString *imgName = [NSString stringWithFormat:kHMD("img_no.%ld"),tag + 1];


        self.qyParm_coronetImgView.image = [UIImage imageNamed:imgName];
        [self viewWithTag:999].hidden = true;
    }
    
}

- (void)setQyParm_giftModel:(HNZoneDetailGiftModel *)qyParm_giftModel {
    _qyParm_giftModel = qyParm_giftModel;
    
    [self.qyParm_userIconImgView qyFunc_setImageWithUrl:qyParm_giftModel.user_avatar];
    self.qyParm_nikeName.text = qyParm_giftModel.user_nickname;
    self.qyParm_nikeName.textColor = kTitleColor666;
    kCornerViewBorderRadius(self.qyParm_nikeName, 0, 0, [UIColor clearColor]);
}

@end
