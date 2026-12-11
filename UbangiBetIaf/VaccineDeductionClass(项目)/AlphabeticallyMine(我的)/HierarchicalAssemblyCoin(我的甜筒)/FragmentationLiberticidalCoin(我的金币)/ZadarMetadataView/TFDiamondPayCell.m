//
//  QYCLA_NewMyDotCollectionCell.m
//  QYPUCT
//
//  Created by mac on 2023/10/15.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "TFDiamondPayCell.h"
#import "QYCLA_GradientView.h"

@interface TFDiamondPayCell()

@property(nonatomic,strong) YYLabel *getCountLabel;
@property(nonatomic,strong) YYLabel *priceLable;

@property (nonatomic, strong) QYCLA_GradientView *colorViewBg;
@property (nonatomic, strong) UIView *colorView;

@end

@implementation TFDiamondPayCell

-(void)setCoinModel:(YZEPayWayGoodListModel *)coinModel {
    _coinModel = coinModel;
    NSString *coinStr = [NSString stringWithFormat:@"%@", coinModel.diamond];
    
    NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[UIImage imageNamed:@"coin_icon"] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kScaleWidth(21), kScaleWidth(21)) alignToFont:kGlobelRegularFont(14) alignment:YYTextVerticalAlignmentCenter];
    NSMutableAttributedString *attr = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelMediumFont(14),NSForegroundColorAttributeName:kColor(0x333333)} text:coinStr];
    
    [attachText yy_appendString:@" "];
    [attachText appendAttributedString:attr];
    [self.getCountLabel setAttributedText:attachText];
    
    self.priceLable.textColor = kColor(0x2183F5);
    self.priceLable.text = [NSString stringWithFormat:@"%@%@",coinModel.currency_symbol, coinModel.fee];

    if (coinModel.isSelect) {
        self.colorView.backgroundColor = kColor(0xF8F8F8);
        self.colorViewBg.qyParm_gradientColorArrays = @[kColor(0x687EFE),kColor(0x2EB4E4)];
    }else{
        self.colorView.backgroundColor = kColor(0xffffff);
        self.colorViewBg.qyParm_gradientColorArrays = @[kColor(0xffffff),kColor(0xffffff)];
    }
    [self.colorViewBg setNeedsDisplay];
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
    
    self.colorViewBg = [[QYCLA_GradientView alloc] init];
    self.colorViewBg.qyParm_gradientType = YZEGradientTypeLeftTopToRightBottom;
    self.colorViewBg.qyParm_gradientColorArrays = @[@"0xffffff",@"0xffffff"];
    self.colorViewBg.layer.masksToBounds = YES;
    self.colorViewBg.layer.cornerRadius = kScaleWidth(8);
    [self.contentView addSubview: self.colorViewBg];
    [self.colorViewBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
    
    self.colorView = [[UIView alloc] init];
    self.colorView.layer.masksToBounds = YES;
    self.colorView.layer.cornerRadius = kScaleWidth(8);
    self.colorView.backgroundColor = kWhiteColor;
    [self.colorViewBg addSubview:self.colorView];
    [self.colorView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(1));
        make.right.offset(-kScaleWidth(1));
        make.top.offset(kScaleWidth(1));
        make.bottom.offset(-kScaleWidth(1));
    }];
    
    [self.colorViewBg addSubview:self.getCountLabel];
    [self.colorViewBg addSubview:self.priceLable];
    
    [self.getCountLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(12));
        make.top.offset(kScaleWidth(9));
     
    }];
    
    [self.priceLable mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(12));
        make.bottom.offset(-kScaleWidth(7));
    }];
    
  
}

- (YYLabel *)getCountLabel{
    if(!_getCountLabel){
        _getCountLabel = [[YYLabel alloc] init];
    }
    return _getCountLabel;
}

- (YYLabel *)priceLable{
    if (!_priceLable) {
        _priceLable = [[YYLabel alloc] init];
    }
    return _priceLable;
}
@end
