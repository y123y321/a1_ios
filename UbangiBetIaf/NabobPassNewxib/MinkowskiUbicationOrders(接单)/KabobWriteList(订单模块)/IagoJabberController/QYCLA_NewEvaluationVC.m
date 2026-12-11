
#import "QYCLA_NewEvaluationVC.h"
#import "QYCLA_SPButton.h"

#import "QYCLA_OrderModel.h"
#import "TTTagView.h"

#import "UITextView+XZTextView.h"
#import "QYCLA_GradientButton.h"

#import "WHC_AutoLayout.h"

@interface QYCLA_NewEvaluationVC ()<HWPanModalPresentable>


@property (strong, nonatomic) UIImageView *iconImgV;
@property (strong, nonatomic) UILabel *nameLab;
@property (strong, nonatomic) UILabel *tiplab;

@property (strong, nonatomic) NSMutableArray<QYCLA_SPButton *> *buttonArr;

@property (strong, nonatomic) TTTagView *tagView;

@property (strong, nonatomic) UITextView *remakeTextView;

@property (strong, nonatomic) UIButton *anonymouBtn;
@property (strong, nonatomic) QYCLA_GradientButton *qyParm_exchangeButton;

@property (strong, nonatomic) QYCLA_SPButton*defaultBtn;

@property (strong, nonatomic) UIView *textViewCtView;

@property (assign, nonatomic) NSInteger vcH;

@property (strong, nonatomic) UIScrollView *scrlView;


@end

@implementation QYCLA_NewEvaluationVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    if (_allData) {
        _vcH = 380;
        [self showData];
    } else {
        [self initDataSource];
        _vcH = 500;
        _remakeTextView.qyParm_limitLength = @50;
    }

}

- (void)showData {
    
    _nameLab.text = _qyParm_orderModel.user_nickname;
    _tiplab.text = _qyParm_orderModel.skill_name;
    [_iconImgV qyFunc_setImageWithUrl:_qyParm_orderModel.user_avatar];
    
    self.anonymouBtn.hidden = true;
    self.qyParm_exchangeButton.hidden = true;
    self.remakeTextView.placeholder = @"";



    self.remakeTextView.userInteractionEnabled = false;
    
    NSDictionary *d = _allData;
    NSString *technician_evaluate_content = d[kHMD("technician_evaluate_content")];

    NSString *technician_evaluate_title = d[kHMD("technician_evaluate_title")];

    NSString *technician_evaluate_score = d[kHMD("technician_evaluate_score")];

    if (!technician_evaluate_content.isNotBlank) {
        self.textViewCtView.hidden = true;
        _vcH -= 100;
    }
    
    if (!technician_evaluate_title.isNotBlank) {
        self.tagView.hidden = true;
        _vcH -= 50;
    } else {
        NSArray *arr = [technician_evaluate_title componentsSeparatedByString:@","];



        [self.tagView setFfPF_defaultSelectTags:arr];
        [arr enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            [self.tagView FFPf_addTag:obj];
        }];
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            self.vcH = self.tagView.height + 300;
        });
    }
    
    self.remakeTextView.text = technician_evaluate_content;
    
    [self.buttonArr enumerateObjectsUsingBlock:^(QYCLA_SPButton * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        obj.userInteractionEnabled = false;
        if ((technician_evaluate_score.intValue == 4 || technician_evaluate_score.intValue == 5) && idx == 0) {
            obj.selected = true;
        }
        if (technician_evaluate_score.intValue == 3 && idx == 1) {
            obj.selected = true;
        }
        
        if ((technician_evaluate_score.intValue == 1 || technician_evaluate_score.intValue == 2)  && idx == 2) {
            obj.selected = true;
        }
        
    }];
    
}

- (void)initDataSource {
    
    _nameLab.text = _qyParm_orderModel.user_nickname;
    _tiplab.text = _qyParm_orderModel.skill_name;
    [_iconImgV qyFunc_setImageWithUrl:_qyParm_orderModel.user_avatar];
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/evaluateTitle") pamameters:@{kHMD("skill_id"): _qyParm_orderModel.skill_id} qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *listTitle = responseObject[@"d"][kHMD("title")];



        
        
        [listTitle enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            
            NSString *title = obj[kHMD("name")];

            [self.tagView FFPf_addTag:[title zz_addSpace]];
        }];

        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            self.scrlView.contentSize = CGSizeMake(kWidth, self.anonymouBtn.bottom + kScaleWidth(40));
        });

        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } qyParm_endRefresh:^{
        
        
    } showLoading:YES];
    
}

- (void)setupUI {
    [super setupUI];
    
    self.view.backgroundColor = [UIColor whiteColor];
    UIScrollView *scView = [UIScrollView new];
    [self.view addSubview:scView];
    self.scrlView = scView;
    scView.contentSize = CGSizeMake(kWidth, _vcH);
    
    [scView whc_AutoSize:0 top:0 right:0 bottom:0];
    
    CGFloat wh = kScaleWidth(48);
    _iconImgV = [[UIImageView alloc] init];
    _iconImgV.userInteractionEnabled = true;
    [_iconImgV addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {

    }]];
    
    [scView addSubview:_iconImgV];
    [_iconImgV mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(32));
        make.left.offset(kMargin16);
        make.size.mas_equalTo(CGSizeMake(wh, wh));
    }];
    [_iconImgV qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(24)];
    
    _nameLab = [UILabel new];
    _nameLab.textColor = kTitleColor222;
    _nameLab.font = kGlobelRegularFont(14);
    [scView addSubview:_nameLab];
    
    [_nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(_iconImgV.mas_right).offset(kScaleWidth(8));
        make.top.equalTo(_iconImgV).offset(1);
    }];
    
    _tiplab = [UILabel new];
    _tiplab.textColor = kTitleColor999;
    _tiplab.font = kGlobelRegularFont(12);
    [scView addSubview:_tiplab];
    
    [_tiplab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(_nameLab);
        make.top.equalTo(_nameLab.mas_bottom).offset(kScaleWidth(9));
    }];
    
    NSArray *buttons = @[@{@"img":@"icon_satisfaction",@"title":@"满意"},@{@"img":@"icon_general",@"title":@"一般"},@{@"img":@"icon_discontent",@"title":@"不满意"}];
    
    UIView *anView = [UIView new];
    NSMutableArray *buttonArr = @[].mutableCopy;
    [buttons enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        QYCLA_SPButton *btn = [[QYCLA_SPButton alloc] init];
        [btn addTarget:self action:@selector(didCilk:) forControlEvents:(UIControlEventTouchUpInside)];
        btn.imagePosition = SPButtonImagePositionTop;
        btn.imageTitleSpace = 5;
        btn.tag = idx == 0 ? 5 : idx == 1 ? 3 : 1;
        [btn setImage:kIMAGEMake(kstrForMat(obj[@"img"], kHMD("_uncheck"))) forState:(UIControlStateNormal)];

        [btn setImage:kIMAGEMake(obj[@"img"]) forState:(UIControlStateSelected)];

        [btn setTitle:obj[kHMD("title")] forState:(UIControlStateNormal)];

        [btn setTitleColor:kTitleColor999 forState:(UIControlStateNormal)];
        [btn setTitleColor:kTitleColor222 forState:(UIControlStateSelected)];
        btn.titleLabel.font = kGlobelRegularFont(14);
        [anView addSubview:btn];
        
        [buttonArr addObject:btn];
    }];
    
    _buttonArr = buttonArr;
    [scView addSubview:anView];
    anView.whc_LeftSpace(0).whc_TopSpaceToView(kMargin16, _iconImgV).whc_Width(kWidth).whc_Height(kScaleWidth(90));

    
    [buttonArr mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedItemLength:kScaleWidth(80) leadSpacing:kScaleWidth(32) tailSpacing:kScaleWidth(32)];
    
    [buttonArr mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(80));
        make.centerY.offset(0);
    }];
    
    self.tagView = [[TTTagView alloc] init];
    self.tagView.allowsSelection = true;
    self.tagView.ffPF_isCilk = true;
    self.tagView.allowsMultipleSelection = true;
    self.tagView.cornerRadius = kScaleWidth(14);
    self.tagView.ffPF_tagTextColor = kTitleColor999;
    self.tagView.ffPF_tagSelectedTextColor = kWhiteColor;
    self.tagView.ffPF_tagFont = kGlobelRegularFont(11);
    self.tagView.ffPF_tagSelectedFont = kGlobelRegularFont(11);
    self.tagView.ffPF_tagsArray = @[];
    self.tagView.lineSpacing = kScaleWidth(12);
    self.tagView.ffPF_itemSpacing = kScaleWidth(12);
    self.tagView.ffPF_tagBorderColor = kColor(0xCCCBD0);
    self.tagView.ffPF_tagSelectedBorderColor = [UIColor clearColor];
    self.tagView.ffPF_tagBackgroundColor = kWhiteColor;
    self.tagView.ffPF_tagSelectedBackgroundColor = kThemeColor;
    [scView addSubview:self.tagView];
    
    
    [self.tagView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.buttonArr.lastObject.mas_bottom).offset(kScaleWidth(24));
        make.left.offset(kScaleWidth(12));
        make.width.offset(kWidth -kScaleWidth(24));
    }];
    
    
    UIView *textViewCtView = [[UIView alloc] init];
    textViewCtView.backgroundColor = kLineColor;
    [scView addSubview:textViewCtView];
    
    _textViewCtView = textViewCtView;
    
    [textViewCtView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kMargin16);
        make.width.offset(kWidth -kScaleWidth(32));
        make.top.equalTo(self.tagView.mas_bottom).offset(kScaleWidth(24));
        make.height.offset(kScaleWidth(100));
    }];
    
    [textViewCtView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    
    UITextView *textView = [[UITextView alloc] init];
    textView.backgroundColor = [UIColor clearColor];
    textView.placeholder = @"如果得到你的夸奖，一定很开心的吧~";
    textView.qyParm_placeholderAlignment = NSTextAlignmentLeft;
    [textViewCtView addSubview:textView];
    [textView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kScaleWidth(10));
        make.right.bottom.offset(-kScaleWidth(10));
    }];
    _remakeTextView = textView;
    
    
    MJWeakSelf;
    _anonymouBtn = [[UIButton alloc] init];
    [_anonymouBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(UIButton *sender) {
        sender.selected = !sender.selected;
        weakSelf.qyParm_exchangeButton.selected = sender.selected;
    }];
    [_anonymouBtn setImage:kIMAGEMake(kHMD("evaluation_icon_unchecked")) forState:(UIControlStateNormal)];

    [_anonymouBtn setImage:kIMAGEMake(kHMD("evaluation_icon_select")) forState:(UIControlStateSelected)];

    [_anonymouBtn setTitle:@" 匿名" forState:(UIControlStateNormal)];
    [_anonymouBtn setTitleColor:kTitleColor999 forState:(UIControlStateNormal)];
    _anonymouBtn.titleLabel.font = kGlobelRegularFont(14);
    [scView addSubview:_anonymouBtn];
    
    
    QYCLA_GradientButton *qyParm_exchangeButton = [[QYCLA_GradientButton alloc] init];
    qyParm_exchangeButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_exchangeButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_exchangeButton addTarget:self action:@selector(pay) forControlEvents:UIControlEventTouchUpInside];
    qyParm_exchangeButton.layer.masksToBounds = true;
    qyParm_exchangeButton.layer.cornerRadius = kScaleWidth(20);
    [qyParm_exchangeButton setTitle:@"提交" forState:UIControlStateNormal];
    [qyParm_exchangeButton setTitle:@"匿名提交" forState:UIControlStateSelected];
    [qyParm_exchangeButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [scView addSubview:qyParm_exchangeButton];
    
    _qyParm_exchangeButton = qyParm_exchangeButton;
    
    [qyParm_exchangeButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(textViewCtView.mas_bottom).offset(kScaleWidth(20));
        make.right.equalTo(textViewCtView);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(132), kScaleWidth(40)));
    }];
    
    [_anonymouBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(qyParm_exchangeButton);
        make.left.equalTo(textViewCtView);
        make.width.offset(kScaleWidth(60));
    }];
  
}

- (void)pay {
    
    if (_defaultBtn == nil) {
        [Toast showTipsViewWithString:@"请选择一个评分~"];
        return;
    }
    
    if (self.tagView.ffPF_selectTags.count > 6 ) {
        [Toast showTipsViewWithString:@"最多选择6个标签"];
        return;
    }
    
    NSMutableArray *tags = [NSMutableArray array];
    [self.tagView.ffPF_selectTags enumerateObjectsUsingBlock:^(NSString *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [tags addObject:[obj stringByReplacingOccurrencesOfString:@" " withString:@""]];



    }];
    
    NSDictionary *qyParm_dict = @{
        @"order_id" : _qyParm_orderModel.order_id,
        @"star" : @(_defaultBtn.tag),
        @"titles" : [tags componentsJoinedByString:@","],
        @"content" : _remakeTextView.text,
        @"public_flg" : !self.anonymouBtn.selected?@"Y":@"N"
    };
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/addComment") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {
        [Toast showTipsViewWithString:@"评价成功"];
        
        [self dismissViewControllerAnimated:true completion:nil];
        
        if (self.endRresh) {
            self.endRresh();
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:YES];
    
}


- (void)didCilk:(UIButton *)btn {
    
    [_buttonArr enumerateObjectsUsingBlock:^(QYCLA_SPButton *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (obj == btn) {
            btn.selected = !btn.selected;
            if (btn.selected) {
                self.defaultBtn = btn;
            } else {
                self.defaultBtn = nil;
            }
        } else {
            obj.selected = false;
        }
    }];
    
    CATransition *transition=[[CATransition alloc]init];
    transition.type= kHMD("RippleEffect");

    transition.subtype=kCATransitionFromLeft;
    transition.duration=0.5f;
    [btn.layer addAnimation:transition forKey:kHMD("sss")];

    
}



- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(_vcH)+kSafeAreaBottomHeight);
}

- (BOOL)shouldAnimatePresentingVC {
    return YES;
}

- (BOOL)showDragIndicator {
    return NO;
}

- (NSTimeInterval)transitionDuration {
    return 1.0;
}

- (CGFloat)springDamping {
    return 1;
}
- (BOOL)shouldRespondToPanModalGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer {
    CGPoint loc = [panGestureRecognizer locationInView:self.view];
    return !CGRectContainsPoint(self.view.frame, loc);
}

@end
