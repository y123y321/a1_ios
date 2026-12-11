
#import "QYCLA_XZFreeHeartView.h"
#import "QYCLA_XZTimeCountdown.h"
#import "QYCLA_PublicLabel.h"
#import "QYCLA_HeatRankModel.h"
#import "QYCLA_SPButton.h"

@interface QYCLA_XZFreeHeartView (){
    CGPoint qyParm_startLocation;
    NSString *_action;
    void(^_actionBlock)(void);
}

@property (strong, nonatomic) SDAnimatedImageView *qyParm_heartView;

@property (strong, nonatomic) UIImageView *qyParm_imgView;

@property (strong, nonatomic) UILabel *qyParm_timeLabel;

@property (strong, nonatomic) QYCLA_XZTimeCountdown *qyParm_redTimer;



-(void)setAction:(NSString*)action;

-(void)setActionBlock:(void(^)(void))block;

@property(nonatomic, copy) NSString *get_type;
@end

@implementation QYCLA_XZFreeHeartView

- (instancetype)init {
    if (self == [super init]) {
        _qyParm_heartView = [[SDAnimatedImageView alloc] init];
        _qyParm_heartView.userInteractionEnabled = true;
        NSMutableArray *arr = @[].mutableCopy;
        for (int i = 0; i < 30; i++) {
            NSString *imgName = [NSString stringWithFormat:kHMD("heart_%d"),i];

            UIImage *qyParm_img = [UIImage imageNamed:imgName];
            [arr addObject:qyParm_img];
        }
        [_qyParm_heartView setAnimationImages:arr];
        [_qyParm_heartView startAnimating];
        [self addSubview:_qyParm_heartView];
        [self initUI];
        self.get_type = kHMD("heart_gift");

    }
    return self;
}
- (instancetype)init2 {
    if (self == [super init]) {
        _qyParm_heartView = [[SDAnimatedImageView alloc] initWithImage:kIMAGEMake(kHMD("fansteam_sign_gift"))];

        _qyParm_heartView.userInteractionEnabled = true;
        [self addSubview:_qyParm_heartView];
        [self initUI];
        self.get_type = kHMD("fans_group");

        self.qyParm_imgView.image = kIMAGEMake(kHMD("fansteam_sign_gift"));

    }
    return self;
}

- (void)initUI {
    
    UITapGestureRecognizer *tap=[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(tapMe)];
    [self addGestureRecognizer:tap];
    
    
    [_qyParm_heartView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.bottom.right.equalTo(self);
    }];
    
    
    self.qyParm_timeLabel = [[UILabel alloc] init];
    self.qyParm_timeLabel.userInteractionEnabled = true;
    self.qyParm_timeLabel.textColor = [UIColor whiteColor];
    self.qyParm_timeLabel.font = kGlobelRegularFont(10);
    [self addSubview:self.qyParm_timeLabel];
    
    [self.qyParm_timeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(_qyParm_heartView);
        make.top.equalTo(_qyParm_heartView.mas_bottom);
    }];
    
    self.qyParm_imgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("heart_99")]];

    self.qyParm_imgView.userInteractionEnabled = true;
    [self addSubview:self.qyParm_imgView];
    
    
    
    [self.qyParm_imgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.qyParm_heartView);
    }];
    
    MJWeakSelf;
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf Receive];
    }]];
    
}

- (void)start {
    
    CABasicAnimation *shakeAnim = [CABasicAnimation animation];
    shakeAnim.keyPath = @"transform";

    shakeAnim.duration = 0.5;
    shakeAnim.autoreverses=YES;
    shakeAnim.fromValue= [NSValue valueWithCATransform3D:CATransform3DRotate(self.qyParm_imgView.layer.transform,-0.15,0.0,0.0,0.15)];
    
    shakeAnim.toValue= [NSValue valueWithCATransform3D:CATransform3DRotate(self.qyParm_imgView.layer.transform,0.15,0.0,0.0,0.15)];
    shakeAnim.repeatCount = MAXFLOAT;
    [self.qyParm_imgView.layer addAnimation:shakeAnim forKey:nil];
}

- (void)setTime:(NSString *)time {
    _time = time;
    [self.qyParm_heartView startAnimating];
    self.qyParm_imgView.hidden = true;
    
    if (time.intValue <= 0) {
        [self.qyParm_heartView stopAnimating];
        self.qyParm_imgView.hidden = false;
        self.qyParm_timeLabel.text = @"可领取";
        [self start];
    } else {
        [self.qyParm_redTimer StarTime:time.intValue qyParm_timeCallBack:^(NSString * _Nonnull time) {
            if (time.length == 1) {
                [self.qyParm_heartView stopAnimating];
                self.qyParm_imgView.hidden = false;
                self.qyParm_timeLabel.text = @"可领取";
                [self start];
            } else {
                self.qyParm_timeLabel.text = time;
            }
        } type:(XZTimeCountdownTimeTypeMM_SS)];
    }
    
    
}

- (void)Receive {
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/getHeartGift") pamameters:@{@"room_id" : self.roomId,kHMD("get_type"):self.get_type} qySucHandler:^(id  _Nonnull responseObject) {



    

        
        NSDictionary *qyParm_dict = [responseObject objectForKey:@"d"];




        [self setTime:kstrForMat([qyParm_dict objectForKey:kHMD("heart_gift_duration")], @"")];




        NSString *qyParm_str = [[NSUserDefaults standardUserDefaults] objectForKey:kstrForMat([QYCLA_UserDefaults qyFunc_getUserModel].user_id, kHMD("-xx"))];

        if (!qyParm_str.isNotBlank) {
            [[NSUserDefaults standardUserDefaults] setObject:@"Y" forKey:kstrForMat([QYCLA_UserDefaults qyFunc_getUserModel].user_id, kHMD("-xx"))];




            [QYCLA_MGJRouter openURL:qyParm_XZTipGift];
        }
        [Toast showTipsViewWithString:@"领取成功~"];
    } qyFiaHandler:^(NSError * _Nonnull error) {

    } showLoading:true];
}

-(void)touchesBegan:(NSSet*)touches withEvent:(UIEvent*)event {
    CGPoint pt = [[touches anyObject] locationInView:self];
    qyParm_startLocation = pt;
    [[self superview] bringSubviewToFront:self];
    
    [QYCLA_MGJRouter openURL:kHMD("touchesBegan")];

}

-(void)touchesMoved:(NSSet*)touches withEvent:(UIEvent*)event {
    CGPoint pt = [[touches anyObject] locationInView:self];
    float dx = pt.x - qyParm_startLocation.x;
    float dy = pt.y - qyParm_startLocation.y;
    CGPoint newcenter = CGPointMake(self.center.x + dx, self.center.y + dy);
    float qyParm_halfx = CGRectGetMidX(self.bounds);
    newcenter.x = MAX(qyParm_halfx, newcenter.x);
    newcenter.x = MIN(self.superview.bounds.size.width - qyParm_halfx, newcenter.x);
    float qyParm_halfy = CGRectGetMidY(self.bounds);
    newcenter.y = MAX(qyParm_halfy, newcenter.y);
    newcenter.y = MIN(self.superview.bounds.size.height - qyParm_halfy, newcenter.y);
    self.center = newcenter;
}

-(void)touchesEnded:(NSSet *)touches withEvent:(UIEvent *)event {
    
    [QYCLA_MGJRouter openURL:kHMD("touchesEnded")];

}

-(void)touchesCancelled:(NSSet *)touches withEvent:(UIEvent *)event {
    [QYCLA_MGJRouter openURL:kHMD("touchesEnded")];

}

-(void)tapMe {
    if(_actionBlock){ _actionBlock(); }
}

-(void)setAction:(NSString *)action {
    _action = action;
}

-(void)setActionBlock:(void (^)(void))block {
    _actionBlock = block;
}


- (QYCLA_XZTimeCountdown *)qyParm_redTimer{
    if (!_qyParm_redTimer) {
        _qyParm_redTimer = [[QYCLA_XZTimeCountdown alloc]init];
    }
    return _qyParm_redTimer;
}

@end


@interface XZRankPopView ()

@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_numLabel;

@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_hotLabel;

@property (weak, nonatomic) IBOutlet QYCLA_SPButton *qyParm_bdLabel;

@end

@implementation XZRankPopView




+ (instancetype)xzshare {
    return [[NSBundle mainBundle] loadNibNamed:kHMD("XZRankPopView") owner:nil options:nil].lastObject;

}
- (void)setInfo:(XZHeatRoomInfo *)info {
    _info = info;
    
    self.qyParm_numLabel.text = kstrForMat(@"获得名次：", info.rank_index);
    self.qyParm_hotLabel.text = kstrForMat(@"总热度：", info.hot_value);
    
    [self.qyParm_bdLabel setImagePosition:(SPButtonImagePositionRight)];
    [self.qyParm_bdLabel setImage:[UIImage imageNamed:info.imgName] forState:(UIControlStateNormal)];
    [self.qyParm_bdLabel setTitleColor:info.textColor forState:(UIControlStateNormal)];
}

@end
