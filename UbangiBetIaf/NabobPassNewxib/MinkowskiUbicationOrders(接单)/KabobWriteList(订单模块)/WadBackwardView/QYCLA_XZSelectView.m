
#import "QYCLA_XZSelectView.h"
#import "QYCLA_PublicLabel.h"
#import "LEEAlert.h"

@interface QYCLA_XZSelectView()

@property (strong, nonatomic) NSMutableArray *qyParm_buttons;

@property(assign, nonatomic) NSInteger index;

@end


@implementation QYCLA_XZSelectView

- (instancetype)initWithCount:(NSInteger)count {
    if (self == [super init]) {
        _index = count;
        self.backgroundColor = [UIColor whiteColor];
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    UIView *titleView = [[UIView alloc] init];
    [self addSubview:titleView];
    [titleView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self);
        make.height.equalTo(@(kScaleWidth(55)));
    }];
    
    QYCLA_PublicLabel *titleLabel = [[QYCLA_PublicLabel alloc] init];
    titleLabel.text = @"选择订单数";
    titleLabel.font = [UIFont systemFontOfSize:14];
    titleLabel.textColor = kTitleColor222;
    
    [titleView addSubview:titleLabel];
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(titleView);
    }];
    
    UIView *contentView = [[UIView alloc] init];
    [self addSubview:contentView];
    [contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(titleView);
        make.top.equalTo(titleLabel.mas_bottom).offset(kScaleWidth(17));
        make.height.equalTo(@(kScaleWidth(55 * 2)));
    }];
    
    NSInteger row = 2;
    NSInteger index = 5;
    NSInteger y = 0;
    
    for (int i = 0; i < row; i++) {
        UIView *view = [[UIView alloc] init];
        [contentView addSubview:view];
        for (int x = 0; x < index; x++) {
            y++;
            UIButton *button = [[UIButton alloc] init];
            [button setTitle:@(y).stringValue forState:(UIControlStateNormal)];
            [button setTitleColor:kTitleColor666 forState:(UIControlStateNormal)];
            [button setTitleColor:[UIColor whiteColor] forState:(UIControlStateSelected)];
            button.titleLabel.font = kGlobelRegularFont(14);
            [button addTarget:self action:@selector(qyParm_cilkAction:) forControlEvents:(UIControlEventTouchUpInside)];
            [view addSubview:button];
            [self.qyParm_buttons addObject:button];
        }
        [view.subviews mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:17 leadSpacing:15 tailSpacing:15];
        [view.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.equalTo(@(kScaleWidth(36)));
            make.centerY.equalTo(view);
        }];
    }
    
    [contentView.subviews mas_distributeViewsAlongAxis:(MASAxisTypeVertical) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
    [contentView.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.equalTo(self);
    }];
    
    [self layoutIfNeeded];
    
    [_qyParm_buttons enumerateObjectsUsingBlock:^(UIButton *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        kCornerViewBorderRadius(obj, obj.height/2, 1, kColor(0xCCCCCC));
        if (_index < idx+1) {
            obj.hidden = YES;
        }
        if (idx == 0) [self qyParm_cilkAction:obj];
    }];
    
    
}

- (void)qyParm_cilkAction:(UIButton *)sender {
    
    [_qyParm_buttons enumerateObjectsUsingBlock:^(UIButton *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        if ([obj isEqual:sender]) {
            obj.backgroundColor = kThemeColor;
            obj.selected = YES;
            kCornerViewBorderRadius(obj, obj.height/2, 0, [UIColor clearColor]);
            [LEEAlert closeWithCompletionBlock:nil];
            if (_qyParm_NumCallBack) {
                _qyParm_NumCallBack(obj.currentTitle);
            }
        } else {
            obj.backgroundColor = [UIColor whiteColor];
            obj.selected = NO;
            kCornerViewBorderRadius(obj, obj.height/2, 1, kColor(0xCCCCCC));
        }
        
    }];
    
}

- (NSMutableArray *)qyParm_buttons {
    if (!_qyParm_buttons) {
        _qyParm_buttons = [@[] mutableCopy];
    }
    return _qyParm_buttons;
}

@end
