//
//  QYCLA_PatterSeleteRetionView.m
//  QYPUCT
//
//  Created by panda on 20/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "QYCLA_PatterSeleteRetionView.h"
#import "BindInfoModel.h"

@interface QYCLA_PatterSeleteRetionView ()
@property(nonatomic, strong) UILabel *leftLab;
@property(nonatomic, strong) UILabel *rightLab;
@property(nonatomic, strong) UILabel *emptyLab;

@property (nonatomic, strong) QYCLA_BUserImageView *leftImageView;
@property (nonatomic, strong) QYCLA_BUserImageView *rightImageView;
@end
@implementation QYCLA_PatterSeleteRetionView


-(instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]){
        
        [self initView];
        
    }
    return self;
}
-(void)initView{
    
    UIView * alphaView = [[UIView alloc] init];
    alphaView.backgroundColor = kRGBColor(0x000000, 0.3);
    [self addSubview:alphaView];
    alphaView.frame = self.bounds;
    [alphaView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(alphaClick)]];
    
    
    UIView * contView = [[UIView alloc] init];
    [self addSubview:contView];
    
    [contView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(kScaleWidth(280));
        make.height.mas_equalTo(kScaleWidth(230));
        make.center.equalTo(self);
    }];
    
    UIImageView *contViewBg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"patter_relation_title"]];
    contViewBg.contentMode = UIViewContentModeScaleAspectFill;
    [contView addSubview:contViewBg];
    [contViewBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(contView);
    }];
    
    UILabel *titleLab = [[UILabel alloc] init];
    titleLab.textColor = [UIColor whiteColor];
    titleLab.font = kGlobelMediumFont(14);
    titleLab.textAlignment = NSTextAlignmentCenter;
    titleLab.text = @"关系设置中";
    [contView addSubview:titleLab];
    [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kScaleWidth(7));
        make.centerX.equalTo(contView);
    }];
    
    [contView addSubview:self.leftImageView];
    [self.leftImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.mas_equalTo(kScaleWidth(50));
        make.centerX.equalTo(contView).offset(kScaleWidth(60));
        make.bottom.mas_equalTo(-kScaleWidth(40));
    }];
    
    
    [contView addSubview:self.rightImageView];
    [self.rightImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.mas_equalTo(kScaleWidth(50));
        make.centerX.equalTo(self).offset(-kScaleWidth(60));
        make.bottom.mas_equalTo(-kScaleWidth(40));
    }];
    
    [contView addSubview:self.leftLab];
    [self.leftLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.leftImageView.mas_bottom);
        make.centerX.mas_equalTo(self.leftImageView);
        make.height.mas_equalTo(kScaleWidth(24));
    }];
    
    [contView addSubview:self.rightLab];
    [self.rightLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.rightImageView.mas_bottom);
        make.centerX.mas_equalTo(self.rightImageView);
        make.height.mas_equalTo(kScaleWidth(24));
    }];
    
    UIView *line = [[UIView alloc] init];
    line.backgroundColor = kColor(0x292676);
    [contView addSubview:line];
    [line mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(kScaleWidth(0.5));
        make.bottom.mas_equalTo(self.leftImageView.mas_top).offset(-kScaleWidth(10));
        make.left.mas_equalTo(kScaleWidth(8));
        make.right.mas_equalTo(-kScaleWidth(8));
    }];
    
    
    [contView addSubview:self.emptyLab];
    [self.emptyLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(contView);
        make.top.mas_equalTo(titleLab.mas_bottom).offset(kScaleWidth(4));
        make.bottom.mas_equalTo(line.mas_top);
    }];
  
    self.leftLab.text = @"";
    self.rightLab.text = @"";
}

-(void)setArray:(NSArray *)array{
    
    if (array.count == 2){
        BindingUsers *users = [array ls_objectAtIndex:0];
        BindingUsers *users01 = [array ls_objectAtIndex:1];
        
        self.leftLab.text = users.nickname;
        self.rightLab.text = users01.nickname;
        [self.leftImageView qyFunc_setImagePlaceWithUrl:users.avatar];
        [self.rightImageView qyFunc_setImagePlaceWithUrl:users01.avatar];
    }
}
-(void)alphaClick{
    self.hidden = true;
}

-(UILabel *)leftLab{
    if (!_leftLab){
        _leftLab = [[UILabel alloc] init];
        _leftLab.textColor = [UIColor whiteColor];
        _leftLab.font = kGlobelRegularFont(12);
        _leftLab.textAlignment = NSTextAlignmentCenter;
    }
    return _leftLab;
}
-(UILabel *)rightLab{
    if (!_rightLab){
        _rightLab = [[UILabel alloc] init];
        _rightLab.textColor = [UIColor whiteColor];
        _rightLab.font = kGlobelRegularFont(12);
        _rightLab.textAlignment = NSTextAlignmentCenter;
    }
    return _rightLab;
}

-(UILabel *)emptyLab{
    if (!_emptyLab){
        _emptyLab = [[UILabel alloc] init];
        _emptyLab.textColor = [UIColor whiteColor];
        _emptyLab.font = kGlobelMediumFont(17);
        _emptyLab.textAlignment = NSTextAlignmentCenter;
        _emptyLab.numberOfLines = 0;
        _emptyLab.text = @"主持人正在为你们\n选择关系~";
    }
    return _emptyLab;
}


-(QYCLA_BUserImageView *)leftImageView{
    if (!_leftImageView){
        _leftImageView = [[QYCLA_BUserImageView alloc] init];
        _leftImageView.layer.masksToBounds = YES;
        _leftImageView.backgroundColor = [UIColor whiteColor];
        _leftImageView.layer.cornerRadius = kScaleWidth(50) * 0.5;
        _leftImageView.contentMode = UIViewContentModeScaleAspectFill;
    }
    return _leftImageView;
}

-(QYCLA_BUserImageView *)rightImageView{
    if (!_rightImageView){
        _rightImageView = [[QYCLA_BUserImageView alloc] init];
        _rightImageView.backgroundColor = [UIColor whiteColor];
        _rightImageView.layer.masksToBounds = YES;
        _rightImageView.layer.cornerRadius = kScaleWidth(50) * 0.5;
        _rightImageView.contentMode = UIViewContentModeScaleAspectFill;
        
    }
    return _rightImageView;
}
@end
