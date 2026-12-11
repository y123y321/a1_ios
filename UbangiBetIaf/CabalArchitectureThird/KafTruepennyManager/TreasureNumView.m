//
//  TreasureNumView.m
//  QYPUCT
//
//  Created by panda on 12/4/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import "TreasureNumView.h"

@interface TreasureNumView ()

@property (nonatomic, strong) UIStackView *stackView;

@property (strong, nonatomic)  UIImageView *thousandsImageView;
@property (strong, nonatomic)  UIImageView *hundredsImageView;
@property (strong, nonatomic)  UIImageView *tensImageView;
@property (strong, nonatomic)  UIImageView *unitsImageView;

@property (strong, nonatomic) NSMutableArray *digitImageViews;
@end

@implementation TreasureNumView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self.stackView addArrangedSubview:self.thousandsImageView];
        [self.stackView addArrangedSubview:self.hundredsImageView];
        [self.stackView addArrangedSubview:self.tensImageView];
        [self.stackView addArrangedSubview:self.unitsImageView];
    }
    return self;
}


// 实现方法更新数字显示
- (void)updateNumberDisplay:(NSInteger)number {
    // 确保数字在0-9999范围内
    number = MIN(MAX(number, 0), 9999);
    
    // 转换为四位字符串，补零
    NSString *numberString = [NSString stringWithFormat:@"%ld", (long)number];
    NSInteger len = numberString.length;
    
    CGFloat width = CGRectGetWidth(self.frame) / 4 * len;
    [self.stackView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.left.bottom.equalTo(self);
        make.width.offset(width);
    }];

    for (UIImageView *imageView in self.digitImageViews) {
        imageView.hidden = YES;
    }
    
    // 分解各位数字
    for (NSInteger i = 0; i < len; i++) {
        NSInteger digitIndex = (4 - len) + i;
        if (digitIndex < 0 || digitIndex >= 4) {
            continue; // 防止越界
        }
        unichar charDigit = [numberString characterAtIndex:i];
        NSInteger digit = charDigit - '0';
        UIImageView *imageView = self.digitImageViews[digitIndex];
        imageView.image = [UIImage imageNamed:[NSString stringWithFormat:@"number_%ld", (long)digit]];
        imageView.hidden = NO;
    }
}

-(UIStackView *)stackView{
    if (!_stackView) {
        _stackView = [[UIStackView alloc] init];
        _stackView.distribution = UIStackViewDistributionFill;
        _stackView.alignment = UIStackViewAlignmentLeading;
        _stackView.spacing = 0;
        _stackView.axis = UILayoutConstraintAxisHorizontal;
        [self addSubview:_stackView];
        [_stackView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self);
        }];
    }
    return _stackView;
}

-(UIImageView *)unitsImageView{
    if (!_unitsImageView) {
        _unitsImageView = [[UIImageView alloc] init];
        _unitsImageView.contentMode = UIViewContentModeScaleAspectFit;
    }
    return _unitsImageView;
}
-(UIImageView *)tensImageView{
    if (!_tensImageView) {
        _tensImageView = [[UIImageView alloc] init];
        _tensImageView.contentMode = UIViewContentModeScaleAspectFit;
    }
    return _tensImageView;
}
-(UIImageView *)hundredsImageView{
    if (!_hundredsImageView) {
        _hundredsImageView = [[UIImageView alloc] init];
        _hundredsImageView.contentMode = UIViewContentModeScaleAspectFit;
    }
    return _hundredsImageView;
}
-(UIImageView *)thousandsImageView{
    if (!_thousandsImageView) {
        _thousandsImageView = [[UIImageView alloc] init];
        _thousandsImageView.contentMode = UIViewContentModeScaleAspectFit;
    }
    return _thousandsImageView;
}

-(NSMutableArray *)digitImageViews{
    if (!_digitImageViews) {
        _digitImageViews = [[NSMutableArray alloc] init];
        [_digitImageViews addObject:self.thousandsImageView];
        [_digitImageViews addObject:self.hundredsImageView];
        [_digitImageViews addObject:self.tensImageView];
        [_digitImageViews addObject:self.unitsImageView];

    }
    return _digitImageViews;
}
@end
