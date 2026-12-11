
#import "QYCLA_XZBaseHeaderView.h"
#import "QYCLA_SPButton.h"
#import "QYCLA_XZTimeCountdown.h"
#import "QYCLA_PublicLabel.h"

@interface QYCLA_XZBaseHeaderView ()

@property (strong, nonatomic) NSArray *qyParm_titleArr;

@property (strong, nonatomic) NSMutableArray<UIButton *> *qyParm_buttonArr;

@property (assign, nonatomic) XZBaseHeaderViewType viewType;

@property (strong, nonatomic) QYCLA_PublicLabel *qyParm_timeLabel;

@end

@implementation QYCLA_XZBaseHeaderView

- (instancetype)initWithTitleArr:(NSArray *)qyParm_titleArr {
    if (self == [super init]) {
        _qyParm_titleArr = qyParm_titleArr;
        self.backgroundColor = [UIColor whiteColor];
        [self setup_UI];
        
    }
    return self;
}

- (instancetype)initWithTitleArr:(NSArray *)qyParm_titleArr withType:(XZBaseHeaderViewType)type {
    
    if (self == [super init]) {
        _qyParm_titleArr = qyParm_titleArr;
        _viewType = type;
        self.backgroundColor = [UIColor whiteColor];
        [self setup_UI];
        
    }
    return self;
}

- (void)setup_UI {
    
    NSString *imgNormal = kHMD("wxz");

    NSString *imgSelected = kHMD("xzz");

    UIColor *lineColor = kTitleColor999;
    NSInteger margin = 0;
    NSInteger H = 68;
    
    
    
    if (_viewType == XZBaseHeaderViewTypeOrder) {
        imgNormal = kHMD("orderWX");

        imgSelected = kHMD("orderXZZ");

        lineColor = kColor(0xF2F2F2);
        margin = 10;
        H = 101;
        
    }
    
    NSArray *imgArrs = @[];
    if (_viewType == XZBaseHeaderViewTypeNewSkill) {
        lineColor = kTitleColor222;
        margin = kScaleWidth(20);
        imgArrs = @[@{@"img":@"icon_introduce",@"title":@"项目介绍"},@{@"img":@"icon_data",@"title":@"资料认证"},@{@"img":@"icon_audit",@"title":@"资料审核"}];
        H = 93;
    }
    
    
    UIView *qyParm_contenView = [[UIView alloc] init];
    [self addSubview:qyParm_contenView];
    
    [qyParm_contenView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self);
        make.height.offset(kScaleWidth(H));
    }];
    
    _qyParm_timeLabel = [[QYCLA_PublicLabel alloc] init];
    _qyParm_timeLabel.font = [UIFont systemFontOfSize:12];
    [self addSubview:_qyParm_timeLabel];
    
    [_qyParm_timeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.bottom.equalTo(self).offset(-kScaleWidth(20));
    }];

    
    
    NSMutableArray<UIButton *> *qyParm_buttonArr = [@[] mutableCopy];
    
    for (int i = 0; i < _qyParm_titleArr.count; i++) {
        QYCLA_SPButton *button = [[QYCLA_SPButton alloc] initWithImagePosition:(SPButtonImagePositionTop)];
        button.imageTitleSpace = 8;
        
        
        if (imgArrs.count > 0) {
            
            NSDictionary *dict = imgArrs[i];
            [button setTitle:dict[kHMD("title")] forState:(UIControlStateNormal)];

            
            NSString *cerImg = [NSString stringWithFormat:@"%@_seleted",dict[@"img"]];
            
            [button setImage:kIMAGEMake(dict[@"img"]) forState:(UIControlStateNormal)];

            [button setImage:i == 0 ? kIMAGEMake(dict[@"img"]) : kIMAGEMake(cerImg) forState:(UIControlStateSelected)];

            
        } else {
            [button setTitle:_qyParm_titleArr[i] forState:(UIControlStateNormal)];
            [button setImage:[QYCLA_Image qyFunc_imageNamed:imgNormal] forState:(UIControlStateNormal)];
            [button setImage:[QYCLA_Image qyFunc_imageNamed:imgSelected] forState:(UIControlStateSelected)];
        }
         
        [button setTitleColor:kTitleColor999 forState:(UIControlStateNormal)];
        [button setTitleColor:kTitleColor222 forState:(UIControlStateSelected)];
        button.titleLabel.font = kGlobelMediumFont(12);
        [qyParm_contenView addSubview:button];
        [qyParm_buttonArr addObject:button];
    }
    

    
    [qyParm_buttonArr mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
    
    [qyParm_buttonArr mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(qyParm_contenView);
    }];
    
    
    for (int i = 0; i < qyParm_buttonArr.count - 1; i++) {
        if (i == 0) {
            qyParm_buttonArr.firstObject.selected = YES;
        }
        UIView *qyParm_lineView = [[UIView alloc] init];
        qyParm_lineView.backgroundColor = lineColor;
        [self addSubview:qyParm_lineView];
        
        [qyParm_lineView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(qyParm_buttonArr[i].imageView.mas_right).offset(margin);
            make.right.equalTo(qyParm_buttonArr[i+1].imageView.mas_left).offset(-margin);
            make.centerY.equalTo(qyParm_buttonArr.lastObject.imageView);
            make.height.offset(1);
        }];
    }
    
    _qyParm_buttonArr = qyParm_buttonArr;
    
}

- (void)setIndex:(NSInteger)index {
    [_qyParm_buttonArr enumerateObjectsUsingBlock:^(UIButton *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (_viewType == XZBaseHeaderViewTypeSkill) {
            obj.selected = index == idx ? YES : NO;
        } else {
            obj.selected = idx <= index ? YES : NO;
        }
    }];
}

- (void)setQyParm_order_count_down_duration:(NSString *)qyParm_order_count_down_duration {
    
    kWeakObj(self);
    [[QYCLA_XZTimeCountdown qyFunc_sharedTime] StarTime:qyParm_order_count_down_duration.integerValue qyParm_timeCallBack:^(NSString * _Nonnull time) {
        kStrongObj(self);
        self.qyParm_timeLabel.attributedText = [self getPriceAttribute:kstrForMat(@"剩余接单时间 ", time)];
    } type:(XZTimeCountdownTimeTypeMMSS)];
    
}

- (void)setQyParm_order_count_down:(NSString *)qyParm_order_count_down {
    
    self.qyParm_timeLabel.textColor = kTitleColor999;
    
    QYCLA_XZTimeCountdown *down = [[QYCLA_XZTimeCountdown alloc] init];
    
    [down StarTime:qyParm_order_count_down.intValue qyParm_timeCallBack:^(NSString * _Nonnull time) {
        
        self.qyParm_timeLabel.text = [NSString stringWithFormat:@"还剩%@，将自动确认结果",time];
        
    } type:(XZTimeCountdownTimeTypeHHMM)];
    
}

-(NSMutableAttributedString *)getPriceAttribute:(NSString *)string{
    
    NSMutableAttributedString *attribut = [[NSMutableAttributedString alloc]initWithString:string];
    NSArray<NSString *> *arr = [string componentsSeparatedByString:@" "];
    NSRange pointRange = NSMakeRange(arr.firstObject.length+1, arr.lastObject.length);
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    dic[NSForegroundColorAttributeName] = kRed2Color;
    [attribut addAttributes:dic range:pointRange];
    return attribut;
}

@end
