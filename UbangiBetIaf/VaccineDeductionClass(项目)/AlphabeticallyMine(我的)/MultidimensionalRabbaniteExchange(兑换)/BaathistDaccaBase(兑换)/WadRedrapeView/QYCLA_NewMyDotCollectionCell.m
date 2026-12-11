//
//  QYCLA_NewMyDotCollectionCell.m
//  QYPUCT
//
//  Created by mac on 2023/10/15.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_NewMyDotCollectionCell.h"

@interface QYCLA_NewMyDotCollectionCell()

@property(nonatomic,strong)UILabel *getCountLabel;
@property(nonatomic,strong)UIButton *useCountBtn;

@property(nonatomic,strong)UIImageView *selectedImage;

@end

@implementation QYCLA_NewMyDotCollectionCell

- (void)setGetCoinModel:(YZEMyCoinComboModel *)getCoinModel{
    _getCoinModel = getCoinModel;
    
    
    NSString *priceUnit = kCoinName;
    NSString *priceUnit2 = @"";
    
    [_useCountBtn setImage:[UIImage imageNamed:@""] forState:UIControlStateNormal];
    

    NSString *coinStr = [NSString stringWithFormat:@"%@", getCoinModel.recharge_combo_coin];
    NSMutableAttributedString *attr = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelDINABoldFont(18),NSForegroundColorAttributeName:kColor(0x2B273A)} text:coinStr];


    [attr appendAttributedString:[NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelRegularFont(12),NSForegroundColorAttributeName:kColor(0x737373)} text:[NSString stringWithFormat:@" %@",priceUnit]]];
    [self.getCountLabel setAttributedText:attr];

    [self.useCountBtn setTitle:[NSString stringWithFormat:@"¥ %@", getCoinModel.recharge_combo_fee] forState:UIControlStateNormal];
    
    self.selectedImage.hidden = !getCoinModel.isSelect;
}

- (void)setModel:(QYCLA_ExchangeBaseModel *)model{
    _model = model;
    
    NSString *priceUnit = @"";
    NSString *priceUnit2 = @"";
    
    [_useCountBtn setImage:[UIImage imageNamed:@""] forState:UIControlStateNormal];
    
    if ([model.category isEqualToString:kHMD("dot")] || [model.category isEqualToString:kHMD("cash")]) {
        [_useCountBtn setImage:[UIImage imageNamed:@"coin_dot"] forState:UIControlStateNormal];
        priceUnit = kCoinName;
        priceUnit2 = kDotName;
    }else if ([model.category isEqualToString:kHMD("technician")]){


        priceUnit = kCoinName;
        priceUnit2 = kCoinNameTechnician;
    }else if ([model.category isEqualToString:kHMD("coin_to_technician")]){

        priceUnit = kCoinNameTechnician;
        priceUnit2 = kCoinName;
    }else if ([model.category isEqualToString:kHMD("dot_to_technician")]){

        priceUnit = kCoinNameTechnician;
        priceUnit2 = kDotName;
    }
//    if ([model.category isEqualToString:kHMD("coin_to_technician")] || [model.category isEqualToString:kHMD("dot_to_technician")]) {
//
//        [self.iconImageView setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("technician_sweet_talk")]];
//
//
//    }

    NSString *coinStr = [NSString stringWithFormat:@"%@", model.coin];
    NSMutableAttributedString *attr = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelDINABoldFont(18),NSForegroundColorAttributeName:kColor(0x2B273A)} text:coinStr];



    [attr appendAttributedString:[NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelRegularFont(12),NSForegroundColorAttributeName:kColor(0x737373)} text:[NSString stringWithFormat:@" %@",priceUnit]]];
    [self.getCountLabel setAttributedText:attr];

    [self.useCountBtn setTitle:[NSString stringWithFormat:@" %@", model.consume] forState:UIControlStateNormal];
    
    self.selectedImage.hidden = !model.isSelected;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupView];
    }
    return self;
}

- (void)setupView {
    
    UIView *contentView = [[UIView alloc] init];
    contentView.backgroundColor = [UIColor whiteColor];
    contentView.layer.masksToBounds = YES;
    contentView.layer.cornerRadius = kScaleWidth(5);
    [self.contentView addSubview:contentView];
    
    [contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
    
    [self.contentView addSubview:self.getCountLabel];
    [self.contentView addSubview:self.useCountBtn];
    [self.contentView addSubview:self.selectedImage];
    
    [self.getCountLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentView).offset(kScaleWidth(7));
        make.top.equalTo(self.contentView).offset(kScaleWidth(8));
        make.height.mas_equalTo(kScaleWidth(24));
    }];
    
    [self.useCountBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentView).offset(kScaleWidth(7));
        make.top.equalTo(self.getCountLabel.mas_bottom).offset(kScaleWidth(8));
        make.height.mas_equalTo(kScaleWidth(20));
    }];
    
    [self.selectedImage mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
}

- (UILabel *)getCountLabel{
    if(!_getCountLabel){
        _getCountLabel = [[UILabel alloc] init];
    }
    return _getCountLabel;
}

- (UIButton *)useCountBtn{
    if(!_useCountBtn){
        _useCountBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_useCountBtn setImage:[UIImage imageNamed:@"coin_dot"] forState:UIControlStateNormal];
        _useCountBtn.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
        [_useCountBtn setTitleColor:kColor(0x737373) forState:UIControlStateNormal];
        _useCountBtn.titleLabel.font = kGlobelRegularFont(11);
    }
    return _useCountBtn;
}

- (UIImageView *)selectedImage{
    if(!_selectedImage){
        _selectedImage = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"exchange_coin_dot_selected"]];
        _selectedImage.hidden = YES;
    }
    return _selectedImage;
}

@end
