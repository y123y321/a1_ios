
#import "QYCLA_RechargeSucessCell.h"

@interface QYCLA_RechargeSucessCell ()

@property (strong, nonatomic) UIImageView *qyParm_topImgView;

@property (strong, nonatomic) UILabel *qyParm_titleLab;

@end

@implementation QYCLA_RechargeSucessCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    UIImageView *qyParm_bgImgView = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("frist_bg")]];

    [self.contentView addSubview:qyParm_bgImgView];
    
    [qyParm_bgImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self);
        make.size.mas_offset(CGSizeMake(kScaleWidth(66), kScaleWidth(72)));
    }];
    
    self.qyParm_topImgView = [[UIImageView alloc] init];
    [self.contentView addSubview:self.qyParm_topImgView];
    
    [self.qyParm_topImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(qyParm_bgImgView.mas_top).offset(-10);
        make.centerX.equalTo(qyParm_bgImgView);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(49), kScaleWidth(49)));
    }];
    
    self.qyParm_titleLab = [[UILabel alloc] init];
    self.qyParm_titleLab.font = kGlobelRegularFont(11);
    self.qyParm_titleLab.textColor = [UIColor whiteColor];
    self.qyParm_titleLab.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:self.qyParm_titleLab];
    
    
    [self.qyParm_titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.offset(-5);
        make.left.right.equalTo(qyParm_bgImgView);
    }];
}

- (void)setQyParm_dict:(NSDictionary *)qyParm_dict {
    _qyParm_dict = qyParm_dict;
    
    [self.qyParm_topImgView qyFunc_setImageWithUrl:qyParm_dict[kHMD("icon")]];

    self.qyParm_titleLab.text = qyParm_dict[kHMD("name")];


    
}

@end
