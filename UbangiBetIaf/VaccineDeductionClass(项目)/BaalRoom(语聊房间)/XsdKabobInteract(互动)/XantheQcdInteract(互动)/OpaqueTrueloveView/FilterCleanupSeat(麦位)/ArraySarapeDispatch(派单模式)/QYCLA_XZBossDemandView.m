
#import "QYCLA_XZBossDemandView.h"
#import "UITextView+XZTextView.h"
#import "LEEAlert.h"
#import "QYCLA_XZBossSelectView.h"
#import "QYCLA_VoiceRoomBaseModel.h"
#import "WHC_AutoLayout.h"

typedef enum : NSUInteger {
    XZBossDemandChildViewTypeDefault,
    XZBossDemandChildViewTypeSingle,
    XZBossDemandChildViewTypeRemark,
} XZBossDemandChildViewType;



@implementation XZBossDemandModel

@end


@interface XZBossDemandChildView : UIView

- (instancetype)initWithType:(XZBossDemandChildViewType)type leftTitle:(NSString *)leftTitle;

@property (assign, nonatomic) XZBossDemandChildViewType viewType;

@property (copy, nonatomic) NSString *title;

@property (strong, nonatomic) UILabel *qyParm_rightLabel;

@property (strong, nonatomic) UITextView *centerTextView;

@property (strong, nonatomic) UIImageView *qyParm_rigthImg;

@property (assign, nonatomic) NSInteger viewH;


@property (strong, nonatomic) UITextField *qyParm_leftMoenyTextView;

@property (strong, nonatomic) UITextField *qyParm_rightMoenyTextView;

@property (copy, nonatomic) void(^qyParm_tapAction)(NSString *leftTitle);


@end

@implementation XZBossDemandChildView

- (instancetype)initWithType:(XZBossDemandChildViewType)type leftTitle:(NSString *)leftTitle{
    if (self == [super init]) {
        [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_cilkAction:)]];
        self.viewType = type;
        self.title = leftTitle;
        [self initUI];
    }
    return self;
}

- (NSInteger)viewH {
    return self.viewType == XZBossDemandChildViewTypeRemark ? kScaleWidth(96) : kScaleWidth(34);
}

- (void)initUI {
    
    kCornerViewBorderRadius(self, 4, 1, kColor(0xEDEDED));
    
    UILabel *qyParm_leftLabel = [[UILabel alloc] init];
    qyParm_leftLabel.text = self.title;
    qyParm_leftLabel.font = kGlobelRegularFont(14);
    qyParm_leftLabel.textColor = kTitleColor666;
    [self addSubview:qyParm_leftLabel];
    
    [qyParm_leftLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self);
        make.left.offset(kScaleWidth(10));
    }];
    
    if (self.viewType == XZBossDemandChildViewTypeDefault) {
        UILabel *qyParm_rightLabel = [[UILabel alloc] init];
        qyParm_rightLabel.font = kGlobelRegularFont(14);
        qyParm_rightLabel.textColor = kColor(0x2b273a);
        [self addSubview:qyParm_rightLabel];
        self.qyParm_rightLabel = qyParm_rightLabel;
        
        UIImageView *qyParm_rightImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("icon_choice")]];

        [self addSubview:qyParm_rightImg];
        self.qyParm_rigthImg = qyParm_rightImg;
        [qyParm_rightImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.right.offset(kScaleWidth(-13));
        }];
        
        [qyParm_rightLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.right.equalTo(qyParm_rightImg.mas_left).offset(kScaleWidth(-4));
        }];
    } else if (self.viewType == XZBossDemandChildViewTypeSingle) {
        
        self.qyParm_rightMoenyTextView = [[UITextField alloc] init];
        self.qyParm_rightMoenyTextView.textAlignment = NSTextAlignmentCenter;
        self.qyParm_rightMoenyTextView.font = kGlobelRegularFont(14);
        self.qyParm_rightMoenyTextView.keyboardType = UIKeyboardTypeNumberPad;
        [self addSubview:self.qyParm_rightMoenyTextView];
        
        [self.qyParm_rightMoenyTextView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.offset(kScaleWidth(-10));
            make.centerY.equalTo(self);
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(30), kScaleWidth(20)));
        }];
        
        UIView *rightLineView = [[UIView alloc] init];
        rightLineView.backgroundColor = kColor(0x979797);
        [self addSubview:rightLineView];
        [rightLineView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.bottom.equalTo(self.qyParm_rightMoenyTextView);
            make.width.equalTo(self.qyParm_rightMoenyTextView);
            make.height.offset(1);
        }];
        
        UIView *lineView1 = [[UIView alloc] init];
        lineView1.backgroundColor = [UIColor blackColor];
        [self addSubview:lineView1];

        [lineView1 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(CGSizeMake(8, 1));
            make.centerY.equalTo(self);
            make.right.equalTo(self.qyParm_rightMoenyTextView.mas_left).offset(kScaleWidth(-14));
        }];

        self.qyParm_leftMoenyTextView = [[UITextField alloc] init];
        self.qyParm_leftMoenyTextView.textAlignment = NSTextAlignmentCenter;
        self.qyParm_leftMoenyTextView.font = kGlobelRegularFont(14);
        self.qyParm_leftMoenyTextView.keyboardType = UIKeyboardTypeNumberPad;
        [self addSubview:self.qyParm_leftMoenyTextView];

        [self.qyParm_leftMoenyTextView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.equalTo(lineView1.mas_left).offset(kScaleWidth(-14));
            make.centerY.equalTo(self);
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(30), kScaleWidth(20)));
        }];
        
        UIView *leftLineView = [[UIView alloc] init];
        leftLineView.backgroundColor = kColor(0x979797);
        [self addSubview:leftLineView];
        [leftLineView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.bottom.equalTo(self.qyParm_leftMoenyTextView);
            make.width.equalTo(self.qyParm_leftMoenyTextView);
            make.height.offset(1);
        }];
        
        
    } else if (self.viewType == XZBossDemandChildViewTypeRemark) {
        
        
        
        [qyParm_leftLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.offset(kScaleWidth(7));
            make.left.offset(kScaleWidth(10));
        }];
        
        self.centerTextView = [[UITextView alloc] init];
        self.centerTextView.placeholder = @"简单描述老板需求";
        self.centerTextView.qyParm_limitLength = @20;
        self.centerTextView.qyParm_placeholderAlignment = NSTextAlignmentLeft;
        [self addSubview:self.centerTextView];
        
        [self.centerTextView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(qyParm_leftLabel);
            make.top.equalTo(qyParm_leftLabel.mas_bottom);
            make.right.bottom.offset(kScaleWidth(-7));
        }];
        
    }
}

- (void)qyParm_cilkAction:(UITapGestureRecognizer *)tap {
    if (self.qyParm_tapAction) {
        self.qyParm_tapAction(self.title);
    }
    
    
}

@end


@interface QYCLA_XZBossDemandView ()

@property (strong, nonatomic) NSMutableArray <XZBossDemandChildView *>*qyParm_cofigViews;

@property (strong, nonatomic) NSMutableArray *qyParm_skillLists;

@property (strong, nonatomic) QYCLA_XZBossSelectView *selectView1;


@property (strong, nonatomic) UIButton *qyParm_sumbitBtn;

@property (strong, nonatomic) XZBossDemandModel *qyParm_seletedModel;
@end

@implementation QYCLA_XZBossDemandView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
        
        [self getData];
        
        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillChangeFrame:) name:UIKeyboardWillChangeFrameNotification object:nil];
        
    }
    return self;
}

- (void)initUI {
    MJWeakSelf;
    self.frame = CGRectMake(0, 0, kWidth - 58, kScaleWidth(360));
    
    [self qyFunc_cornerAllCornersWithCornerRadius:12];
    
    self.backgroundColor = [UIColor whiteColor];
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"派单中心";
    titleLabel.font = kGlobelRegularFont(17);
    [self addSubview:titleLabel];
    
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.offset(17);
    }];
    
    UIButton *disBtn = [[UIButton alloc] init];
    [disBtn setImage:[UIImage imageNamed:kHMD("icon_cancel")] forState:(UIControlStateNormal)];

    [disBtn addTarget:self action:@selector(qyParm_disAction) forControlEvents:(UIControlEventTouchUpInside)];
    [self addSubview:disBtn];
    
    [disBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(titleLabel);
        make.right.offset(-20);
    }];
    
    NSArray *qyParm_leftArr = @[@"技能",@"性别",@"单价",@"备注"];
//    ,@"陪伴方式",@"陪伴时长"
    __block XZBossDemandChildView *qyParm_defaultView;
    
    [qyParm_leftArr enumerateObjectsUsingBlock:^(NSString *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        XZBossDemandChildViewType type = idx == 2 ? XZBossDemandChildViewTypeSingle : idx == 3 ?XZBossDemandChildViewTypeRemark : XZBossDemandChildViewTypeDefault;
        
        XZBossDemandChildView *view = [[XZBossDemandChildView alloc] initWithType:type leftTitle:obj];
        [self addSubview:view];
        
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self);
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(286), view.viewH));
            if (idx == 0) {
                make.top.equalTo(disBtn.mas_bottom).offset(16);
            } else {
                make.top.equalTo(qyParm_defaultView.mas_bottom).offset(8);
            }
        }];
        
        view.qyParm_tapAction = ^(NSString *leftTitle) {
          [weakSelf hideKeyBord];
            if ([leftTitle isEqualToString:@"技能"]) {
                [weakSelf showWithType:1];
            } else if ([leftTitle isEqualToString:@"性别"]) {
                [weakSelf showWithType:2];
            } else if ([leftTitle isEqualToString:@"陪伴方式"]) {
                [weakSelf showWithType:2];
            } else if ([leftTitle isEqualToString:@"陪伴时长"]) {
                [weakSelf showWithType:3];
            } else {
                [weakSelf hideSeletedView];
            }
        };
        
        [self.qyParm_cofigViews addObject:view];
        qyParm_defaultView = view;
    }];
    
    
    UIButton *qyParm_sumbitBtn = [[UIButton alloc] init];
    [qyParm_sumbitBtn setTitle:@"确定发单" forState:(UIControlStateNormal)];
    [qyParm_sumbitBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    [qyParm_sumbitBtn addTarget:self action:@selector(qyParm_sumbitAction) forControlEvents:(UIControlEventTouchUpInside)];
    [qyParm_sumbitBtn setBackgroundColor:kColor(0xDEDEDE)];
    qyParm_sumbitBtn.titleLabel.font = kGlobelRegularFont(12);
    [self addSubview:qyParm_sumbitBtn];
    self.qyParm_sumbitBtn = qyParm_sumbitBtn;
    
    [qyParm_sumbitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(100), kScaleWidth(40)));
        make.top.equalTo(qyParm_defaultView.mas_bottom).offset(kScaleWidth(22));
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [qyParm_sumbitBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(40)/2];
    });
    
    
    [self addSubview:self.selectView1];
    
    self.selectView1.whc_TopSpaceToView(0, self.qyParm_cofigViews.firstObject).whc_LeftSpaceEqualView(self.qyParm_cofigViews.firstObject).whc_RightSpaceEqualView(self.qyParm_cofigViews.firstObject).whc_Height(0);
    
    
    [self addShadowToView:self.selectView1 withColor:kColor(0x0C0031)];
}

- (void)showWithType:(NSInteger)type {
//    if (type == 2 || type == 3) {
//        if (self.qyParm_seletedModel == nil) {
//            [Toast showTipsViewWithString:@"请先选择技能"];
//            return;
//        }
//    }
    MJWeakSelf
    switch (type) {
        case 1:
        {
            self.selectView1.data = self.qyParm_skillLists;
            self.selectView1.qyParm_cilkAction = ^(id  _Nonnull model) {
                XZBossDemandModel *qyParm_demandModel = model;
                weakSelf.qyParm_seletedModel = model;
                [weakSelf.qyParm_cofigViews.firstObject.qyParm_rightLabel setText:qyParm_demandModel.skill_name];
                weakSelf.qyParm_cofigViews[2].qyParm_leftMoenyTextView.placeholder = qyParm_demandModel.min_price;
                weakSelf.qyParm_cofigViews[2].qyParm_rightMoenyTextView.placeholder = qyParm_demandModel.max_price;
                [weakSelf hideSeletedView];
            };
        }
            break;
        case 4:
        {
            NSMutableArray *arr = @[].mutableCopy;
            for (NSDictionary *odel in self.qyParm_seletedModel.skill_accompany_type) {
                [arr addObject:[odel objectForKey:kHMD("name")]];

            }
            self.selectView1.data = arr;
            self.selectView1.qyParm_cilkAction = ^(id  _Nonnull model) {
                [weakSelf.qyParm_cofigViews[1].qyParm_rightLabel setText:model];
                [weakSelf hideSeletedView];
            };
        }
            break;
        case 3:
        {
            NSMutableArray *arr = @[].mutableCopy;
            for (NSDictionary *odel in self.qyParm_seletedModel.skill_unit) {
                [arr addObject:[odel objectForKey:kHMD("skill_unit_name")]];

            }
            self.selectView1.data = arr;
            self.selectView1.qyParm_cilkAction = ^(id  _Nonnull model) {
                [weakSelf.qyParm_cofigViews[2].qyParm_rightLabel setText:model];
                [weakSelf hideSeletedView];
            };
        }
            break;
        case 2:
        {
            self.selectView1.data = @[@"男",@"女",@"不限"];
            self.selectView1.qyParm_cilkAction = ^(id  _Nonnull model) {
                [weakSelf.qyParm_cofigViews[1].qyParm_rightLabel setText:model];
                [weakSelf hideSeletedView];
            };
        }
            break;
        default:
            return;
            break;
    }
    self.selectView1.hidden = !self.selectView1.hidden;
    self.selectView1.whc_TopSpaceToView(-1, self.qyParm_cofigViews[type-1]);
    [UIView animateWithDuration:0.5 animations:^{
        weakSelf.selectView1.whc_Height(weakSelf.selectView1.hidden ? 0 : (MIN(9, weakSelf.selectView1.data.count) *36));
        [weakSelf layoutIfNeeded];
    }];
}

- (void)setQyParm_demandModel:(YZERoomOrderDemandModel *)qyParm_demandModel{
    _qyParm_demandModel = qyParm_demandModel;
    XZBossDemandModel *newdemandModel = [XZBossDemandModel new];
    newdemandModel.skill_id = qyParm_demandModel.skill_id;
    newdemandModel.max_price = qyParm_demandModel.max_price;
    newdemandModel.min_price = qyParm_demandModel.min_price;
    self.qyParm_seletedModel = newdemandModel;

    self.qyParm_cofigViews.firstObject.qyParm_rightLabel.text = qyParm_demandModel.skill_name;
//    self.qyParm_cofigViews[1].qyParm_rightLabel.text = qyParm_demandModel.accompany_type;
//    self.qyParm_cofigViews[2].qyParm_rightLabel.text = qyParm_demandModel.skill_unit;
    
    self.qyParm_cofigViews[1].qyParm_rightLabel.text = [qyParm_demandModel.gender qyFunc_returnSexWithUserGender];
    self.qyParm_cofigViews[2].qyParm_leftMoenyTextView.text = qyParm_demandModel.min_price;
    self.qyParm_cofigViews[2].qyParm_rightMoenyTextView.text = qyParm_demandModel.max_price;
    [self.qyParm_cofigViews[3].centerTextView setDataText:qyParm_demandModel.remark];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [self Judge];
    [self hideKeyBord];
}

- (void)hideKeyBord {
    [self Judge];
    [self endEditing:true];
}

- (void)hideSeletedView {
    [self Judge];
    self.selectView1.hidden = YES;
    self.selectView1.whc_Height(0);
}

- (void)keyboardWillChangeFrame:(NSNotification *)info {
    [self Judge];
    [self hideSeletedView];
    
}

- (void)qyParm_disAction {
    [LEEAlert closeWithCompletionBlock:nil];
}

- (void)Judge {
//    self.qyParm_cofigViews[1].qyParm_rightLabel.text.isNotBlank&&  self.qyParm_cofigViews[2].qyParm_rightLabel.text.isNotBlank&&
    if (self.qyParm_cofigViews.firstObject.qyParm_rightLabel.text.isNotBlank &&  self.qyParm_cofigViews[1].qyParm_rightLabel.text.isNotBlank &&
        self.qyParm_cofigViews[2].qyParm_leftMoenyTextView.text.isNotBlank &&
        self.qyParm_cofigViews[2].qyParm_rightMoenyTextView.text.isNotBlank
        ) {
        self.qyParm_sumbitBtn.userInteractionEnabled = YES;
        [self.qyParm_sumbitBtn setBackgroundColor:kThemeColor];
          
    } else {
        self.qyParm_sumbitBtn.userInteractionEnabled = NO;
        [self.qyParm_sumbitBtn setBackgroundColor:kColor(0xDEDEDE)];
    }
    
}

- (NSMutableArray *)qyParm_cofigViews {
    if (!_qyParm_cofigViews) {
        _qyParm_cofigViews = [@[] mutableCopy];
    }
    return _qyParm_cofigViews;
}

- (QYCLA_XZBossSelectView *)selectView1 {
    if (!_selectView1) {
        MJWeakSelf;
        self.selectView1 = [[QYCLA_XZBossSelectView alloc] init];
    }
    return _selectView1;
}


- (void)addShadowToView:(UIView *)theView withColor:(UIColor *)theColor {
    
    theView.layer.shadowColor = [UIColor colorWithRed:120/255.0 green:120/255.0 blue:120/255.0 alpha:0.18].CGColor;
    theView.layer.shadowOffset = CGSizeMake(0,8);
    theView.layer.shadowOpacity = 1;
    theView.layer.shadowRadius = 9;
    theView.layer.cornerRadius = 12;
}


- (void)getData {
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/skill/allChildList") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *list = responseObject[@"d"][@"list"];

        [weakSelf.qyParm_skillLists addObjectsFromArray:[NSArray yy_modelArrayWithClass:[XZBossDemandModel class] json:[list yy_modelToJSONString]]];
        
        if (weakSelf.qyParm_skillLists.count > 0) {
            XZBossDemandModel *model = weakSelf.qyParm_skillLists[0];
            weakSelf.qyParm_cofigViews[2].qyParm_leftMoenyTextView.placeholder = model.min_price;
            weakSelf.qyParm_cofigViews[2].qyParm_rightMoenyTextView.placeholder = model.max_price;
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)qyParm_sumbitAction {
    [self hideKeyBord];

    
    NSString *bossUserid = self.qyParm_roomModel.room_seat.lastObject.user_id;
    
    NSString *minpric = self.qyParm_cofigViews[2].qyParm_leftMoenyTextView.text;
    NSString *maxpric = self.qyParm_cofigViews[2].qyParm_rightMoenyTextView.text;

    if (self.qyParm_seletedModel) {
        if (minpric.integerValue < self.qyParm_seletedModel.min_price.integerValue) {
            [Toast showTipsViewWithString:kstrForMat(@"最低价格不能低于", self.qyParm_seletedModel.min_price)];
            return;
        }
        if (maxpric.integerValue > self.qyParm_seletedModel.max_price.integerValue) {
            [Toast showTipsViewWithString:kstrForMat(@"最高价格不能高于", self.qyParm_seletedModel.max_price)];
            return;
        }
    }

    
    NSDictionary *qyParm_dict = @{
        @"user_id" :bossUserid,
        @"skill_id" : self.qyParm_seletedModel.skill_id,
        @"gender" :  [self retuenEnWithCN:self.qyParm_cofigViews[1].qyParm_rightLabel.text],
        @"min_price" : minpric,
        @"max_price" : maxpric,
        @"remark" : self.qyParm_cofigViews[3].centerTextView.text,
        @"room_id" : self.qyParm_roomModel.room_id,
//        @"accompany_type":self.qyParm_cofigViews[1].qyParm_rightLabel.text,
//        @"skill_unit":self.qyParm_cofigViews[2].qyParm_rightLabel.text
    };

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/addOrderDemand") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {

            [LEEAlert closeWithCompletionBlock:nil];
            [Toast showTipsViewWithString:@"发布成功"];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        NSString *message = [NSString stringWithFormat:@"%@", [responseObject valueForKey:@"m"]];
        [Toast showTipsViewWithString:message];

    } qyFiaHandler:^(NSError * _Nonnull error) {
        [Toast showTipsViewWithString:@"操作失败"];

    } qyParm_endRefresh:^{
    } showLoading:true];

    
}



- (NSString *)retuenEnWithCN:(NSString *)cn {
    if ([cn isEqualToString:@"男"]) {
        return kMale;


    } else if ([cn isEqualToString:@"女"]) {
        return kFemale;


    } else if ([cn isEqualToString:@"不限"]) {
        return kHMD("unset");


    }
    return @"";




}

- (NSMutableArray *)qyParm_skillLists {
    if (!_qyParm_skillLists) {
        _qyParm_skillLists = [@[] mutableCopy];
    }
    return _qyParm_skillLists;
}



@end
