
#import "QYCLA_HS_MyDecorateListCell.h"

@interface QYCLA_HS_MyDecorateListCell ()

@property(nonatomic, strong)UIView *content;
@property(nonatomic, strong)QYCLA_BUserBoxImageView *contentImageView;
@property(nonatomic, strong)UILabel *label_name;
@property(nonatomic, strong)UILabel *label_time;
@property(nonatomic, strong)UILabel *label_limit;
@property(nonatomic, strong)UIButton *statusButton;


@end

@implementation QYCLA_HS_MyDecorateListCell

-(instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self configUI];
    }
    return self;
}

-(void)configUI{
    self.backgroundColor = [UIColor clearColor];
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    [self.contentView addSubview:self.content];
    [self.content addSubview:self.contentImageView];
    [self.content addSubview:self.label_name];
    [self.content addSubview:self.label_time];
    [self.content addSubview:self.label_limit];
    [self.content addSubview:self.statusButton];
    [self.content mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.offset(kScaleWidth(16.0));
        make.bottom.centerX.equalTo(self);
    }];
    
    [self.contentImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kScaleWidth(16.0));
        make.width.height.offset(kScaleWidth(68.0));
    }];
    
    [self.label_name mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentImageView.mas_right).offset(kScaleWidth(20.0));
        make.top.equalTo(self.contentImageView).offset(kScaleWidth(8.0));
    }];
    
    [self.label_time mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.label_name.mas_right).offset(kScaleWidth(8.0));
        make.centerY.equalTo(self.label_name);
        make.height.offset(kScaleWidth(14.0));
    }];
    
    [self.label_limit mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.label_name);
        make.top.equalTo(self.label_name.mas_bottom).offset(kScaleWidth(10.0));
    }];
    
    [self.statusButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentImageView);
        make.right.offset(-kScaleWidth(16.0));
        make.width.offset(kScaleWidth(54.0));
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
        _content.size = CGSizeMake(kWidth - kScaleWidth(32.0), kScaleWidth(100.0));
        [_content qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12.0)];
    }
    return _content;
}

-(QYCLA_BUserBoxImageView *)contentImageView{
    if (!_contentImageView) {
        _contentImageView = [QYCLA_BUserBoxImageView new];
        _contentImageView.contentMode = UIViewContentModeScaleAspectFit;
        _contentImageView.layer.borderColor = kTitleColor999.CGColor;
        _contentImageView.layer.borderWidth = 1.0;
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
        _statusButton.size = CGSizeMake(kScaleWidth(54.0), kScaleWidth(28.0));
        [_statusButton qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(14.0)];
        [_statusButton addTarget:self action:@selector(statusButtonAction) forControlEvents:UIControlEventTouchUpInside];
    }
    return _statusButton;
}

@end
