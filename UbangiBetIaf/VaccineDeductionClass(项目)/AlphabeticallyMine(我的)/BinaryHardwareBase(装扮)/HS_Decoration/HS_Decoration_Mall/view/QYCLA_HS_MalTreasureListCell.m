//
//  QYCLA_HS_MalTreasureListCell.m
//  QYPUCT
//
//  Created by mac on 2023/10/4.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_HS_MalTreasureListCell.h"

#define cellWidth ((kWidth - kScaleWidth(7+24))/2)

@interface QYCLA_HS_MalTreasureListCell ()

@property(nonatomic, strong)UIImage *normalImage;
@property(nonatomic, strong)UIImage *selectImage;

@property(nonatomic, strong)UIImageView *content;
@property(nonatomic, strong)UIImageView *image_coin;
@property(nonatomic, strong)UILabel *label_price;
//@property(nonatomic, strong)UILabel *label_limit;
@property(nonatomic, strong)QYCLA_BUserBoxImageView *image_product;
//@property(nonatomic, strong)UILabel *label_preview;
@property(nonatomic, strong)UILabel *label_name;


//@property(nonatomic, strong)UIView *numberView;
//@property(nonatomic, strong)UIImageView *image_num;
//@property(nonatomic, strong)UILabel *label_num;
//
//@property(nonatomic, strong) SVGAPlayer *svgpaly;

@end

@implementation QYCLA_HS_MalTreasureListCell

-(instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self configUI];
    }
    return self;
}

-(void)configUI{
    self.content.backgroundColor = [UIColor clearColor];
    [self addSubview:self.content];
    [self.content addSubview:self.image_coin];
    [self.content addSubview:self.label_price];
//    [self.content addSubview:self.label_limit];
    [self.content addSubview:self.image_product];
    
//    SVGAPlayer *svgapl = [SVGAPlayer new];
//    [self.content addSubview:svgapl];
//    self.svgpaly = svgapl;
//    svgapl.userInteractionEnabled = false;
//    svgapl.contentMode = UIViewContentModeScaleAspectFit;
//    svgapl.whc_SizeEqualView(self.image_product).whc_CenterToView(CGPointZero, self.image_product);

//    [self.content addSubview:self.label_preview];
    [self.content addSubview:self.label_name];
    
    [self.content mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
//    self.label_limit.frame = CGRectMake(cellWidth - kScaleWidth(56.0) - kScaleWidth(8.0), kScaleWidth(8.0), kScaleWidth(56.0), kScaleWidth(18.0));
    
    [self.image_product mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(28.0));
        make.centerX.equalTo(self.content);
        make.width.offset(kScaleWidth(89.0));
        make.height.offset(kScaleWidth(89.0));
    }];
    
    [self.label_name mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.content);
        make.top.equalTo(self.image_product.mas_bottom).offset(kScaleWidth(4.0));
    }];
    
    [self.label_price mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.label_name.mas_bottom).offset(kScaleWidth(4.0));
        make.centerX.equalTo(self.content).offset(kScaleWidth(7.0));
    }];
    
    [self.image_coin mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.label_price.mas_left).offset(-kScaleWidth(2));
        make.centerY.equalTo(self.label_price);
        make.width.height.offset(kScaleWidth(12.0));
    }];
    
//    [self.label_preview mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.top.equalTo(self.image_product.mas_bottom).offset(kScaleWidth(2.0));
//        make.centerX.equalTo(self.content);
//    }];
}

//-(void)configNumberUI{
//    
//    [self.content addSubview:self.numberView];
//    [self.numberView mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.edges.equalTo(self.image_product);
//    }];
//    
//    UIView *view = [UIView new];
//    [view addSubview:self.image_num];
//    [view addSubview:self.label_num];
//    [self.image_num mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.left.top.bottom.equalTo(view);
//        make.width.height.offset(kScaleWidth(17.0));
//    }];
//    
//    [self.label_num mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.left.equalTo(self.image_num.mas_right).offset(kScaleWidth(2.0));
//        make.centerY.right.equalTo(view);
//    }];
//    
//    [self.numberView addSubview:view];
//    [view mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.center.equalTo(self.numberView);
//    }];
//}

//-(void)setCate:(HSDecorationCate)cate{
//    _cate = cate;
//    if (cate == HSDecorationCateHold || cate == HSDecorationCateEntrance) {
//        [self.image_product mas_updateConstraints:^(MASConstraintMaker *make) {
//            make.height.offset(kScaleWidth(79.0));
//            make.width.offset(cellWidth - 2.0);
//        }];
//    }else{
//        [self.image_product mas_updateConstraints:^(MASConstraintMaker *make) {
//            make.height.offset(kScaleWidth(89.0));
//            make.width.offset(kScaleWidth(89.0));
//        }];
//    }
//
//    if (cate == HSDecorationCateBubble||
//        cate == HSDecorationCatePersonalNum||
//        cate == HSDecorationCateRoomNum) {
//        self.label_preview.hidden = YES;
//    }else{
//        self.label_preview.hidden = NO;
//    }
//    NSString *str;
//
//    if (cate == HSDecorationCateScore) {
//        if ([self.model.ornament_category isEqualToString:kHMD("avatar_frame")]) {
//            str = @"头饰";
//        }else if ([self.model.ornament_category isEqualToString:kHMD("bubble")]){
//            str = @"气泡";
//            self.label_preview.hidden = YES;
//        }else if ([self.model.ornament_category isEqualToString:kHMD("mount")]){
//            str = @"座驾";
//        }
//    }
//
//    if ([str isNotBlank]) {
//        self.label_limit.hidden = NO;
//        self.label_limit.frame = CGRectMake(cellWidth - kScaleWidth(36.0) - kScaleWidth(8.0), kScaleWidth(8.0), kScaleWidth(36.0), kScaleWidth(18.0));
//        [self.label_limit qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft|UIRectCornerTopRight|UIRectCornerBottomRight cornerRadius:kScaleWidth(18.0)];
//        self.label_limit.text = str;
//    }else{
//        self.label_limit.frame = CGRectMake(cellWidth - kScaleWidth(56.0) - kScaleWidth(8.0), kScaleWidth(8.0), kScaleWidth(56.0), kScaleWidth(18.0));
//        [self.label_limit qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft|UIRectCornerTopRight|UIRectCornerBottomRight cornerRadius:kScaleWidth(18.0)];
//    }
//
//}

-(void)setModel:(QYCLA_BaseGiftDetailModel *)model{
    _model = model;
    if (model.isSelect == YES) {
        self.content.image = self.selectImage;
    }else{
        self.content.image = self.normalImage;
    }
    
//    BOOL isHideCoinImage = NO;
//    NSString *priceStr = @"";
//
//    NSString *dateStr = @"";

    
    
    self.image_coin.image = [QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")];
    
//    if ([model.ornament_effective_day integerValue] < 0) {
//        dateStr = @"永久";
//
//    } else {
//        dateStr = [NSString stringWithFormat:@"%@天", model.ornament_effective_day];
//    }
//
//    if (isHideCoinImage) {
//        [self.label_price mas_updateConstraints:^(MASConstraintMaker *make) {
//            make.left.offset(kScaleWidth(8.0));
//        }];
//        self.image_coin.hidden = YES;
//    }else{
        self.image_coin.hidden = NO;
//        [self.label_price mas_updateConstraints:^(MASConstraintMaker *make) {
//            make.left.offset(kScaleWidth(24));
//        }];
//    }
    
//    if ([priceStr isEqualToString:@""]) {

        self.label_price.text = model.gift_coin;
//    }else{
//        self.label_price.text = [NSString stringWithFormat:@"%@/%@",priceStr, dateStr];
//    }
    
//    if ([model.ornament_buy_category isEqualToString:kHMD("activity")]) {
//
//        self.label_limit.text = @"活动限定";
//        self.label_limit.hidden = NO;
//    }else if([model.ornament_buy_category isEqualToString:kHMD("nobility")]){
//
//        self.label_limit.text = @"爵位获得";
//        self.label_limit.hidden = NO;
//    }else if ([model.ornament_category isEqualToString:kHMD("gift")]){
//
//        self.label_limit.text = @"周星获得";
//        self.label_limit.hidden = NO;
//    }else{
//        self.label_limit.hidden = YES;
//    }
    
    
//    if (model.ornament_svga_source.isNotBlank) {
//        self.image_product.hidden = true;
//        self.svgpaly.hidden = false;
//        NSString *url = model.ornament_svga_source;
//        if(![url hasPrefix:@"http"]){
//            url = kstrForMat(KLocalUserDefault.vipModel.ornament_source_prefix, model.ornament_svga_source);
//        }
//        MJWeakSelf
//        [KKPSVG parseUrl:kstrForMat(KLocalUserDefault.vipModel.ornament_source_prefix, model.ornament_svga_source) completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
//            weakSelf.svgpaly.videoItem = videoItem;
//            [weakSelf.svgpaly startAnimation];
//        } failureBlock:^(NSError * _Nullable error) {
//            weakSelf.image_product.hidden = false;
//            [weakSelf.image_product qyFunc_setImageWithUrl:model.ornament_static_img];
//        }];
//    }else{
//        self.svgpaly.hidden = true;
        self.image_product.hidden = false;
        [self.image_product qyFunc_setImageWithUrl:model.gift_logo];
//    }

    
    self.label_name.text = model.gift_name;
    
//    if (_cate == HSDecorationCateScore) {
//        [self setCate:HSDecorationCateScore];
//    }
    
}

//-(void)setNumberModel:(QYCLA_NumberBaseModel *)numberModel{
//    _numberModel = numberModel;
//    
//    
//    if (numberModel.isSelect == YES) {
//        self.content.image = self.selectImage;
//    }else{
//        self.content.image = self.normalImage;
//    }
//
//    self.label_preview.hidden = self.label_limit.hidden = YES;
//    self.image_coin.image = [QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")];
//
//    if (self.cate == HSDecorationCateRoomNum) {
//        [self.image_product qyFunc_setImageWithUrl:numberModel.party_license_icon];
//        self.label_price.text = numberModel.party_license_coin;
//        [self.image_product mas_updateConstraints:^(MASConstraintMaker *make) {
//            make.top.offset(kScaleWidth(38.0));
//        }];
//
//        return;
//    }
//    
//    [self configNumberUI];
//    
//    
//    if (numberModel.isSelect) {
//        self.label_num.textColor = kColor(0xFF7B08);
//    } else {
//        self.label_num.textColor = kTitleColor222;
//    }
//    
//    self.label_num.text = numberModel.special_number;
//    
//    self.label_name.text = numberModel.special_number_name;
//    
//    self.label_price.text = numberModel.special_number_coin;
//}

-(UIImage *)normalImage{
    if (!_normalImage) {
        _normalImage = [UIImage imageWithQQCorner:^(QQCorner *corner) {
            corner.radius = QQRadiusMake(kScaleWidth(12), kScaleWidth(12), kScaleWidth(12), kScaleWidth(12));
            corner.fillColor = kWhiteColor;
        } size:CGSizeMake(cellWidth, cellWidth)];
    }
    return _normalImage;
}

-(UIImage *)selectImage{
    if (!_selectImage) {
        _selectImage = [UIImage imageWithQQCorner:^(QQCorner *corner) {
            corner.radius = QQRadiusMake(kScaleWidth(12), kScaleWidth(12), kScaleWidth(12), kScaleWidth(12));
            corner.borderColor = kThemeColor;
            corner.borderWidth = 1.0;
            corner.fillColor = kWhiteColor;
        } size:CGSizeMake(cellWidth, cellWidth)];
    }
    return _selectImage;
}


-(UIImageView *)content{
    if (!_content) {
        _content = [UIImageView new];
        _content.backgroundColor = [UIColor clearColor];
        _content.image = self.normalImage;
    }
    return _content;
}

-(UIImageView *)image_coin{
    if (!_image_coin) {
        _image_coin = [UIImageView new];
    }
    return _image_coin;
}

- (UILabel *)label_price{
    if (!_label_price) {
        _label_price = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(12.0)];
    }
    return _label_price;
}

//-(UILabel *)label_limit{
//    if (!_label_limit) {
//        _label_limit = [UILabel newLabByColor:kThemeColor font:kGlobelRegularFont(10.0)];
//        _label_limit.textAlignment = NSTextAlignmentCenter;
//        _label_limit.backgroundColor = [kColor(0xF996FF) colorWithAlphaComponent:0.09];
//        _label_limit.size = CGSizeMake(kScaleWidth(56.0), kScaleWidth(18.0));
//        [_label_limit qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft|UIRectCornerTopRight|UIRectCornerBottomRight cornerRadius:18.0];
//    }
//    return _label_limit;
//}

- (QYCLA_BUserBoxImageView *)image_product{
    if (!_image_product) {
        _image_product = [QYCLA_BUserBoxImageView new];
        _image_product.contentMode = UIViewContentModeScaleAspectFit;
    }
    return _image_product;
}

//- (UILabel *)label_preview{
//    if (!_label_preview) {
//        _label_preview = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(10.0)];
//        _label_preview.text = @"点击预览";
//    }
//    return _label_preview;
//}

-(UILabel *)label_name{
    if (!_label_name) {
        _label_name = [UILabel newLabByColor:kTitleColor222 font:kRegularF14];
    }
    return _label_name;
}

//-(UIView *)numberView{
//    if (!_numberView) {
//        _numberView = [UIView new];
//        _numberView.backgroundColor = kWhiteColor;
//
//    }
//    return _numberView;
//}
//
//-(UIImageView *)image_num{
//    if (!_image_num) {
//        _image_num = [UIImageView new];
//        _image_num.image = [UIImage imageNamed:kHMD("pretty_number_icon")];
//    }
//    return _image_num;
//}
//
//-(UILabel *)label_num{
//    if (!_label_num) {
//        _label_num = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14.0)];
//    }
//    return _label_num;
//}

@end
