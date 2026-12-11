//
//  MyCointFootView.m
//  QYPUCT
//
//  Created by panda on 11/5/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import "MyCointFootView.h"

@interface MyCointFootView ()
@property (nonatomic, weak) YYLabel *qyParm_protocolButton;



@end

@implementation MyCointFootView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.qyParm_selectButton.alpha = 1;
        self.qyParm_protocolButton.alpha = 1;
    }
    return self;
}

-(UIButton *)qyParm_selectButton{
    if (!_qyParm_selectButton) {
        
        UIColor *color = kTitleColor999;
        UIFont *font = kGlobelRegularFont(12);
        UIButton *seleBtn = [UIButton new];
        [seleBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_no")] forState:UIControlStateNormal];

        [seleBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_yes")] forState:UIControlStateSelected];
        
    
        [seleBtn setTitle:@" 我已阅读并同意" forState:UIControlStateNormal];
        [seleBtn setTitleColor:color forState:UIControlStateNormal];
        [seleBtn.titleLabel setFont:font];
        [self addSubview:seleBtn];
        
        _qyParm_selectButton = seleBtn;
        [seleBtn addTarget:self action:@selector(qyParm_click:) forControlEvents:UIControlEventTouchUpInside];
        
        _qyParm_selectButton.selected  = [[NSUserDefaults standardUserDefaults] boolForKey:@"selele_money_key"];
       
        [_qyParm_selectButton mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self).offset(kScaleWidth(12));
            make.left.offset(kScaleWidth(87));
            make.height.offset(kScaleWidth(30));
            
        }];
    }
    return _qyParm_selectButton;
}



-(YYLabel *)qyParm_protocolButton{
    if (!_qyParm_protocolButton) {
        
        
        UIFont *font = kGlobelRegularFont(12);
        
        YYLabel *qyParm_protocolButton = [[YYLabel alloc] init];
        [self addSubview:qyParm_protocolButton];
        _qyParm_protocolButton = qyParm_protocolButton;

        NSMutableAttributedString *phone = [[NSMutableAttributedString alloc] initWithString:@"《充值服务协议》"];
        phone.yy_font = font;
        phone.yy_color = kThemeColor;
        [phone yy_setTextHighlightRange:[phone.string rangeOfString:phone.string] color:kThemeColor backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {

            [QYCLA_YZEGlobalTool qyFunc_pushWebVC:[qyParm_MCORechargePtotocol qyFunc_returnWebUrl]];

        }];
        self.qyParm_protocolButton.textLayout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(kWidth - kMargin16 * 2, MAXFLOAT)] text:phone];
        
        [self.qyParm_protocolButton mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.qyParm_selectButton);
            make.left.equalTo(self.qyParm_selectButton.mas_right).offset(kScaleWidth(3));
        }];

    }
    return _qyParm_protocolButton;
}
-(QYCLA_GradientButton *)qyParm_CZButton{
    if (!_qyParm_CZButton) {
        
        _qyParm_CZButton = [[QYCLA_GradientButton alloc] init];
        _qyParm_CZButton.userInteractionEnabled = false;
        _qyParm_CZButton.qyParm_gradientType = YZEGradientTypeTopToBottom;
        _qyParm_CZButton.qyParm_gradientColorArrays = @[kColor(0xBEBEBE),kColor(0xBEBEBE)];

        _qyParm_CZButton.layer.masksToBounds = true;
        _qyParm_CZButton.layer.cornerRadius = kScaleWidth(18);
        [_qyParm_CZButton setTitle:@"立即支付" forState:UIControlStateNormal];
        [_qyParm_CZButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        _qyParm_CZButton.titleLabel.font = kGlobelRegularFont(16);
        
        [self addSubview:_qyParm_CZButton];
                
        [_qyParm_CZButton mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.qyParm_selectButton.mas_bottom).offset(kScaleWidth(6));
            make.centerX.equalTo(self);
            make.width.mas_equalTo(kScaleWidth(315));
            make.height.mas_equalTo(kScaleWidth(36));
        }];
    }
    return _qyParm_CZButton;
}

- (void)qyParm_click:(UIButton *)sender {
   
    sender.selected = !sender.selected;
    [[NSUserDefaults standardUserDefaults] setBool:sender.selected forKey:@"selele_money_key"];
    [[NSUserDefaults standardUserDefaults] synchronize];
   
}
@end
