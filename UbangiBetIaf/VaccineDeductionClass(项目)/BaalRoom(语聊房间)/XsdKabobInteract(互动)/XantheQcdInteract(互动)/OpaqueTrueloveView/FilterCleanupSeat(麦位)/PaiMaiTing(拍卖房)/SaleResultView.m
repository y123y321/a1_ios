//
//  QYCLA_PatterRelationView.m
//  QYPUCT
//
//  Created by panda on 19/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "SaleResultView.h"
#import "QYCLA_PatterRelationCell.h"
#import "QYCLA_PatterResultView.h"

@interface SaleResultView ()

@property(nonatomic, strong) UILabel *leftLab;
@property(nonatomic, strong) UILabel *rightLab;
@property(nonatomic, strong) UILabel *relationLab;

@property (nonatomic, strong) QYCLA_BUserImageView *leftImageView;
@property (nonatomic, strong) QYCLA_BUserImageView *rightImageView;

@property (nonatomic, strong) UIImageView *contViewBg;
@property (nonatomic, strong) UIImageView *relationImg;

@property (nonatomic,strong) BindingUsers * leftUser;
@property (nonatomic,strong) BindingUsers * rightUser;


@end

@implementation SaleResultView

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
        make.left.offset(kScaleWidth(30));
        make.right.offset(-kScaleWidth(30));
        make.height.offset(kScaleWidth(350));
        make.center.equalTo(self);
    }];

    self.contViewBg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"sale_relation_success_bg"]];
    self.contViewBg.contentMode = UIViewContentModeScaleAspectFill;
    [contView addSubview:self.contViewBg];
    [self.contViewBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(contView);
    }];
    
    self.relationImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"sale_result_titleBg"]];
    [contView addSubview:self.relationImg ];
    [self.relationImg  mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.offset(0);
        make.height.offset(kScaleWidth(43));
        make.width.offset(kScaleWidth(170));
        make.bottom.offset(-kScaleWidth(50));
    }];
    
    
    [self.relationImg  addSubview:self.relationLab];
    [self.relationLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.relationImg);
    }];
    
    [contView addSubview:self.leftImageView];
    [self.leftImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.mas_equalTo(kScaleWidth(50));
        make.centerX.equalTo(contView).offset(kScaleWidth(80));
        make.top.offset(kScaleWidth(170));
    }];
    
    
    [contView addSubview:self.rightImageView];
    [self.rightImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.mas_equalTo(kScaleWidth(50));
        make.centerX.equalTo(self).offset(-kScaleWidth(80));
        make.top.offset(kScaleWidth(170));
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
    
  

    
    self.leftLab.text = @"拍关系用户昵称";
    self.rightLab.text = @"竞拍用户昵称";
    self.relationLab.text = @"师徒关系7天";
}

-(void)initWithType:(NSString *)type model:(BindInfoModel *)model{
    
    if ([type isEqualToString:@"success"]){
        BindingUsers * user00 = model.users.firstObject;
        BindingUsers * user01 = model.users.lastObject;
        
        self.leftUser = user00;
        self.rightUser = user01;

        
        self.leftLab.text = user00.nickname;
        self.leftImageView.hidden = false;
        [self.leftImageView qyFunc_setImagePlaceWithUrl:user00.avatar];

        self.rightLab.text = user01.nickname;
        [self.rightImageView qyFunc_setImagePlaceWithUrl:user01.avatar];
        self.relationLab.text = [NSString stringWithFormat:@"%@关系%@天",model.relationship_info.relation_name,model.relationship_info.add_days];
        self.contViewBg.image = [UIImage imageNamed:@"sale_relation_success_bg"];
        self.relationImg.hidden = false;
        
        [self.rightImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.width.height.mas_equalTo(kScaleWidth(50));
            make.centerX.equalTo(self).offset(-kScaleWidth(80));
            make.top.offset(kScaleWidth(170));
        }];
        
        
    }else{
        BindingUsers * user00 = model.users.firstObject;
        self.rightUser = user00;

        self.leftLab.text = @"";
        self.leftImageView.hidden = true;

        self.rightLab.text = user00.nickname;
        [self.rightImageView qyFunc_setImagePlaceWithUrl:user00.avatar];

        self.relationLab.text = @"";
        self.contViewBg.image = [UIImage imageNamed:@"sale_relation_error_bg"];
        self.relationImg.hidden = true;
        
        [self.rightImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.width.height.mas_equalTo(kScaleWidth(50));
            make.centerX.equalTo(self);
            make.top.offset(kScaleWidth(170));
        }];
    }
    
   
}

-(void)sureClick{
    
   
}
-(void)alphaClick{
    self.hidden = true;
    self.leftUser = nil;
    self.rightUser = nil;
}

#pragma mark 懒加载
-(UILabel *)leftLab{
    if (!_leftLab){
        _leftLab = [[UILabel alloc] init];
        _leftLab.textColor = kColor(0x572900);
        _leftLab.font = kGlobelRegularFont(12);
        _leftLab.textAlignment = NSTextAlignmentCenter;
    }
    return _leftLab;
}
-(UILabel *)rightLab{
    if (!_rightLab){
        _rightLab = [[UILabel alloc] init];
        _rightLab.textColor = kColor(0x572900);
        _rightLab.font = kGlobelRegularFont(12);
        _rightLab.textAlignment = NSTextAlignmentCenter;
    }
    return _rightLab;
}

-(UILabel *)relationLab{
    if (!_relationLab){
        _relationLab = [[UILabel alloc] init];
        _relationLab.textColor = kColor(0x4A2F02);
        _relationLab.font = kGlobelSemiboldFont(18);
        _relationLab.textAlignment = NSTextAlignmentCenter;
    }
    return _relationLab;
}

-(QYCLA_BUserImageView *)leftImageView{
    if (!_leftImageView){
        _leftImageView = [[QYCLA_BUserImageView alloc] initWithImage:[UIImage imageNamed:@"sale_reuslt_seat"]];
        _leftImageView.layer.masksToBounds = YES;
        _leftImageView.backgroundColor = [UIColor whiteColor];
        _leftImageView.layer.cornerRadius = kScaleWidth(50) * 0.5;
        _leftImageView.contentMode = UIViewContentModeScaleAspectFill;
        _leftImageView.userInteractionEnabled = true;
        
        kWeakSelf
        [_leftImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            
            if (weakSelf.leftUser) {
                [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:weakSelf.leftUser.user_id];
            }
     
            
        }]];

    }
    return _leftImageView;
}

-(QYCLA_BUserImageView *)rightImageView{
    if (!_rightImageView){
        _rightImageView = [[QYCLA_BUserImageView alloc] initWithImage:[UIImage imageNamed:@"sale_reuslt_seat"]];
        _rightImageView.backgroundColor = [UIColor whiteColor];
        _rightImageView.layer.masksToBounds = YES;
        _rightImageView.layer.cornerRadius = kScaleWidth(50) * 0.5;
        _rightImageView.contentMode = UIViewContentModeScaleAspectFill;
        _rightImageView.userInteractionEnabled = true;

        kWeakSelf
        [_rightImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            if (weakSelf.leftUser) {
                [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:weakSelf.rightUser.user_id];
            }
        }]];
    }
    return _rightImageView;
}
@end
