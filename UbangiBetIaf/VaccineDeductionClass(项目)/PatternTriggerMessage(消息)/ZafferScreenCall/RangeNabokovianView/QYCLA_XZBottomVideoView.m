
#import "QYCLA_XZBottomVideoView.h"
#import "QYCLA_SPButton.h"

@interface QYCLA_XZBottomVideoView ()

@property (strong, nonatomic) QYCLA_SPButton *qyParm_closeCamera;

@property (strong, nonatomic) QYCLA_SPButton *qyParm_answerBtn;

@property (strong, nonatomic) QYCLA_SPButton *qyParm_switchBtn;


@end

@implementation QYCLA_XZBottomVideoView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}


- (void)initUI {
    
    NSArray *qyParm_cofigArr = @[@{@"img" : @"xddxh_jy01",@"selectImg":@"vioce_icon_silence", @"desc" : @"静音",@"seleted":@"静音"},@{@"img" : @"icon_code", @"desc" : @"挂断"},@{@"img" : @"xddxh_mt01",@"selectImg" : @"vioce_icon_speaker", @"desc" : @"免提",@"seleted":@"免提"}];

    
    [qyParm_cofigArr enumerateObjectsUsingBlock:^(NSDictionary *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        QYCLA_SPButton *btn = [[QYCLA_SPButton alloc] init];
        btn.imagePosition = SPButtonImagePositionTop;
        btn.imageTitleSpace = kScaleWidth(20);
        [btn setImage:[[UIImage imageNamed:obj[@"img"]]imageByResizeToSize:CGSizeMake(kScaleWidth(66), kScaleWidth(66))] forState:(UIControlStateNormal)];

        NSString *qyParm_str = obj[kHMD("selectImg")];

        if (qyParm_str.isNotBlank) {
                
            [btn setImage:[[UIImage imageNamed:obj[kHMD("selectImg")]]imageByResizeToSize:CGSizeMake(kScaleWidth(66), kScaleWidth(66))] forState:(UIControlStateSelected)];

            [btn setTitle:obj[@"seleted"] forState:(UIControlStateSelected)];

        }
        [btn setTitle:obj[@"desc"] forState:(UIControlStateNormal)];

        [btn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
        btn.titleLabel.font = kGlobelRegularFont(12);
        [self addSubview:btn];
        if (idx == 0) {
            self.qyParm_closeCamera = btn;
        } else if (idx == 1) {
            self.qyParm_answerBtn = btn;
        } else {
            self.qyParm_switchBtn = btn;
        }
    }];
    
    
   
    
    [self.qyParm_closeCamera mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.offset(-(kSafeAreaBottomHeight + kScaleWidth(30)));
        make.centerX.equalTo(self).multipliedBy(0.4);
    }];
    
    [self.qyParm_answerBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_closeCamera);
        make.centerX.equalTo(self);
    }];
    
    [self.qyParm_switchBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_closeCamera);
        make.centerX.equalTo(self).multipliedBy(1.6);
    }];
    
    
    
    [self.qyParm_closeCamera addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(QYCLA_SPButton *sender) {
        sender.selected = !sender.selected;
        NSString *url = @"muteSpeaker";

        [QYCLA_MGJRouter openURL:url withUserInfo:@{@"type":@(sender.selected)} completion:nil];

    }];
    
    [self.qyParm_answerBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(QYCLA_SPButton *sender) {
        [QYCLA_MGJRouter openURL:qyParm_XZVideoTurnAnswering];
    }];
    
    [self.qyParm_switchBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(QYCLA_SPButton *sender) {
        sender.selected = !sender.selected;
        
        

        
        NSString *url = @"BuiltInSpeaker";

        
        [QYCLA_MGJRouter openURL:url withUserInfo:@{@"type":@(sender.selected)} completion:nil];

    }];
}

@end
