
#import "QYCLA_XZSliderView.h"
#import "QYCLA_PublicLabel.h"
#import <ASValueTrackingSlider.h>


@interface QYCLA_XZSliderView ()

@property(strong, nonatomic) QYCLA_PublicLabel *titleLabel;

@property(strong, nonatomic) QYCLA_PublicLabel *minLabel;

@property(strong, nonatomic) QYCLA_PublicLabel *maxLabel;

@property(strong, nonatomic) PublicButton *qyParm_sureButton;

@property(strong, nonatomic) ASValueTrackingSlider *qyParm_slider;

@end

@implementation QYCLA_XZSliderView

- (instancetype)init {
    
    if (self == [super init]) {
        
        self.frame = CGRectMake(0, 0, kWidth, 230);
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    self.backgroundColor = [UIColor whiteColor];
    
    _titleLabel = [[QYCLA_PublicLabel alloc] init];
    _titleLabel.font = [UIFont systemFontOfSize:16];
    _titleLabel.text = @"选择退款金额";
    [self addSubview:_titleLabel];
    
    _minLabel = [[QYCLA_PublicLabel alloc] init];
    _minLabel.text = kstrForMat(@"0", kCoinNameTechnician);


    _minLabel.font = [UIFont systemFontOfSize:14];
    [self addSubview:_minLabel];
    
    _maxLabel = [[QYCLA_PublicLabel alloc] init];
    _maxLabel.font = [UIFont systemFontOfSize:14];
    [self addSubview:_maxLabel];
    
    _qyParm_slider = [[ASValueTrackingSlider alloc] init];
    
    _qyParm_slider.popUpViewCornerRadius = 0.0;
    [_qyParm_slider setMaxFractionDigitsDisplayed:0];
    _qyParm_slider.popUpViewColor = kThemeColor;
    _qyParm_slider.font = [UIFont fontWithName:kHMD("GillSans-Bold") size:22];

    _qyParm_slider.textColor = [UIColor whiteColor];
    [self addSubview:_qyParm_slider];
    
    _qyParm_sureButton = [[PublicButton alloc] init];
    _qyParm_sureButton.height = 44;
    [_qyParm_sureButton addTarget:self action:@selector(sureAction:) forControlEvents:(UIControlEventTouchUpInside)];
    
    [_qyParm_sureButton setTitle:@"确认" forState:(UIControlStateNormal)];

    [self addSubview:_qyParm_sureButton];
    
    [_titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(25);
        make.centerX.equalTo(self);
    }];
    
    [_minLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(_titleLabel.mas_bottom).offset(35);
        make.left.offset(15);
    }];
    
    [_maxLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(_minLabel);
        make.right.offset(-15);
    }];
    
    [_qyParm_slider mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(_minLabel);
        make.left.equalTo(_minLabel.mas_right).offset(5);
        make.right.equalTo(_maxLabel.mas_left).offset(-5);
    }];
    
    [_qyParm_sureButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.width.offset(kWidth * 0.8);
        make.top.equalTo(_qyParm_slider.mas_bottom).offset(30);
        make.height.offset(44);
    }];
    
}

- (void)setMaxStr:(NSString *)maxStr {
    _maxStr = maxStr;
    self.qyParm_slider.maximumValue = maxStr.intValue;
    _maxLabel.text = kstrForMat(maxStr, kCoinNameTechnician);
}

- (void)sureAction:(UIButton *)sender {
    if (_qyParm_tkMoenyCallBack) {
        _qyParm_tkMoenyCallBack(@(round(_qyParm_slider.value)).stringValue);
    }
}

@end
