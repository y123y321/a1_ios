//
//  QYCLA_NewMyDotBottomView.m
//  QYPUCT
//
//  Created by mac on 2023/10/15.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_NewMyDotInputView.h"

@interface QYCLA_NewMyDotInputView ()<UITextFieldDelegate>

@property (nonatomic, weak) UILabel *exchangeTitleLab;
@property (nonatomic, weak) UITextField *field;

@property (nonatomic, weak) UIImageView *rightImageView;
@end

@implementation QYCLA_NewMyDotInputView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self qyFunc_setUpView];
    }
    return self;
}


- (void)qyFunc_setUpView {
    UILabel *exchangeTitleLab = [[UILabel alloc] init];
    exchangeTitleLab.textColor = kColor(0x2B273A);
    exchangeTitleLab.font = kGlobelMediumFont(17);
    exchangeTitleLab.text = [NSString stringWithFormat:@"自定义兑换%@",kDotName];
//    titleLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:exchangeTitleLab];
    self.exchangeTitleLab = exchangeTitleLab;
    [self.exchangeTitleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self).offset(kScaleWidth(15));
        make.top.equalTo(self);
        make.height.mas_equalTo(kScaleWidth(24));
    }];
    
    UITextField *field = [[UITextField alloc] init];
    field.font = kGlobelRegularFont(13);
    field.keyboardType = UIKeyboardTypeNumberPad;
    field.textColor = kTitleColor222;
    field.leftViewMode = UITextFieldViewModeAlways;
    field.backgroundColor = UIColor.whiteColor;
    field.layer.cornerRadius = kScaleWidth(5);
    field.placeholder = [NSString stringWithFormat:@"填写兑换的%@数额",kDotName];
    field.delegate = self;
    [field addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
    UIView *leftView = [[UIView alloc] init];
    leftView.frame = CGRectMake(0, 0, kScaleWidth(10), kScaleWidth(55));
    field.leftView = leftView;
    
    [self addSubview:field];
    self.field = field;
    
    [self.field mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.equalTo(self.exchangeTitleLab.mas_bottom).offset(kScaleWidth(10));
        make.width.mas_equalTo(kScaleWidth(345));
        make.height.mas_equalTo(kScaleWidth(55));
    }];
    
}

- (void)setPlaceholder:(NSString *)str{
    
    self.field.placeholder = str;
    
}

- (void)textFieldDidChange:(UITextField *)textField{
    if(textField.text.length > 0){
        textField.font = kGlobelMediumFont(17);
    }else{
        textField.font = kGlobelRegularFont(13);
    }
}


- (void)textFieldDidEndEditing:(UITextField *)textField{
    if(self.qyParm_endEditHandler){
        self.qyParm_endEditHandler(textField.text);
    }
}

@end
