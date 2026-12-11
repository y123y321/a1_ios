
#import "QYCLA_HNZoneDetailHeaderView.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_XZZoneGiftUserView.h"
#import "QYCLA_SPButton.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_HNZoneDetailHeaderView ()
@property (nonatomic, strong) HNZoneDetailModel *qyParm_detailModel;
@property (nonatomic, weak) UIView *qyParm_sendGiftView;
@property (nonatomic, weak) UIImageView *qyParm_sendGiftImageView;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_sendGiftButton;
@property (nonatomic, assign) CGFloat qyParm_lastHeight;

@property (nonatomic, strong) NSMutableArray<QYCLA_XZZoneGiftUserView *> *qyParm_buttons;



@property (nonatomic, strong) UIView *qyParm_topView;

@property (nonatomic, strong) UILabel *qyParm_leftLabel;

@property (strong, nonatomic) UIButton *qyParm_followbtn;

@end
@implementation QYCLA_HNZoneDetailHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = kBackgroundColor;
        [self ttz_createView];
    }
    return self;
}

- (void)ttz_createView {
    
    MJWeakSelf;
    
    QYCLA_HNZoneContainerView *containerView = [[QYCLA_HNZoneContainerView alloc] init];
    [self addSubview:containerView];
    self.containerView = containerView;
    containerView.qyParm_moreButton.hidden = true;
    containerView.qyParm_topLab.hidden = true;
    containerView.qyParm_timeLabel.hidden = true;

    containerView.layer.borderWidth = 1;
    containerView.layer.borderColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:250/255.0 alpha:1.0].CGColor;

    containerView.layer.backgroundColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:1.0].CGColor;
    containerView.layer.cornerRadius = 12;
    containerView.layer.shadowColor = [UIColor colorWithRed:43/255.0 green:39/255.0 blue:58/255.0 alpha:0.02].CGColor;
    containerView.layer.shadowOffset = CGSizeMake(0,0);
    containerView.layer.shadowOpacity = 1;
    containerView.layer.shadowRadius = 4;
    
    
    _qyParm_followbtn = [[UIButton alloc] init];
    [_qyParm_followbtn.titleLabel setFont:kGlobelRegularFont(12)];
    [_qyParm_followbtn setImage:kIMAGEMake(kHMD("homepage_follow_add_true_black")) forState:UIControlStateSelected];
    [_qyParm_followbtn setImage:kIMAGEMake(kHMD("homepage_follow_add_black")) forState:UIControlStateNormal];
    [_qyParm_followbtn addTarget:self action:@selector(followClick:) forControlEvents:(UIControlEventTouchUpInside)];
    [containerView addSubview:_qyParm_followbtn];
    
    [_qyParm_followbtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(containerView.qyParm_avatarView);
        make.right.offset(-kMargin16);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(25), kScaleWidth(25)));
    }];
    
    kWeakObj(self);
    containerView.qyParm_clickHandler = ^(QYCLA_HNZoneLayout * _Nonnull layout, TTZZoneDetailViewClickType type, QYCLA_HNZoneContainerView * _Nonnull containerView) {
        kStrongObj(self);
        self.qyParm_clickHandler(self.qyParm_detailModel, type, self);
    };
    
    UIView *qyParm_sendGiftView = [[UIView alloc] init];
    qyParm_sendGiftView.backgroundColor = [UIColor whiteColor];
    [qyParm_sendGiftView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        if (weakSelf.qyParm_pushGiftListHandler && weakSelf.qyParm_detailModel.gift_list.count > 0) {
             weakSelf.qyParm_pushGiftListHandler();
         }
     }]];
    [self addSubview:qyParm_sendGiftView];
    self.qyParm_sendGiftView = qyParm_sendGiftView;
    qyParm_sendGiftView.layer.cornerRadius = 12;
    
    
    UIView *qyParm_topView = [[UIView alloc] init];
    [qyParm_sendGiftView addSubview:qyParm_topView];
    self.qyParm_topView = qyParm_topView;
    
    qyParm_topView.whc_Height(kScaleWidth(38)).whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0);
    
    UIView *bottomView = [[UIView alloc] init];
    [qyParm_sendGiftView addSubview:bottomView];
    [bottomView whc_AutoSize:0 top:0 right:0 bottom:0];
    
    SDAnimatedImageView *imgad = [SDAnimatedImageView new];
    imgad.image = [SDAnimatedImage imageNamed:[kHMD("scyl2")qyFunc_AppendGif]];

    

    QYCLA_GradientButton *qyParm_sendGiftButton = [[QYCLA_GradientButton alloc] init];
    [qyParm_sendGiftButton addTarget:self action:@selector(sendGift) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_sendGiftButton addSubview:imgad];
    [bottomView addSubview:qyParm_sendGiftButton];
    self.qyParm_sendGiftButton = qyParm_sendGiftButton;
    
    qyParm_sendGiftButton.whc_RightSpace(kMargin16).whc_CenterY(0).whc_Size(kScaleWidth(36), kScaleWidth(36));
    imgad.whc_SizeEqualView(qyParm_sendGiftButton).whc_CenterToView(CGPointZero, qyParm_sendGiftButton);
    
    
    for (int i = 0; i < qyParm_GIFT_MAX_DT; i++) {
        QYCLA_XZZoneGiftUserView *userView = [[QYCLA_XZZoneGiftUserView alloc] init];
        [userView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(UITapGestureRecognizer* sender) {
            QYCLA_XZZoneGiftUserView *view = sender.view;
            if (!view.qyParm_giftModel) {
                if (weakSelf.qyParm_sendGiftHandler) {
                    weakSelf.qyParm_sendGiftHandler(weakSelf);
                }
            } else {
                if (weakSelf.showUserAction) {
                    weakSelf.showUserAction(view.qyParm_giftModel);
                }
            }
            
        }]];
        userView.tag = i;
        [bottomView addSubview:userView];
        [self.qyParm_buttons addObject:userView];
    }
    
    [self.qyParm_buttons mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:25 leadSpacing:21 tailSpacing:21];
    
    [self.qyParm_buttons mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(qyParm_topView.mas_bottom);
        make.bottom.equalTo(bottomView.mas_bottom);
    }];
    
    
    UILabel *qyParm_leftLabel = [[UILabel alloc] init];
    qyParm_leftLabel.text = @"礼物榜";
    qyParm_leftLabel.textColor = kTitleColor222;
    qyParm_leftLabel.font = kGlobelMediumFont(14);
    qyParm_leftLabel.textAlignment = NSTextAlignmentCenter;
    [qyParm_topView addSubview:qyParm_leftLabel];
    
    [qyParm_leftLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(qyParm_topView);
        make.left.offset(kScaleWidth(16));
    }];
    
    QYCLA_SPButton *button = [[QYCLA_SPButton alloc] initWithImagePosition:(SPButtonImagePositionRight)];
    [button setImage:[UIImage imageNamed:kHMD("app_right")] forState:(UIControlStateNormal)];


    [button setTitleColor:kTitleColor999 forState:(UIControlStateNormal)];
    button.titleLabel.font = kGlobelRegularFont(12);
    button.userInteractionEnabled = false;
    [qyParm_topView addSubview:button];
    [button mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(qyParm_topView);
        make.right.offset(-kScaleWidth(16));
    }];
    
    self.qyParm_rightButton = button;
    
    
    self.qyParm_leftLabel = [[UILabel alloc] init];
    self.qyParm_leftLabel.text = @"送个礼物助力一下吧~";
    self.qyParm_leftLabel.textColor = kTitleColor222;
    self.qyParm_leftLabel.font = kGlobelRegularFont(14);
    [bottomView addSubview:self.qyParm_leftLabel];
    
    [self.qyParm_leftLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16));
        make.centerY.equalTo(bottomView);
    }];
}

- (void)sendGift{
    
    if (self.qyParm_sendGiftHandler) {
        self.qyParm_sendGiftHandler(self);
    }
    
}

- (void)qyFunc_followButtonClick {
    
    [self.containerView qyFunc_followButtonClick];
}

- (void)qyFunc_setHeanderViewDataWithDetailModel:(HNZoneDetailModel *)qyParm_detailModel needLayout:(BOOL)needLayout {
    
    self.qyParm_detailModel = qyParm_detailModel;
    
    self.qyParm_followbtn.selected = [self.qyParm_detailModel.is_like_user isEqualToString:@"Y"] ? true : false;




    [self setFollowBtnStatus:self.qyParm_followbtn.selected];
    
    CGFloat tempHeight = 0;
    
    QYCLA_HNZoneLayout *layout = [[QYCLA_HNZoneLayout alloc] init];
    
    [layout qyFunc_layoutWithZoneModel:qyParm_detailModel.posts_detail];
    
    [self.containerView qyFunc_setViewDataWithLayout:layout];
    
    if (qyParm_detailModel.gift_list.count == 0) {
        self.qyParm_sendGiftButton.hidden = false;
        [self.qyParm_buttons enumerateObjectsUsingBlock:^(QYCLA_XZZoneGiftUserView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            obj.hidden = true;
        }];
        
        self.qyParm_topView.hidden = true;
        
        [self.qyParm_topView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(1);
        }];
        
    } else if (qyParm_detailModel.gift_list.count >= qyParm_GIFT_MAX_DT) {
        self.qyParm_sendGiftButton.hidden = false;
        [self.qyParm_buttons enumerateObjectsUsingBlock:^(QYCLA_XZZoneGiftUserView *obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if (idx == 5) {
                obj.hidden = true;
            } else {
                obj.hidden = false;
            }
            obj.qyParm_giftModel = qyParm_detailModel.gift_list[idx];
        }];
        self.qyParm_topView.hidden = false;
        
        [self.qyParm_topView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(38));
        }];
        
        self.qyParm_leftLabel.hidden = true;
    } else {
        self.qyParm_sendGiftButton.hidden = true;
        self.qyParm_topView.hidden = false;
        [self.qyParm_buttons enumerateObjectsUsingBlock:^(QYCLA_XZZoneGiftUserView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            obj.hidden = false;
            if (idx < qyParm_detailModel.gift_list.count) {
                obj.qyParm_giftModel = qyParm_detailModel.gift_list[idx];
            }
        }];
        self.qyParm_leftLabel.hidden = true;
        [self.qyParm_topView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(38));
        }];
    }
    
     
    CGFloat x = kMargin16;
    CGFloat y = kMargin16;
    CGFloat w = kWidth - (x*2);
    CGFloat h = layout.qyParm_containerViewLayout.size.height-kMargin16;
    self.containerView.frame = CGRectMake(x, y, w, h);

    if (needLayout == YES) {
        
        tempHeight = self.containerView.bottom;
        
        
        CGFloat sendGiftViewX = kMargin16;
        CGFloat sendGiftViewY = tempHeight + kMargin16;
        CGFloat sendGiftViewW = kWidth - sendGiftViewX*2;
        CGFloat sendGiftViewH = qyParm_detailModel.gift_list.count == 0 ? kScaleWidth(55) : kScaleWidth(114);
        self.qyParm_sendGiftView.frame = CGRectMake(sendGiftViewX, sendGiftViewY, sendGiftViewW, sendGiftViewH);
        
        tempHeight += sendGiftViewH;
        tempHeight += kMargin16*2;
        self.frame = CGRectMake(0, 0, kWidth, tempHeight);
        if (self.qyParm_lastHeight != tempHeight) {
            if (self.qyParm_updateLayoutHandler) {
                self.qyParm_updateLayoutHandler(self);
            }
        }
        self.qyParm_lastHeight = tempHeight;
        self.viewHeight = tempHeight;
    }
}


- (NSMutableArray *)qyParm_buttons {
    if (!_qyParm_buttons) {
        _qyParm_buttons = @[].mutableCopy;
    }
    return _qyParm_buttons;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
}
- (void)followClick:(UIButton *)sender {
    
    kWeakObj(self);
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/setFollow") pamameters:@{kHMD("to_user_id"):self.qyParm_detailModel.posts_detail.user_id,kHMD("remove_flg"):sender.selected?@"Y":@"N"} qySucHandler:^(id  _Nonnull responseObject) {




         kStrongObj(self);
         [self setFollowBtnStatus:!sender.selected];
     } qyFiaHandler:^(NSError * _Nonnull error) {
     }];
}
- (void)setFollowBtnStatus:(BOOL)selected {
    [_qyParm_followbtn setSelected:selected];
}



@end

