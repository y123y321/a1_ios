
#import "QYCLA_NewOrderDetailView.h"

#import "QYCLA_OrderModel.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_XZListSeletedView.h"

#import "LEEAlert.h"

@interface QYCLA_NewOrderDetailView ()

@property (strong, nonatomic) UIImageView *iconImgV;
@property (strong, nonatomic) UILabel *nameLab;
@property (strong, nonatomic) UILabel *expectationLab;

@property (strong, nonatomic) UILabel *typeLab;

@property (strong, nonatomic) UILabel *lastLab;

@property (strong, nonatomic) UIButton *canleBtn;

@property (strong, nonatomic) NSMutableArray<UILabel *> *rightLabs;
@property (strong, nonatomic) NSMutableArray<UILabel *> *leftLabs;

@property (strong, nonatomic) QYCLA_XZListSeletedView *qyParm_selectView;

@property (strong, nonatomic) NSMutableArray *qyParm_titleArr;

@end

@implementation QYCLA_NewOrderDetailView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    _rightLabs = @[].mutableCopy;
    UIView *bgCtView = [[UIView alloc] init];
    bgCtView.backgroundColor = kColor(0xffffff);
    [self addSubview:bgCtView];
    
    [bgCtView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kMargin16);
        make.right.bottom.offset(-kMargin16);
    }];
    
    
    CGFloat wh = kScaleWidth(48);
    _iconImgV = [[UIImageView alloc] init];
    _iconImgV.userInteractionEnabled = true;
    
    [_iconImgV addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        
        
    }]];
    [bgCtView addSubview:_iconImgV];
    
    [_iconImgV mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kScaleWidth(15));
        make.size.mas_equalTo(CGSizeMake(wh, wh));
    }];
    
    [_iconImgV qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(24)];
    
    _nameLab = [UILabel new];
    _nameLab.textColor = kTitleColor222;
    _nameLab.font = kGlobelRegularFont(14);
    [bgCtView addSubview:_nameLab];
    
    [_nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(_iconImgV.mas_right).offset(kScaleWidth(8));
        make.centerY.equalTo(_iconImgV);
    }];
    
    _typeLab = [UILabel new];
    _typeLab.textColor = kTitleColor222;
    _typeLab.font = kGlobelMediumFont(14);
    [bgCtView addSubview:_typeLab];
    
    [_typeLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(_nameLab);
        make.right.offset(-kMargin16);
    }];
    
    UIView *lineView = [[UIView alloc] init];
    lineView.backgroundColor = kLineColor;
    [bgCtView addSubview:lineView];
    
    [lineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.top.equalTo(_iconImgV.mas_bottom).offset(kMargin16);
        make.height.offset(1);
    }];
    
    
    NSArray *leftArr = @[@"技能",@"陪伴方式",@"陪伴时长",@"其他期望",@"订单编号",@"下单时间",@"开始时间",@"结束时间",@"订单数量",@"订单金额"];
    
    __block UILabel *fristLab;
    
    [leftArr enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        UILabel *orderLab = [UILabel new];
        orderLab.text = obj;
        orderLab.textColor = kTitleColor999;
        orderLab.font = kGlobelRegularFont(14);
        [bgCtView addSubview:orderLab];
        
        
        UILabel *rightLab = [UILabel new];
        rightLab.textColor = kTitleColor222;
        rightLab.font = kGlobelRegularFont(14);
        rightLab.textAlignment = NSTextAlignmentRight;
        rightLab.numberOfLines = 0;
        [bgCtView addSubview:rightLab];
       
        
        [orderLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(lineView);
            if (idx == leftArr.count-1) {
                make.top.equalTo(fristLab.mas_bottom).offset(kMargin16);
                rightLab.textColor = kRed3Color;
                self.lastLab = orderLab;
            } else if (idx > 0) {
                make.top.equalTo(fristLab.mas_bottom).offset(kMargin16);
            } else {
                make.top.equalTo(lineView.mas_bottom).offset(kMargin16);
            }
        }];
        
        [rightLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.equalTo(lineView);
            make.top.equalTo(orderLab);
            make.width.equalTo(bgCtView).multipliedBy(0.6);
        }];
        
        [self.rightLabs addObject:rightLab];
        
        if (idx == 3) {
            fristLab = rightLab;
        } else {
            fristLab = orderLab;
        }
    }];
    
    
    _canleBtn = [[UIButton alloc] init];
    [_canleBtn setTitle:@"取消订单" forState:(UIControlStateNormal)];
    [_canleBtn addTarget:self action:@selector(canleAction:) forControlEvents:(UIControlEventTouchUpInside)];
    [_canleBtn setTitleColor:kTitleColor999 forState:(UIControlStateNormal)];
    _canleBtn.titleLabel.font = kGlobelRegularFont(11);
    [bgCtView addSubview:_canleBtn];
    
    [_canleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.lastLab.mas_bottom).offset(kMargin16);
        make.right.bottom.offset(-kMargin16);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(76), kScaleWidth(28)));
    }];
    
    kCornerViewBorderRadius(_canleBtn, kScaleWidth(14), 1, kColor(0xCCCBD0));
    
    kCornerViewBorderRadius(bgCtView, kScaleWidth(12), 0, [UIColor clearColor]);
    
}

- (void)canleAction:(UIButton *)sender {
    if ([sender.currentTitle containsString:@"退款"]) {
        if (self.qyParm_tkAction) {
            self.qyParm_tkAction(sender.currentTitle);
        }
    } else {
        [self initData];
    }
    
    
}

- (void)initData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/configReason") pamameters:@{@"category" : kHMD("cancel")} qySucHandler:^(id  _Nonnull responseObject) {



        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSString *jsonStr = data[kHMD("reason")];

        [self.qyParm_titleArr removeAllObjects];
        
        for (NSString *title in [jsonStr componentsSeparatedByString:@","]) {



            QYCLA_SkillModel *model = [[QYCLA_SkillModel alloc] init];
            model.title = title;
            [self.qyParm_titleArr addObject:model];
        }
        
        
        self.qyParm_selectView.datas = self.qyParm_titleArr;
        
        LEEAlert.actionsheet.config.
         LeeActionSheetBackgroundColor([UIColor whiteColor]).
         LeeHeaderColor([UIColor clearColor]).
         LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0)).
         LeeActionSheetBottomMargin(0).
         LeeCustomView(self.qyParm_selectView).
         LeeMaxWidth(kWidth).
         LeeShow();
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
    
}

- (QYCLA_XZListSeletedView *)qyParm_selectView {
    if (!_qyParm_selectView) {
        _qyParm_selectView = [[QYCLA_XZListSeletedView alloc] initWithTitle:@"取消原因" isShowVoicTitle:NO];
        _qyParm_selectView.size = CGSizeMake(kWidth, kScaleWidth(250));
        [_qyParm_selectView qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:kScaleWidth(10)];
        MJWeakSelf;
        _qyParm_selectView.qyParm_SeletedCallBack = ^(NSString * _Nonnull seletedRson) {
            [weakSelf canleString:seletedRson];
            [LEEAlert closeWithCompletionBlock:nil];
        };
    }
    return _qyParm_selectView;
}

- (void)canleString:(NSString *)string {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/cancelWaitPayOrder") pamameters:@{kHMD("cancel_desc") : string,kHMD("order_id"):_qyParm_orderModel.order_id} qySucHandler:^(id  _Nonnull responseObject) {



        [Toast showTipsViewWithString:@"取消成功"];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } qyParm_endRefresh:^{
        
    } showLoading:true];
    
}

- (NSMutableArray *)qyParm_titleArr {
    if (!_qyParm_titleArr) {
        _qyParm_titleArr = @[].mutableCopy;
    }
    return _qyParm_titleArr;;
}

- (void)setQyParm_orderModel:(QYCLA_OrderModel *)qyParm_orderModel {
    _qyParm_orderModel = qyParm_orderModel;
    
    if ([_qyParm_orderModel.rigthTitle isEqualToString:@"退款"] && _qyParm_orderModel.isPay) {
        [_canleBtn setTitle:@"申请退款" forState:(UIControlStateNormal)];
        [_canleBtn mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(28));
        }];
    } else if (qyParm_orderModel.order_status == 0) {
        [_canleBtn mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(28));
        }];
    } else {
        [_canleBtn mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(0);
        }];
    }
    
    _typeLab.text = [qyParm_orderModel getStatusText:qyParm_orderModel.order_status isPay:qyParm_orderModel.isPay];
    
    NSString *skill_name = qyParm_orderModel.skill_name;
    NSString *order_accompany_type = qyParm_orderModel.order_accompany_type;
    NSString *order_skill_unit = qyParm_orderModel.order_skill_unit;
    NSString *remark = qyParm_orderModel.order_remark;
    NSString *order_number = qyParm_orderModel.order_number;
    NSString *order_create_time = [qyParm_orderModel.order_create_time qyFunc_returnDateFromTimeStamp];
    NSString *order_start_time =  [qyParm_orderModel.order_start_time qyFunc_returnDateFromTimeStamp];
    NSString *order_finish_time = qyParm_orderModel.order_finish_time.intValue > 0 ?  [qyParm_orderModel.order_finish_time qyFunc_returnDateFromTimeStamp] : @"";


    NSString *order_count = qyParm_orderModel.order_count;

    NSString *order_coin = qyParm_orderModel.isPay ? [NSString stringWithFormat:@"%@%@",qyParm_orderModel.order_coin,kCoinNameTechnician] : [NSString stringWithFormat:@"%@%@",qyParm_orderModel.order_dot,kDotName];
    
    NSArray *rightArr = @[skill_name,order_accompany_type,order_skill_unit,remark,order_number,order_create_time,order_start_time,order_finish_time,order_count,order_coin];
    
    [rightArr enumerateObjectsUsingBlock:^(NSString *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        self.rightLabs[idx].text = obj.isNotBlank ? obj : @"--";



    }];
    
    [self.iconImgV qyFunc_setImageWithUrl:qyParm_orderModel.user_avatar];
    self.nameLab.text = qyParm_orderModel.user_nickname;
    
}


@end
