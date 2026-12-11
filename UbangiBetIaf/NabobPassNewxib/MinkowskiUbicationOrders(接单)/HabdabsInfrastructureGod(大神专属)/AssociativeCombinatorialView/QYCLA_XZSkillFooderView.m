
#import "QYCLA_XZSkillFooderView.h"

@implementation QYCLA_XZSkillFooderView

- (instancetype)init {
    if (self == [super init]) {
        
        self.backgroundColor = [UIColor clearColor];
        
        UIButton *btn = [[UIButton alloc] init];
        [btn setImage:[QYCLA_Image qyFunc_imageNamed:@"+"] forState:(UIControlStateNormal)];




        [btn setTitle:@"  开通新项目" forState:(UIControlStateNormal)];
        [btn setTitleColor:kTitleColor222 forState:(UIControlStateNormal)];
        btn.titleLabel.font = kGlobelRegularFont(14);
        btn.backgroundColor = [UIColor whiteColor];
        [btn addTarget:self action:@selector(qyParm_cilkAction) forControlEvents:(UIControlEventTouchUpInside)];
        kCornerViewBorderRadius(btn,kScaleWidth(12), 0, [UIColor whiteColor]);
        [self addSubview:btn];
        
        [btn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.equalTo(self).offset(16);
            make.right.bottom.equalTo(self).offset(-16);
        }];
    }
    return self;
}

- (void)qyParm_cilkAction {
    
    if (_qyParm_CilkCallBack) {
        _qyParm_CilkCallBack();
    }
    
}

@end

@interface NewTT_XZSkillChooseView ()

@property (strong, nonatomic) UILabel *textLab;
@property (strong, nonatomic) UILabel *descLab;


@end

@implementation NewTT_XZSkillChooseView

- (instancetype)init {
    if (self == [super init]) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    self.backgroundColor = kWhiteColor;
    
    UIView *contenView = [[UIView alloc] init];
    [self addSubview:contenView];
    
    [contenView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self);
        make.height.offset(kScaleWidth(72));
    }];
    
    self.textLab = [[UILabel alloc] init];
    self.textLab.text = @"五分钟响应";
    self.textLab.textColor = kTitleColor222;
    self.textLab.font = kGlobelRegularFont(14);
    [contenView addSubview:self.textLab];

    [self.textLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kMargin16);
        make.centerY.equalTo(contenView);
    }];
    
    self.descLab = [[UILabel alloc] init];
    self.descLab.text = @"（5分钟内未接单订单将自动取消）";
    self.descLab.textColor = kTitleColor999;
    self.descLab.font = kGlobelRegularFont(12);
    [contenView addSubview:self.descLab];

    [self.descLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(contenView);
        make.left.equalTo(self.textLab.mas_right).offset(4);
    }];
    MJWeakSelf;
    self.rightSwitch = [[UISwitch alloc] init];
    [self.rightSwitch addBlockForControlEvents:(UIControlEventValueChanged) block:^(UISwitch *sender) {
        [weakSelf openNotice:sender.isOn];
    }];
    [contenView addSubview:self.rightSwitch];
    
    [self.rightSwitch mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.descLab);
        make.right.offset(-kMargin16);
    }];
    
 
    
}

- (void)openNotice:(BOOL)notice {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/changeFiveResponse") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        if ([responseObject[@"d"][kHMD("five_response_flg")] isEqualToString:@"Y"]) {



            [Toast showTipsViewWithString:@"开启成功"];
        } else {
            [Toast showTipsViewWithString:@"关闭成功"];
        }
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}




@end
