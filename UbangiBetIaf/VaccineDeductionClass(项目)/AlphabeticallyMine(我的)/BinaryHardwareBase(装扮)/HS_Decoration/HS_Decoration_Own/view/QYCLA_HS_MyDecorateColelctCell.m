
#import "QYCLA_HS_MyDecorateColelctCell.h"




@interface QYCLA_HS_MyDecorateColelctCell ()

@property(nonatomic, strong)UIView *content;
@property(nonatomic, strong)QYCLA_BUserBoxImageView *contentImageView;
@property(nonatomic, strong)UILabel *label_name;
@property(nonatomic, strong)UILabel *label_time;
@property(nonatomic, strong)UILabel *label_limit;
@property(nonatomic, strong)UIButton *statusButton;

@end



@implementation QYCLA_HS_MyDecorateColelctCell

-(instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self configUI];
    }
    return self;
}

-(void)configUI{
    [self addSubview:self.content];
    [self.content addSubview:self.contentImageView];
    [self.content addSubview:self.label_name];
    [self.content addSubview:self.label_time];
    [self.content addSubview:self.label_limit];
    [self.content addSubview:self.statusButton];
    
    [self.content mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    [self.contentImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(27.0));
        make.left.right.equalTo(self.content);
        make.height.offset(kScaleWidth(79.0));
    }];
    
    [self.label_time mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(10.0));
        make.top.offset(kScaleWidth(10.0));
        make.height.offset(14.0);
    }];
    
    [self.label_limit mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentImageView.mas_bottom).offset(kScaleWidth(4.0));
        make.centerX.equalTo(self.content);
    }];
    
    [self.label_name mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.label_limit.mas_bottom).offset(kScaleWidth(5.0));
        make.centerX.equalTo(self.content);
    }];
    
    [self.statusButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.label_name.mas_bottom).offset(kScaleWidth(16.0));
        make.centerX.equalTo(self.content);
        make.width.offset(kScaleWidth(112.0));
        make.height.offset(kScaleWidth(28.0));
    }];
    
    
}

-(void)setModel:(QYCLA_MyDecorationDetailModel *)model{
    _model = model;
    [self.contentImageView qyFunc_setImageWithUrl:model.ornament_static_img];
    
    self.label_name.text = model.ornament_name;
    if (model.ornament_effective_day.integerValue > 0) {
        self.label_time.text = [NSString stringWithFormat:@"  %@天  ",model.ornament_effective_day];
    }else{
        self.label_time.text = @"  永久  ";
    }
    
    if ([model.expire_flg.lowercaseString isEqualToString:@"y"]) {

        self.label_limit.text = @"已到期";
        self.statusButton.backgroundColor = kColor(0xCCCBD0);
        [self.statusButton setTitleColor:kWhiteColor forState:UIControlStateNormal];
        self.label_time.backgroundColor = kBackgroundColor;
        self.label_time.textColor = kTitleColor999;
        [self.statusButton setTitle:@"使用" forState:UIControlStateNormal];
    }else{
        self.label_time.textColor = kRed3Color;
        self.label_time.backgroundColor = [kRed3Color colorWithAlphaComponent:0.09];
        if ([model.show_time isEqualToString:@"永久"]) {
            self.label_limit.text = model.show_time;
        }else{
            self.label_limit.text = [model.show_time stringByAppendingString:@"后到期"];
        }
        self.statusButton.backgroundColor = kThemeColor;
        [self.statusButton setTitleColor:kWhiteColor forState:UIControlStateNormal];
        [self.statusButton setTitle:@"使用" forState:UIControlStateNormal];
    }
    
    if ([self.currentDecorationId isEqualToString:model.ornament_id]) {
        self.contentImageView.layer.borderWidth = 0.0;
        self.statusButton.backgroundColor = [UIColor clearColor];
        [self.statusButton setTitleColor:kRed3Color forState:UIControlStateNormal];
        [self.statusButton setTitle:@"使用中" forState:UIControlStateNormal];
    }else{
        self.contentImageView.layer.borderWidth = 0.0;
    }
}

-(void)statusButtonAction{
    if (![self.currentDecorationId isEqualToString:self.model.ornament_id] && [self.model.expire_flg.lowercaseString isEqual:@"n"]) {

        if (self.effectiveConfirm) {
            self.effectiveConfirm();
        }
    }
}


-(UIView *)content{
    if (!_content) {
        _content = [UIView new];
        _content.backgroundColor = kWhiteColor;
        _content.size = CGSizeMake(kMyDecorateCollectCellWidth, kScaleWidth(220.0));
        [_content qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12.0)];
    }
    return _content;
}

-(QYCLA_BUserBoxImageView *)contentImageView{
    if (!_contentImageView) {
        _contentImageView = [QYCLA_BUserBoxImageView new];
        _contentImageView.contentMode = UIViewContentModeScaleAspectFit;
    }
    return _contentImageView;
}

-(UILabel *)label_name{
    if (!_label_name) {
        _label_name = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14.0)];
    }
    return _label_name;;
}

-(UILabel *)label_time{
    if (!_label_time) {
        _label_time = [UILabel newLabByColor:kRed3Color font:kGlobelRegularFont(10.0)];
        _label_time.backgroundColor = [kRed3Color colorWithAlphaComponent:0.09];
        _label_time.layer.cornerRadius = kScaleWidth(7.0);
        _label_time.layer.masksToBounds = YES;
    }
    return _label_time;
}

-(UILabel *)label_limit{
    if (!_label_limit) {
        _label_limit = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12.0)];
    }
    return _label_limit;
}

-(UIButton *)statusButton{
    if (!_statusButton) {
        _statusButton = [UIButton newBtnByPram:kRed3Color font:kGlobelRegularFont(12.0) title:@"使用中"];
        _statusButton.size = CGSizeMake(kScaleWidth(112.0), kScaleWidth(28.0));
        [_statusButton qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(14.0)];
        [_statusButton addTarget:self action:@selector(statusButtonAction) forControlEvents:UIControlEventTouchUpInside];
    }
    return _statusButton;
}

@end
