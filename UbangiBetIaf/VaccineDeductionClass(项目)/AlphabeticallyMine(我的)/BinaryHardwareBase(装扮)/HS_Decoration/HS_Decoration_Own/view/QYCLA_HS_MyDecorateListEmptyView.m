
#import "QYCLA_HS_MyDecorateListEmptyView.h"

@interface QYCLA_HS_MyDecorateListEmptyView ()

@property(nonatomic, strong)UIImageView *image_empty;
@property(nonatomic, strong)UILabel *label_tips;

@end

@implementation QYCLA_HS_MyDecorateListEmptyView


-(instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self configUI];
    }
    return self;
}

-(void)configUI{
    
    [self addSubview:self.image_empty];
    [self addSubview:self.label_tips];
    
    [self.image_empty mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self);
        make.height.width.mas_equalTo(kScaleWidth(140));
    }];
    
    [self.label_tips mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.image_empty.mas_bottom).offset(kScaleWidth(12.0));
        make.centerX.equalTo(self);
    }];
}

-(UIImageView *)image_empty{
    if (!_image_empty) {
        _image_empty = [UIImageView new];
        _image_empty.image = kListImage;
        _image_empty.contentMode = UIViewContentModeScaleAspectFit;
    }
    return _image_empty;
}

-(UILabel *)label_tips{
    if (!_label_tips) {
        _label_tips = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(14.0)];
        _label_tips.text = @"哎呀，一个装饰都没有哦～";
    }
    return _label_tips;
}

@end
