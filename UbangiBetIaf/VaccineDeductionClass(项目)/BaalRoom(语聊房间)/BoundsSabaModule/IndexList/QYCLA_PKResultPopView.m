
#import "QYCLA_PKResultPopView.h"
#import "QYCLA_PKProgressView.h"
#import "QYCLA_PKRoomBaseView.h"
#import "QYCLA_CustomButton.h"
#import "LEEAlert.h"

@interface QYCLA_PKResultPopView ()

@property (strong, nonatomic) UILabel *qyParm_leftLab;
@property (strong, nonatomic) UILabel *qyParm_rightLab;

@property (strong, nonatomic) QYCLA_CustomButton *qyParm_leftFlowBtn;
@property (strong, nonatomic) QYCLA_CustomButton *qyParm_rightFlowBtn;

@property (strong, nonatomic) QYCLA_PKRoomBaseView *leftView;
@property (strong, nonatomic) QYCLA_PKRoomBaseView *rightView;

@property (strong, nonatomic) QYCLA_PKProgressView *progressView;

@property (strong, nonatomic) UIButton *qyParm_zlyj;

@property (strong, nonatomic) UIImageView *coverImgView;
@property (strong, nonatomic) UIImageView *resultView;
@end

@implementation QYCLA_PKResultPopView

- (instancetype)init {
    if (self == [super init]) {
        
        float qyParm_popW = kScaleWidth(367);
        float qyParm_popH = kScaleWidth(374);
        
        self.frame = CGRectMake(0, 0, qyParm_popW, qyParm_popH);
        
        [self initUI];
    }
    return self;
}


- (void)initUI {
    
    
    _resultView = [[UIImageView alloc] init];
//    _resultView.userInteractionEnabled = true;
    [self addSubview:_resultView];
    [_resultView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    _coverImgView = [[UIImageView alloc] init];
    _coverImgView.layer.masksToBounds = YES;
    _coverImgView.layer.cornerRadius = kScaleWidth(100/2);
    [self addSubview:_coverImgView];
    [_coverImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.resultView).offset(kScaleWidth(137));
        make.centerX.equalTo(self.resultView);
        make.width.height.mas_equalTo(kScaleWidth(100));
    }];
    
    return;
    
    UIImage *lsImg = [kIMAGEMake(kHMD("bg_result")) resizableImageWithCapInsets:UIEdgeInsetsMake(kScaleWidth(60), kScaleWidth(20), kScaleWidth(20), kScaleWidth(20)) resizingMode:UIImageResizingModeStretch];

    UIImageView *chatBoardView = [[UIImageView alloc] initWithImage:lsImg];
    chatBoardView.userInteractionEnabled = true;
    [self addSubview:chatBoardView];
    
    [chatBoardView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    UIView *qyParm_topView = [[UIView alloc] init];
    qyParm_topView.backgroundColor = [UIColor whiteColor];
    [chatBoardView addSubview:qyParm_topView];
    
    [qyParm_topView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(70));
        make.left.offset(kScaleWidth(22));
        make.right.offset(kScaleWidth(-22));
        make.height.offset(kScaleWidth(75));
    }];
    
    
    
    _qyParm_leftLab = [UILabel new];
    _qyParm_leftLab.text = @"0";



    _qyParm_leftLab.textColor = [UIColor blackColor];
    _qyParm_leftLab.font = kGlobelMediumFont(14);
    [qyParm_topView addSubview:_qyParm_leftLab];
    
    [_qyParm_leftLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kScaleWidth(9));
    }];
    
    _qyParm_rightLab = [UILabel new];
    _qyParm_rightLab.text = @"0";



    _qyParm_rightLab.textColor = [UIColor blackColor];
    _qyParm_rightLab.font = kGlobelMediumFont(14);
    [qyParm_topView addSubview:_qyParm_rightLab];
    
    [_qyParm_rightLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(_qyParm_leftLab);
        make.right.offset(kScaleWidth(-9));
    }];
    
    _progressView = [[QYCLA_PKProgressView alloc] init];
    
    [self addSubview:_progressView];    
    [_progressView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_leftLab.mas_bottom).offset(kScaleWidth(7));
        make.left.equalTo(self.qyParm_leftLab);
        make.right.equalTo(self.qyParm_rightLab);
        make.height.offset(kScaleWidth(10));
    }];
    
    NSArray *titles = @[@"我方阵营",@"敌方阵营"];
    [titles enumerateObjectsUsingBlock:^(NSString *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        UILabel *qyParm_tipLab = [UILabel new];
        qyParm_tipLab.text = obj;
        qyParm_tipLab.textColor =kColor(0xacacac);
        qyParm_tipLab.font = kGlobelRegularFont(10);
        [qyParm_topView addSubview:qyParm_tipLab];
        
        [qyParm_tipLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(_progressView.mas_bottom).offset(kScaleWidth(7));
            if (idx == 0) {
                make.left.equalTo(_qyParm_leftLab);
            } else {
                make.right.equalTo(_qyParm_rightLab);
            }
        }];
        
        
        QYCLA_PKRoomBaseView *qyParm_baseView = [[QYCLA_PKRoomBaseView alloc] init];
        qyParm_baseView.qyParm_isResult = true;
        qyParm_baseView.qyParm_roomType = idx;
        qyParm_baseView.qyParm_roomstaus = XZPKRoomStausDraw;
        [self addSubview:qyParm_baseView];
        
        [qyParm_baseView mas_makeConstraints:^(MASConstraintMaker *make) {
            if (idx == 0) {
                make.left.offset(kScaleWidth(26));
            } else {
                make.right.offset(-kScaleWidth(26));
            }
            make.top.equalTo(qyParm_topView.mas_bottom).offset(kScaleWidth(19));
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(110), kScaleWidth(126)));
        }];
        
        QYCLA_CustomButton *followButton = [[QYCLA_CustomButton alloc] init];
        followButton.qyParm_customType = YZECustomTypeTitleRightImageLeftCenter;
        followButton.margin = kScaleWidth(6);
        
        [followButton.titleLabel setFont:kGlobelRegularFont(12)];
        [followButton setTitleColor:kRedColor forState:UIControlStateNormal];
        [followButton setTitleColor:kTitleColor999 forState:UIControlStateSelected];
        [followButton setTitle:@"关注" forState:UIControlStateNormal];
        [followButton setTitle:@"已关注" forState:UIControlStateSelected];
        [followButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("followbtn_yes")] forState:UIControlStateSelected];

        [followButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("followbtn_no")] forState:UIControlStateNormal];

        [followButton addTarget:self action:@selector(cilkCollction:) forControlEvents:(UIControlEventTouchUpInside)];
        [chatBoardView addSubview:followButton];
        
        [followButton mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(qyParm_baseView);
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(64), kScaleWidth(25)));
            make.top.equalTo(qyParm_baseView.mas_bottom).offset(kScaleWidth(14));
        }];
        
        if (idx == 0) {
            self.qyParm_leftFlowBtn = followButton;
            self.leftView = qyParm_baseView;
        } else {
            self.qyParm_rightFlowBtn = followButton;
            self.rightView = qyParm_baseView;
        }
        
    }];
    
    UIImageView *centerImgView = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("result_VS"))];

    [self addSubview:centerImgView];
    [centerImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.leftView);
        make.centerX.equalTo(chatBoardView);
    }];
    
    UIButton *qyParm_zlyj = [[UIButton alloc] init];
    [qyParm_zlyj setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    [qyParm_zlyj setTitle:@"再来一局" forState:(UIControlStateNormal)];
    [qyParm_zlyj addTarget:self action:@selector(qyParm_zlyj:) forControlEvents:(UIControlEventTouchUpInside)];
    qyParm_zlyj.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_zlyj setBackgroundColor:kColor(0x54A0FF)];
    [self addSubview:qyParm_zlyj];
    self.qyParm_zlyj = qyParm_zlyj;
    
    [qyParm_zlyj mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.leftView.mas_bottom).offset(kScaleWidth(15));
        make.centerX.equalTo(self);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(100), kScaleWidth(32)));
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        qyParm_topView.layer.cornerRadius = 8;
        qyParm_topView.layer.shadowColor = [UIColor colorWithRed:0/255.0 green:0/255.0 blue:0/255.0 alpha:0.12].CGColor;
        qyParm_topView.layer.shadowOffset = CGSizeMake(0,4);
        qyParm_topView.layer.shadowOpacity = 1;
        qyParm_topView.layer.shadowRadius = 6;
        
        [self.progressView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
        [self.progressView hidde];
        
        [self.qyParm_zlyj qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(16)];
        
        kCornerViewBorderRadius(self.qyParm_leftFlowBtn, kScaleWidth(12.5), 1, kRedColor);
        kCornerViewBorderRadius(self.qyParm_rightFlowBtn, kScaleWidth(12.5), 1, kRedColor);
    });
    
}

- (void)setQyParm_baseModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    _qyParm_baseModel = qyParm_baseModel;
    
    [_coverImgView qyFunc_setImageWithUrl:qyParm_baseModel.room_cover];
    return;
    
    self.qyParm_leftFlowBtn.hidden = qyParm_baseModel.is_onHost;
    self.qyParm_rightFlowBtn.hidden = qyParm_baseModel.is_onHost;
    self.qyParm_zlyj.hidden = !self.qyParm_rightFlowBtn.hidden;
    

    [self.leftView.qyParm_iconImgView qyFunc_setImageWithUrl:qyParm_baseModel.room_cover];
    [self.leftView.qyParm_nameLab setText:qyParm_baseModel.room_name];
    
    
    if ([qyParm_baseModel.user_follow_flg isEqualToString:@"Y"]) {



        self.qyParm_leftFlowBtn.selected = true;
        self.qyParm_leftFlowBtn.layer.borderColor = kTitleColor999.CGColor;
    } else {
        self.qyParm_leftFlowBtn.selected = false;
        self.qyParm_leftFlowBtn.layer.borderColor = kRedColor.CGColor;
    }
    
}

- (void)setQyParm_pkModel:(QYCLA_PKBaseModel *)qyParm_pkModel {
    _qyParm_pkModel = qyParm_pkModel;
    
    if (qyParm_pkModel.success_room_id.intValue == 0) {
        _resultView.image = [UIImage imageNamed:@"pk_result_bg_ping"];
        return;
    }
    
    if ([qyParm_pkModel.success_room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        _resultView.image = [UIImage imageNamed:@"pk_result_bg_win"];
    } else {
        _resultView.image = [UIImage imageNamed:@"pk_result_bg_lose"];
    }
    
    return;
    
    self.qyParm_leftLab.text = qyParm_pkModel.my_value;
    self.qyParm_rightLab.text = qyParm_pkModel.pk_value;
    
    [self.rightView.qyParm_iconImgView qyFunc_setImageWithUrl:qyParm_pkModel.pk_room_cover];
    [self.rightView.qyParm_nameLab setText:qyParm_pkModel.pk_room_name];
    
    [self.progressView updatePKRoomType:XZPKRoomTypeLeft value:qyParm_pkModel.my_value.intValue];
    [self.progressView updatePKRoomType:XZPKRoomTypeRight value:qyParm_pkModel.pk_value.intValue];
 
    if (qyParm_pkModel.success_room_id.intValue == 0) {
        self.leftView.qyParm_roomstaus = XZPKRoomStausDraw;
        self.rightView.qyParm_roomstaus = XZPKRoomStausDraw;
        return;
    }
    
    if ([qyParm_pkModel.success_room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        self.leftView.qyParm_roomstaus = XZPKRoomStausWin;
        self.rightView.qyParm_roomstaus = XZPKRoomStausLose;
    } else {
        self.leftView.qyParm_roomstaus = XZPKRoomStausLose;
        self.rightView.qyParm_roomstaus = XZPKRoomStausWin;
    }
    
    
    if ([qyParm_pkModel.pk_room_follow_flg isEqualToString:@"Y"]) {



        self.qyParm_rightFlowBtn.selected = true;
        self.qyParm_rightFlowBtn.layer.borderColor = kTitleColor999.CGColor;
    } else {
        self.qyParm_rightFlowBtn.selected = false;
        self.qyParm_rightFlowBtn.layer.borderColor = kRedColor.CGColor;
    }
    
}

- (void)qyParm_zlyj:(UIButton *)sender {
    
    NSString *url = kHMD("room/pk/sendInvite");

    
    NSMutableDictionary *qyParm_dict = @{}.mutableCopy;
    qyParm_dict[@"room_id"] = self.qyParm_baseModel.room_id;


    qyParm_dict[@"category"] = kHMD("select");


    qyParm_dict[kHMD("to_room_id")] = self.qyParm_pkModel.pk_room_id;


    MJWeakSelf;
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {
        
        [LEEAlert closeWithCompletionBlock:^{
            [Toast showTipsViewWithString:@"已发送PK邀请"];
        }];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {

    } qyParm_endRefresh:^{
        
    } showLoading:true];
    
}


- (void)cilkCollction:(UIButton *)collection {
    
    
    NSString *roomid = collection == self.qyParm_leftFlowBtn ? self.qyParm_baseModel.room_id : self.qyParm_pkModel.room_pk_id;
    
    if ([self.qyParm_pkModel.pk_room_follow_flg isEqualToString:@"Y"] && collection == self.qyParm_rightFlowBtn) {



        
        [QYCLA_CommonRequestManager qyFunc_cancelCollectionWithRoom_id:roomid qySucHandler:^(id  _Nonnull responseObject) {
            collection.selected = false;
            collection.layer.borderColor = kRedColor.CGColor;
            self.qyParm_pkModel.pk_room_follow_flg = @"N";



        }];
        
        return;
    }
    
    if ([self.qyParm_baseModel.user_follow_flg isEqualToString:@"Y"] && collection == self.qyParm_leftFlowBtn) {



        
        [QYCLA_CommonRequestManager qyFunc_cancelCollectionWithRoom_id:roomid qySucHandler:^(id  _Nonnull responseObject) {
            collection.selected = false;
            collection.layer.borderColor = kRedColor.CGColor;
        }];
        
        self.qyParm_baseModel.user_follow_flg = @"N";



        return;
    }
    
    
    [QYCLA_CommonRequestManager qyFunc_setCollectionWithRoom_id:roomid qySucHandler:^(id  _Nonnull responseObject) {
        
        if (collection == self.qyParm_leftFlowBtn) {
            self.qyParm_baseModel.user_follow_flg = @"Y";



        } else {
            self.qyParm_pkModel.pk_room_follow_flg = @"Y";



        }
        
        collection.selected = true;
        collection.layer.borderColor = kTitleColor999.CGColor;
    }];
    
}

@end
