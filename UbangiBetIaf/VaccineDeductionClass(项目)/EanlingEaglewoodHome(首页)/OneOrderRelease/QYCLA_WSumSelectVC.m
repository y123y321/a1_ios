
#import "QYCLA_WSumSelectVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WSelectSkillCell.h"
#import "WSkillHomeModel.h"
#import "TTTagView.h"
#import "UITextView+XZTextView.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_ConfirmPayPopView.h"
#import "QYCLA_ExchangeBaseController.h"
#import "QYCLA_MyCoinController.h"


@interface QYCLA_WSumSelectVC ()<HWPanModalPresentable,UICollectionViewDataSource, UICollectionViewDelegate>

@property(nonatomic, strong) UICollectionView *topCollectView;

@property(nonatomic, strong) TTTagView *sexTagView;
@property(nonatomic, strong) TTTagView *levelTagView;
@property(nonatomic, strong) TTTagView *accmTypeTagView;
@property(nonatomic, strong) TTTagView *accmDayTagView;
@property(nonatomic, strong) TTTagView *otherTagView;
@property (strong, nonatomic) UITextView *remakeTextView;
@property (strong, nonatomic) UILabel *moenyLab;


@property(nonatomic, strong) WSkillCallSkillPriceModel *selectPriceModel;

@property(nonatomic, strong) WSkillCallWaitModel *payModel;

@end

@implementation QYCLA_WSumSelectVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.view.backgroundColor = kWhiteColor;
    [self setupView];

    [self refreshTag];

    MJWeakSelf
    self.levelTagView.ffPF_cilkAction =
    self.accmTypeTagView.ffPF_cilkAction =
    self.accmDayTagView.ffPF_cilkAction = ^(NSString * _Nonnull text) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [weakSelf refreshCoin];
        });
    };
}


- (void)sumbit {
    
    if (!self.selectPriceModel) {
        return;
    }
    
    __block NSString *sexstr = @"";

    [self.sexTagView.ffPF_selectTags enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        NSString *str1 = [obj objectForKey:kHMD("name")];

        sexstr = [str1 stringByReplacingOccurrencesOfString:@" " withString:@""];

    }];

    __block NSString *str = @"";

    [self.otherTagView.ffPF_selectTags enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        NSString *str1 = [obj objectForKey:kHMD("name")];

        str = [str stringByAppendingString:[str1 substringWithRange:NSMakeRange(1, str1.length-2)]];
        str = [str stringByAppendingString:@","];

    }];
    
    if (self.remakeTextView.text.length > 0) {
        str = [str stringByAppendingString:self.remakeTextView.text];
    }else{
        if (str.length > 0) {
            str = [str substringToIndex:str.length-1];
        }
    }
    
    BOOL isChnage = [QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin.intValue < self.selectPriceModel.skill_price.intValue;
    
    if (isChnage) {
        if (([QYCLA_UserDefaults qyFunc_getUserModel].user_coin.doubleValue/100) +  [QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin.doubleValue < self.selectPriceModel.skill_price.doubleValue) {
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:kstrForMat(kCoinNameTechnician, @"余额不足，是否前往充值") leftTitle:@"取消" rightRititle:@"充值" rightAction:^{
                QYCLA_MyCoinController *myCoin = [[QYCLA_MyCoinController alloc] init];
                [self.navigationController pushViewController:myCoin animated:true];
            }];
        }else{
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:kstrForMat(kCoinNameTechnician, @"余额不足，是否前往兑换") leftTitle:@"取消" rightRititle:@"前往" rightAction:^{
                QYCLA_ExchangeBaseController *vc = [QYCLA_ExchangeBaseController new];
                vc.qyParm_exchangeType = YZEExchangeCoinToTechnician;
                [self.navigationController pushViewController:vc animated:true];
            }];
        }
    }else{
        MJWeakSelf
        QYCLA_ConfirmPayPopView *view = [[QYCLA_ConfirmPayPopView alloc] initChangeCoin:isChnage];
        view.coinName = self.selectPriceModel.skill_price;
        view.sumBitAciton = ^{
            NSDictionary *dic = @{kHMD("wish"):str,kHMD("gender"):sexstr,kHMD("skill_price_id"):self.selectPriceModel.skill_price_id};

            [QYCLA_CommonRequestManager qyFunc_CallPayReleaseOrderWithParameters:dic qySucHandler:^(id  _Nonnull responseObject) {
                weakSelf.payModel = [WSkillCallWaitModel yy_modelWithDictionary: responseObject];
                weakSelf.dissMiss(false, weakSelf.payModel);
                [weakSelf dismissViewControllerAnimated:true completion:nil];
            }];
        };
        [view presentInView:nil];
    }
}


- (void)refreshCoin {
    __block NSInteger selcIndex = 0;
    [self.model.skill enumerateObjectsUsingBlock:^(WSkillCallSkillModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (obj.isSelect) {
            selcIndex = idx;
            *stop = true;
        }
    }];
    WSkillCallSkillModel *model = self.model.skill[selcIndex];
    WSkillCallSkillUnitModel *model2 = [self.accmDayTagView.ffPF_selectTags[0] objectForKey:kHMD("model1")];

    WSkillCallLevelModel *model3 = [self.levelTagView.ffPF_selectTags[0] objectForKey:kHMD("model1")];



    NSDictionary *dci = @{kHMD("skill_id"):model.skill_id,kHMD("level"):model3.technician_level_level,kHMD("accompany_type"):[self.accmTypeTagView.ffPF_selectTags[0] objectForKey:@"id"],kHMD("skill_unit_id"):model2.skill_unit_id};

    
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_CallGetOrderPriceWithParameters:dci qySucHandler:^(id  _Nonnull responseObject) {
        WSkillCallSkillPriceModel *model = [WSkillCallSkillPriceModel yy_modelWithDictionary:responseObject];
        
        weakSelf.selectPriceModel = model;
        [weakSelf refreshViewCoin];
    }];
}

- (void)refreshViewCoin {
    

    NSMutableAttributedString *base = [[NSMutableAttributedString alloc] initWithString:self.selectPriceModel.skill_price];
    base.yy_font = kGlobelMediumFont(20);
    base.yy_color = kRed3Color;
    NSMutableAttributedString *base2 = [[NSMutableAttributedString alloc] initWithString:kstrForMat(@" ", kCoinNameTechnician)];

    base2.yy_font = kGlobelRegularFont(12);
    base2.yy_color = kRed3Color;
    
    [base appendAttributedString:base2];
    self.moenyLab.attributedText = base;
}

- (void)refreshTag {
    self.sexTagView.ffPF_tagsArray = @[];
    self.levelTagView.ffPF_tagsArray = @[];
    self.otherTagView.ffPF_tagsArray = @[];

    [self.model.gender enumerateObjectsUsingBlock:^(NSString * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        NSMutableDictionary *dict = [NSMutableDictionary dictionary];
        [dict setObject:[NSString stringWithFormat:@" %@ ",obj] forKey:@"name"];
    
        if(idx == 0) self.sexTagView.ffPF_defaultSelectTags = @[dict];
        [self.sexTagView FFPf_addTag:dict];
    }];
    
    [self.model.level enumerateObjectsUsingBlock:^(WSkillCallLevelModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        NSMutableDictionary *dict = [NSMutableDictionary dictionary];
        [dict setObject:[NSString stringWithFormat:@" %@ ",obj.technician_level_name] forKey:@"name"];
        [dict setObject:obj forKey:kHMD("model1")];


        if(idx == 0) self.levelTagView.ffPF_defaultSelectTags = @[dict];
        [self.levelTagView FFPf_addTag:dict];
    }];
    
    [self.model.wish_tag enumerateObjectsUsingBlock:^(NSString * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        NSMutableDictionary *dict = [NSMutableDictionary dictionary];
        [dict setObject:[NSString stringWithFormat:@" %@ ",obj] forKey:@"name"];
        [self.otherTagView FFPf_addTag:dict];
    }];
    
    [self didSelectIndexRefreshView:0];
    
    UIScrollView *scrView = [self.view viewWithTag:1110];
    [scrView layoutIfNeeded];
    
    scrView.contentSize = CGSizeMake(kWidth, scrView.subviews.lastObject.whc_maxY + kScaleWidth(20));

}

- (void)didSelectIndexRefreshView:(NSInteger)index {
    self.accmTypeTagView.ffPF_tagsArray = @[];
    self.accmDayTagView.ffPF_tagsArray = @[];

    WSkillCallSkillModel *model = self.model.skill[index];
    
    [model.skill_accompany_type enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        NSString *str = [obj objectForKey:kHMD("name")];

        
        NSMutableDictionary *dict = [NSMutableDictionary dictionaryWithDictionary:obj];
        [dict setObject:[NSString stringWithFormat:@" %@ ",str] forKey:@"name"];
        
        if(idx == 0) self.accmTypeTagView.ffPF_defaultSelectTags = @[dict];
        [self.accmTypeTagView FFPf_addTag:dict];
    }];
    
    [model.skill_unit enumerateObjectsUsingBlock:^(WSkillCallSkillUnitModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        NSMutableDictionary *dict = [NSMutableDictionary dictionary];
        [dict setObject:[NSString stringWithFormat:@" %@ ",obj.skill_unit_name] forKey:@"name"];
        [dict setObject:obj forKey:kHMD("model1")];

        if(idx == 0) self.accmDayTagView.ffPF_defaultSelectTags = @[dict];
        [self.accmDayTagView FFPf_addTag:dict];
    }];
    
    [self refreshCoin];
}



- (void)setupView {
    
    UIScrollView *scrView = [UIScrollView new];
    scrView.tag = 1110;
    [self.view addSubview:scrView];
    [scrView whc_AutoSize:0 top:-kNoStatusNavigationBarHeight right:0 bottom:0];
    scrView.showsVerticalScrollIndicator = false;
    scrView.contentSize = CGSizeMake(kWidth, kScaleWidth(880));
    
    UILabel *lab1 = [self backTitleLab:@"技能"];
    [scrView addSubview:lab1];
    lab1.whc_LeftSpace(kScaleWidth(24)).whc_TopSpace(kScaleWidth(31));
    
    


    

    
    
    [scrView addSubview:self.topCollectView];
    self.topCollectView.whc_TopSpace(kScaleWidth(64)).whc_LeftSpace(0).whc_Width(kWidth).whc_Height(kScaleWidth(66));

    
    UILabel *lab2 = [self backTitleLab:@"对方的性别"];
    [scrView addSubview:lab2];
    lab2.whc_LeftSpaceEqualView(lab1).whc_TopSpace(kScaleWidth(158));

    CGFloat topSpac = 0;
    
    [scrView addSubview:self.sexTagView];
    self.sexTagView.whc_LeftSpace(kScaleWidth(12)).whc_TopSpaceToView(topSpac, lab2).whc_Width(kWidth -32);

    
    UILabel *lab3 = [self backTitleLab:@"对方的等级"];
    [scrView addSubview:lab3];
    lab3.whc_LeftSpaceEqualView(lab1).whc_TopSpaceToView(kScaleWidth(18), self.sexTagView);
    
    [scrView addSubview:self.levelTagView];
    self.levelTagView.whc_LeftSpaceEqualView(self.sexTagView).whc_WidthEqualView(self.sexTagView).whc_TopSpaceToView(topSpac, lab3);

    
    UILabel *lab4 = [self backTitleLab:@"陪伴方式"];
    [scrView addSubview:lab4];
    lab4.whc_LeftSpaceEqualView(lab1).whc_TopSpaceToView(kScaleWidth(18), self.levelTagView);

    [scrView addSubview:self.accmTypeTagView];
    self.accmTypeTagView.whc_LeftSpaceEqualView(self.sexTagView).whc_TopSpaceToView(topSpac, lab4).whc_WidthEqualView(self.sexTagView);

    UILabel *lab5 = [self backTitleLab:@"陪伴时长"];
    [scrView addSubview:lab5];
    lab5.whc_LeftSpaceEqualView(lab1).whc_TopSpaceToView(kScaleWidth(18), self.accmTypeTagView);

    [scrView addSubview:self.accmDayTagView];
    self.accmDayTagView.whc_LeftSpaceEqualView(self.sexTagView).whc_TopSpaceToView(topSpac, lab5).whc_WidthEqualView(self.sexTagView);

    UILabel *lab6 = [self backTitleLab:@"希望他/她"];
    [scrView addSubview:lab6];
    lab6.whc_LeftSpaceEqualView(lab1).whc_TopSpaceToView(kScaleWidth(18), self.accmDayTagView);
    
    [scrView addSubview:self.otherTagView];
    self.otherTagView.whc_LeftSpaceEqualView(self.sexTagView).whc_TopSpaceToView(topSpac, lab6).whc_WidthEqualView(self.sexTagView);

    UILabel *lab7 = [self backTitleLab:@"其他期望"];
    [scrView addSubview:lab7];
    lab7.whc_LeftSpaceEqualView(lab1).whc_TopSpaceToView(kScaleWidth(18), self.otherTagView);

    
    UIView *textViewCtView= [[UIView alloc] init];
    textViewCtView.backgroundColor = kBackgroundColor;
    [scrView addSubview:textViewCtView];
    textViewCtView.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(12), lab7).whc_Size(kWidth-kScaleWidth(32), kScaleWidth(100));
    
    [textViewCtView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    
    UITextView *textView = [[UITextView alloc] init];
    textView.backgroundColor = [UIColor clearColor];
    textView.placeholder = @"请输入期望内容";
    textView.qyParm_placeholderAlignment = NSTextAlignmentLeft;
    textView.qyParm_limitLength = @50;
    textView.font = kGlobelRegularFont(12);
    [textViewCtView addSubview:textView];
    [textView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kScaleWidth(10));
        make.right.bottom.offset(-kScaleWidth(10));
    }];
    self.remakeTextView = textView;

    
    UIImageView *coimImg = [UIImageView qyFunc_markImageByName:kHMD("technician_coin_icon")];
    [scrView addSubview:coimImg];
    coimImg.whc_SizeWH(kScaleWidth(20)).whc_TopSpaceToView(kScaleWidth(34), textViewCtView).whc_LeftSpace(kMargin16);
    
    _moenyLab = [UILabel newLabByColor:kRed3Color font:kGlobelMediumFont(20)];
    _moenyLab.text = kHMD("0.00");

    [scrView addSubview:_moenyLab];
    _moenyLab.whc_CenterYToView(0, coimImg).whc_LeftSpaceToView(5, coimImg);
    
    QYCLA_GradientButton *qyParm_exchangeButton = [[QYCLA_GradientButton alloc] init];
    qyParm_exchangeButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_exchangeButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_exchangeButton addTarget:self action:@selector(sumbit) forControlEvents:UIControlEventTouchUpInside];
    qyParm_exchangeButton.layer.masksToBounds = true;
    qyParm_exchangeButton.layer.cornerRadius = kScaleWidth(20);
    [qyParm_exchangeButton setTitle:@"立即召唤" forState:UIControlStateNormal];
    [qyParm_exchangeButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [scrView addSubview:qyParm_exchangeButton];
    
    qyParm_exchangeButton.whc_Size(kScaleWidth(130), kScaleWidth(40)).whc_CenterYToView(0, _moenyLab).whc_LeftSpace(kScaleWidth(229));
    

}


- (UILabel *)backTitleLab:(NSString *)str {
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(14)];
    lab1.text = str;
    
    return lab1;
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.model.skill.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_WSelectSkillCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("cell") forIndexPath:indexPath];


    WSkillCallSkillModel *model = self.model.skill[indexPath.row];
    [cell setModel2:model];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    [self.model.skill enumerateObjectsUsingBlock:^(WSkillCallSkillModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        obj.isSelect = false;
    }];
    WSkillCallSkillModel *model = self.model.skill[indexPath.row];
    model.isSelect = true;
    [collectionView reloadData];
    [self didSelectIndexRefreshView:indexPath.row];
    [collectionView scrollToItemAtIndexPath:indexPath atScrollPosition:(UICollectionViewScrollPositionNone) animated:true];
}

- (void)setModel:(WSkillCallEaysModel *)model{
    _model = model;
    if (model.skill.count > 0) {
        WSkillCallSkillModel *model = self.model.skill[0];
        model.isSelect = true;
    }
}

- (UICollectionView *)topCollectView{
    if (!_topCollectView) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        layout.itemSize = CGSizeMake(kScaleWidth(120), kScaleWidth(64));
        layout.minimumLineSpacing = kScaleWidth(10);
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.bounces = false;
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.backgroundColor = [UIColor clearColor];

        collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(24), 0, kMargin16);
        
        [collectionView registerClass:[QYCLA_WSelectSkillCell class] forCellWithReuseIdentifier:kHMD("cell")];



        _topCollectView = collectionView;
    }
    return _topCollectView;
}


- (TTTagView *)sexTagView{
    if (!_sexTagView) {
        _sexTagView = [self backTagView];
    }
    return _sexTagView;
}

- (TTTagView *)levelTagView{
    if (!_levelTagView) {
        _levelTagView = [self backTagView];
    }
    return _levelTagView;
}
- (TTTagView *)accmTypeTagView{
    if (!_accmTypeTagView) {
        _accmTypeTagView = [self backTagView];
    }
    return _accmTypeTagView;
}
- (TTTagView *)accmDayTagView{
    if (!_accmDayTagView) {
        _accmDayTagView = [self backTagView];
    }
    return _accmDayTagView;
}
- (TTTagView *)otherTagView{
    if (!_otherTagView) {
        _otherTagView = [self backTagView];
        _otherTagView.allowsSelection = false;
        _otherTagView.allowsMultipleSelection = true;
    }
    return _otherTagView;
}


- (TTTagView *)backTagView{
    TTTagView *view = [[TTTagView alloc] init];
    view.allowsSelection = true;
    view.ffPF_isCilk = true;
    view.cornerRadius = kScaleWidth(14);
    
    
    view.ffPF_tagFont = kGlobelMediumFont(11);
    view.ffPF_tagSelectedFont = kGlobelMediumFont(11);

    view.ffPF_tagTextColor = kTitleColor666;
    view.ffPF_tagSelectedTextColor = kThemeColor;
    view.ffPF_tagsArray = @[];
    view.lineSpacing = kScaleWidth(12);
    view.ffPF_itemSpacing = kScaleWidth(12);
    view.ffPF_tagBorderColor = [UIColor clearColor];
    view.ffPF_tagSelectedBorderColor = [UIColor clearColor];
    view.ffPF_tagBackgroundColor = kBackgroundColor;
    view.ffPF_tagSelectedBackgroundColor = kThemeAlphaColor(0.1);
    return view;
}





- (CGFloat)qyFunc_getHeight {
    return kScaleWidth(450);
}

- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(450));
}


- (BOOL)showDragIndicator {
    return NO;
}

- (CGFloat)cornerRadius{
    return kScaleWidth(18);
}


- (BOOL)shouldRespondToPanModalGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer {
    CGPoint loc = [panGestureRecognizer locationInView:self.view];
    return !CGRectContainsPoint(self.view.frame, loc);
}



- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
 
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
 
    if (self.navigationController.viewControllers.count == 1) {
        self.dissMiss(true, self.payModel);
    }
}


@end
