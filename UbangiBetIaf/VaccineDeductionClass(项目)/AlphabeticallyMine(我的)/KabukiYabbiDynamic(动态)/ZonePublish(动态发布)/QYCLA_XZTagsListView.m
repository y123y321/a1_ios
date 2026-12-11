
#import "QYCLA_XZTagsListView.h"
#import "QYCLA_TagViewModel.h"
#import "QYCLA_QQTagView.h"
#import "QYCLA_RestrictionInput.h"

#define kMaxLength 30

@interface QYCLA_XZTagsListView ()<QQTagViewDelegate,UITextFieldDelegate>

@property (strong, nonatomic) UITextField *searchBar;

@property (strong, nonatomic) UIView *qyParm_editView;

@property(nonatomic, strong) UIScrollView *qyParm_contenScrollView;

@property(nonatomic,strong)NSMutableArray<NSArray *> *qyParm_modelArr;
@property(nonatomic,strong)NSMutableArray *qyParm_hotArr;
@property(nonatomic,strong)NSMutableArray *qyParm_historyArr;
@property(nonatomic,strong)NSMutableArray *qyParm_moreArr;
@property(nonatomic,strong)NSMutableArray *qyParm_creatArr;
@property(nonatomic,strong)NSMutableArray *selectedIndexArr;
@property(nonatomic, strong) NSMutableArray <UILabel *>*qyParm_labels;

@property(nonatomic, strong) QYCLA_QQTagView *selectedView;
@property(nonatomic, strong) QYCLA_QQTagView *qyParm_historyView;
@property(nonatomic, strong) QYCLA_QQTagView *qyParm_hotView;
@property(nonatomic, strong) QYCLA_QQTagView *qyParm_xzNewView;
@property(nonatomic, strong) QYCLA_QQTagView *qyParm_moreView;

@property(nonatomic, strong) UIButton *qyParm_delButton;

@property(nonatomic, assign) BOOL qyParm_isEdit;


@end

@implementation QYCLA_XZTagsListView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
        [self initData];
    }
    return self;
}

- (void)initUI {
    self.backgroundColor = [UIColor whiteColor];
    
    MJWeakSelf;
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"添加标签";
    titleLabel.textColor = kColor(0x2b273a);
    titleLabel.font = kGlobelRegularFont(16);
    [self addSubview:titleLabel];
    
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(14));
        make.centerX.equalTo(self);
    }];
    
    UIButton *disBtn = [[UIButton alloc] init];
    [disBtn setImage:[UIImage imageNamed:kHMD("icon_cancel-1")] forState:(UIControlStateNormal)];

    [disBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [weakSelf qyFunc_dismissAnimated:true completion:nil];
    }];
    [self addSubview:disBtn];
    
    [disBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(titleLabel);
        make.left.offset(kMargin15);
    }];
    
    UIButton *qyParm_addBtn = [[UIButton alloc] init];
    [qyParm_addBtn setTitle:@"添加" forState:(UIControlStateNormal)];
    [qyParm_addBtn setTitleColor:kThemeColor forState:(UIControlStateNormal)];
    qyParm_addBtn.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_addBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        if (weakSelf.addAction) {
            if (self.selectedArr.count > 0) {
                weakSelf.addAction([self.selectedArr componentsJoinedByString:@","]);
                [weakSelf qyFunc_dismissAnimated:true completion:nil];
            } else {
                [Toast showTipsViewWithString:@"最低选择一个标签~"];
            }
        }
    }];
    [self addSubview:qyParm_addBtn];
    
    [qyParm_addBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(titleLabel);
        make.right.offset(-kMargin15);
    }];
    
    
    UIView *qyParm_editView = [[UIView alloc] init];
    qyParm_editView.backgroundColor = kRGBColor(0xf4f5fa, 0.8);
    [self addSubview:qyParm_editView];
    
    [qyParm_editView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.top.equalTo(titleLabel.mas_bottom).offset(kMargin15);
        make.height.offset(kScaleWidth(28));
    }];
    
    self.qyParm_editView = qyParm_editView;
    
    UIImageView *qyParm_leftImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("icon_search")]];

    [qyParm_editView addSubview:qyParm_leftImgView];
    [qyParm_leftImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(qyParm_editView);
        make.left.offset(kMargin15);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(16), kScaleWidth(18)));
    }];
    
    self.searchBar = [[UITextField alloc] init];
    self.searchBar.backgroundColor = kRGBColor(0xf4f5fa, 0.8);;
    self.searchBar.placeholder = @"  搜索你感兴趣的标签";
    self.searchBar.font = kGlobelRegularFont(12);
    self.searchBar.delegate = self;
    self.searchBar.returnKeyType = UIReturnKeySearch;
    self.searchBar.clearButtonMode = UITextFieldViewModeWhileEditing;
    [self.searchBar addTarget:self
                       action:@selector(textFieldDidChangeValue:)
             forControlEvents:UIControlEventEditingChanged];
    
    
    [qyParm_editView addSubview:self.searchBar];
    
    [self.searchBar mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_leftImgView.mas_right).offset(10);
        make.right.top.bottom.equalTo(qyParm_editView);
    }];
    
    [self qyParm_modelArr];
    [self layoutIfNeeded];
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    [self addSubview:scrollView];
    self.qyParm_contenScrollView = scrollView;
    
    NSArray *texts = @[@"选中标签",@"历史记录",@"推荐标签"];
    [texts enumerateObjectsUsingBlock:^(NSString *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        UILabel *label = [[UILabel alloc] init];
        label.text = obj;
        label.textColor = kTitleColor999;
        label.font = kGlobelRegularFont(12);
        [scrollView addSubview:label];
        [self.qyParm_labels addObject:label];
    }];
    
    self.qyParm_labels.firstObject.hidden = true;
    
    self.selectedView = [[QYCLA_QQTagView alloc] initWith:(QQTagStyleEditSlect)];
    self.selectedView .tag = 1;
    self.selectedView.delegate = self;
    self.selectedView.qyParm_tagSpace = 0;
    [scrollView addSubview:self.selectedView];
    
    self.qyParm_historyView = [[QYCLA_QQTagView alloc] init];
    self.qyParm_historyView.tag = 2;
    self.qyParm_historyView.qyParm_tagSpace = 0;
    self.qyParm_historyView.delegate = self;
    [scrollView addSubview:self.qyParm_historyView];
    
    self.qyParm_hotView = [[QYCLA_QQTagView alloc] init];
    self.qyParm_hotView.tag = 3;
    self.qyParm_hotView.delegate = self;
    self.qyParm_hotView.qyParm_tagSpace = 0;
    [scrollView addSubview:self.qyParm_hotView];
    
    self.qyParm_xzNewView = [[QYCLA_QQTagView alloc] init];
    self.qyParm_xzNewView.tag = 4;
    self.qyParm_xzNewView.delegate = self;
    self.qyParm_xzNewView.qyParm_tagSpace = 0;
    [scrollView addSubview:self.qyParm_xzNewView];
    
    self.qyParm_moreView = [[QYCLA_QQTagView alloc] init];
    self.qyParm_moreView.tag = 5;
    self.qyParm_moreView.delegate = self;
    self.qyParm_moreView.qyParm_tagSpace = 0;
    [scrollView addSubview:self.qyParm_moreView];
    
    self.qyParm_xzNewView.hidden = true;
    self.qyParm_moreView.hidden = true;
    
    self.selectedView.frame = CGRectMake(15, 0, kWidth - 30, 0);
    self.qyParm_historyView.frame = CGRectMake(15, 0, kWidth - 30, 0);
    self.qyParm_hotView.frame = CGRectMake(15, 0, kWidth - 30, 0);
    
    self.qyParm_xzNewView.frame = CGRectMake(15, 0, kWidth - 30, 0);
    self.qyParm_moreView.frame = CGRectMake(15, 0, kWidth - 30, 0);
    
    self.qyParm_delButton = [[UIButton alloc] init];
    [self.qyParm_delButton setImage:[UIImage imageNamed:kHMD("icon_shanchu")] forState:(UIControlStateNormal)];

    [self.qyParm_delButton addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [QYCLA_TagViewModel RemoveAllTagSuccessHandler:^{
            [weakSelf.qyParm_historyArr removeAllObjects];
            [weakSelf.qyParm_historyView.subviews enumerateObjectsUsingBlock:^(__kindof UIView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
                [obj removeFromSuperview];
            }];
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf layoutSubviews];
            });
        }];
    }];
    [scrollView addSubview:self.qyParm_delButton];
}

- (void)initData {
    MJWeakSelf;
    [QYCLA_TagViewModel GetTagType:(XZTagTypeRecommend) withKey:nil qySucHandler:^(NSArray * _Nonnull arrData) {
        [weakSelf.qyParm_hotArr addObjectsFromArray:arrData];
        [weakSelf.qyParm_hotView addTags:weakSelf.qyParm_hotArr];
        weakSelf.qyParm_labels[2].hidden = !arrData.count;
                
        [self.selectedView.subviews enumerateObjectsUsingBlock:^(__kindof QYCLA_QQTagItem * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            [self.qyParm_hotView changeTagStatus:(QQTagStyleSlect) string:obj.text];
        }];
        [weakSelf layoutSubviews];
    }];
    
    [QYCLA_TagViewModel GetTagType:(XZTagTypeHistory) withKey:nil qySucHandler:^(NSArray * _Nonnull arrData) {
        [weakSelf.qyParm_historyArr addObjectsFromArray:arrData];
        [weakSelf.qyParm_historyView addTags:weakSelf.qyParm_historyArr];
        weakSelf.qyParm_labels[1].hidden = !arrData.count;
        
        [self.selectedView.subviews enumerateObjectsUsingBlock:^(__kindof QYCLA_QQTagItem * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            [self.qyParm_historyView changeTagStatus:(QQTagStyleSlect) string:obj.text];
        }];
        [weakSelf layoutSubviews];
    }];
    
}

- (void)setSelectedArr:(NSMutableArray *)selectedArr {
    _selectedArr = selectedArr;
    if (selectedArr.count > 0) {
        [self.selectedView addTags:selectedArr];
    }
    self.qyParm_labels.firstObject.hidden = self.selectedArr.count > 0 ? false : true;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self layoutIfNeeded];
    });
}

- (void)QYCLA_QQTagView:(QYCLA_QQTagView *)QYCLA_QQTagView QYCLA_QQTagItem:(QYCLA_QQTagItem *)QYCLA_QQTagItem
{
    if (QYCLA_QQTagView.tag == 3 || QYCLA_QQTagView.tag == 2 || QYCLA_QQTagView.tag == 5) {
        
        if (QYCLA_QQTagItem.qyParm_Style == QQTagStyleNone) {
            if (self.selectedArr.count == 3) {
                [Toast showTipsViewWithString:@"最多选择三个标签"];
                if (QYCLA_QQTagView.tag == 2) {
                    [self.qyParm_historyView changeTagStatus:QQTagStyleNone string:QYCLA_QQTagItem.text];
                } else if (QYCLA_QQTagView.tag == 5) {
                    [self.qyParm_moreView changeTagStatus:(QQTagStyleNone) string:QYCLA_QQTagItem.text];
                } else {
                    [self.qyParm_hotView changeTagStatus:QQTagStyleNone string:QYCLA_QQTagItem.text];
                }
                return;
            }
            self.qyParm_labels.firstObject.hidden = true;
            [self.selectedView addLabel:QYCLA_QQTagItem.text tag:1];
            [self.selectedArr addObject:QYCLA_QQTagItem.text];
            if (QYCLA_QQTagView.tag == 2) {
                [self.qyParm_hotView changeTagStatus:QQTagStyleSlect string:QYCLA_QQTagItem.text];
            }else if (QYCLA_QQTagView.tag == 5) {
                [self.qyParm_moreView changeTagStatus:(QQTagStyleSlect) string:QYCLA_QQTagItem.text];
                self.qyParm_isEdit = false;
                self.searchBar.text = @"";
                [self textFieldDidChangeValue:self.searchBar];
            } else {
                [self.qyParm_historyView changeTagStatus:QQTagStyleSlect string:QYCLA_QQTagItem.text];
            }
        } else {
            [self.selectedView  remove:QYCLA_QQTagItem.text];
            [self.selectedArr removeObject:QYCLA_QQTagItem.text];
            if (QYCLA_QQTagView.tag == 2) {
                [self.qyParm_hotView changeTagStatus:QQTagStyleNone string:QYCLA_QQTagItem.text];
            }else if (QYCLA_QQTagView.tag == 5) {
                [self.qyParm_moreView changeTagStatus:(QQTagStyleNone) string:QYCLA_QQTagItem.text];
            } else {
                [self.qyParm_historyView changeTagStatus:QQTagStyleNone string:QYCLA_QQTagItem.text];
            }
        }
    } else if (QYCLA_QQTagView.tag == 4) {
        
        if (self.selectedArr.count == 3) {
            [Toast showTipsViewWithString:@"最多选择三个标签~"];
            return;
        }
        
        if ([self.qyParm_creatArr containsObject:QYCLA_QQTagItem.text]) {
            if (QYCLA_QQTagItem.qyParm_Style == QQTagStyleNone) {
                [self.selectedView addLabel:QYCLA_QQTagItem.text tag:1];
                [self.selectedArr addObject:QYCLA_QQTagItem.text];
                [self.qyParm_xzNewView changeTagStatus:QQTagStyleSlect string:QYCLA_QQTagItem.text];
            } else {
                [self.selectedView remove:QYCLA_QQTagItem.text];
                [self.selectedArr removeObject:QYCLA_QQTagItem.text];
                [self.qyParm_xzNewView changeTagStatus:QQTagStyleNone string:QYCLA_QQTagItem.text];
            }
            
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{

                [self layoutSubviews];
            });
            return;
        }
        
        [QYCLA_TagViewModel CreatTagWithTitle:QYCLA_QQTagItem.text qySucHandler:^{
            [self.qyParm_creatArr addObject:QYCLA_QQTagItem.text];
            if (self.selectedArr.count < 3) {
                [self.selectedView addLabel:QYCLA_QQTagItem.text tag:1];
                [self.selectedArr addObject:QYCLA_QQTagItem.text];
                [self.qyParm_xzNewView changeTagStatus:QQTagStyleSlect string:QYCLA_QQTagItem.text];
            } else {
                [self.qyParm_xzNewView changeTagStatus:QQTagStyleNone string:QYCLA_QQTagItem.text];
            }
            self.qyParm_isEdit = false;
            self.searchBar.text = @"";

            [self textFieldDidChangeValue:self.searchBar];
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [self layoutSubviews];
            });
        }];
        
    } else if (QYCLA_QQTagView.tag == 1) {
        [self.qyParm_hotView changeTagStatus:QQTagStyleNone string:QYCLA_QQTagItem.text];
        [self.qyParm_historyView changeTagStatus:(QQTagStyleNone) string:QYCLA_QQTagItem.text];
        [self.qyParm_moreView changeTagStatus:(QQTagStyleNone) string:QYCLA_QQTagItem.text];
        [self.qyParm_xzNewView changeTagStatus:(QQTagStyleNone) string:QYCLA_QQTagItem.text];
        
        [self.selectedArr removeObject:QYCLA_QQTagItem.text];
    }
    self.qyParm_labels[0].hidden = !self.selectedArr.count;
    
    [self layoutSubviews];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    [self.qyParm_editView qyFunc_cornerAllCornersWithCornerRadius:12];
    
    self.qyParm_contenScrollView.frame = CGRectMake(0, self.qyParm_editView.bottom, kWidth, kScaleWidth(300) + kSafeAreaBottomHeight);
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        CGFloat oneH = self.selectedArr.count > 0 ? 20 : 0;
        CGFloat twoH = self.qyParm_historyView.subviews.count > 0 ? 20 : 0;
        self.qyParm_labels[0].frame = CGRectMake(15, 5, 100, oneH);
        self.selectedView.top = self.qyParm_labels[0].bottom;
        self.qyParm_labels[1].frame = CGRectMake(15, self.selectedView.bottom + 5, 100, twoH);
        self.qyParm_historyView.top = self.qyParm_labels[1].bottom;
        self.qyParm_labels[2].frame = CGRectMake(15, self.qyParm_historyView.bottom + 5, 100, 20);
        self.qyParm_hotView.top = self.qyParm_labels[2].bottom;
        
        self.qyParm_delButton.frame = CGRectMake(self.width - 28, self.selectedView.bottom + 5, 12, 13);
        self.qyParm_delButton.hidden = self.qyParm_historyArr.count > 0 ? false : true;
        self.qyParm_contenScrollView.contentSize = CGSizeMake(kWidth, self.qyParm_hotView.bottom + 20);
        
        if (!self.qyParm_isEdit) { //false
            return;
        }
        
        self.qyParm_delButton.hidden = true;
        if (self.qyParm_xzNewView.subviews.count > 0) {
            self.qyParm_labels[1].height = 20;
            self.qyParm_xzNewView.top = self.qyParm_labels[1].bottom;
            self.qyParm_moreView.top = self.qyParm_labels[2].bottom;
        } else {
            self.qyParm_labels[1].height = 0;
            self.qyParm_labels[2].top = self.qyParm_labels[1].bottom;
            self.qyParm_moreView.top = self.qyParm_labels[2].bottom;
        }
        self.qyParm_contenScrollView.contentSize = CGSizeMake(kWidth, self.qyParm_moreView.bottom + 20);
    });
    
}





- (NSMutableArray *)qyParm_modelArr {
    if (!_qyParm_modelArr) {
        _qyParm_modelArr = @[].mutableCopy;
        _qyParm_hotArr = @[].mutableCopy;
        _selectedArr = @[].mutableCopy;
        _qyParm_historyArr = @[].mutableCopy;
        _qyParm_creatArr = @[].mutableCopy;
        _qyParm_labels = @[].mutableCopy;
        _qyParm_moreArr = @[].mutableCopy;
    }
    return _qyParm_modelArr;
}

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string{
    kLog(@"textField4 - 正在编辑, 当前输入框内容为: %@",textField.text);
    if ([string isEqualToString:@"\n"]) {
        
        MJWeakSelf;
        [QYCLA_TagViewModel GetTagType:(XZTagTypeAll) withKey:self.searchBar.text qySucHandler:^(NSArray * _Nonnull arrData) {
            
            [weakSelf moreCelar];
            weakSelf.qyParm_xzNewView.hidden = false;
            weakSelf.qyParm_moreView.hidden = false;
            weakSelf.qyParm_historyView.hidden = true;
            weakSelf.qyParm_hotView.hidden = true;
            weakSelf.qyParm_labels[1].hidden = true;
            weakSelf.qyParm_isEdit = true;
            
            if (arrData.count > 0) {
                [weakSelf.qyParm_moreArr addObjectsFromArray:arrData];
            }
            NSString *searText = kstrForMat(@"#", self.searchBar.text);
            if (![arrData containsObject:searText]) {
                weakSelf.qyParm_labels[1].text = @"创建新标签";
                weakSelf.qyParm_labels[1].hidden = false;
                [weakSelf.qyParm_xzNewView addTags:@[searText]];
            }else {
                weakSelf.qyParm_labels[1].hidden = true;
            }

            
            if (weakSelf.qyParm_moreArr.count > 0) {
                weakSelf.qyParm_labels[2].text = @"更多标签";
                weakSelf.qyParm_labels[2].hidden = false;
                [weakSelf.qyParm_moreView addTags:weakSelf.qyParm_moreArr];
            } else {
                weakSelf.qyParm_labels[2].hidden = true;
            }
            [weakSelf.searchBar resignFirstResponder];
            
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf layoutSubviews];
            });
        }];
        return false;
    }
    
    if ([QYCLA_RestrictionInput isInputRuleAndBlank:string] || [string isEqualToString:@""]) {
        return true;
    }
   
    return true;
}

- (void)moreCelar {
    
    [self.qyParm_moreArr removeAllObjects];
    
    [self.qyParm_xzNewView.subviews enumerateObjectsUsingBlock:^(__kindof UIView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [obj removeFromSuperview];
    }];
    
    [self.qyParm_moreView.subviews enumerateObjectsUsingBlock:^(__kindof UIView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [obj removeFromSuperview];
    }];
}
- (void)textFieldDidChangeValue:(UITextField *)textField {
    
    [QYCLA_RestrictionInput qyFunc_restrictionInputTextField:textField maxNumber:kMaxLength showView:self showErrorMessage:@"最多输入15个字符~"];
    
    if (textField.text.length == 0) {
        self.qyParm_xzNewView.hidden = true;
        self.qyParm_moreView.hidden = true;
        self.qyParm_historyView.hidden = false;
        self.qyParm_hotView.hidden = false;
        self.qyParm_labels[0].text = @"选中标签";
        self.qyParm_labels[1].text = @"历史记录";
        self.qyParm_labels[2].text = @"推荐标签";
        self.qyParm_labels[0].hidden = false;
        self.qyParm_labels[2].hidden = false;
        self.qyParm_labels[1].hidden = false;
        [self moreCelar];
    }
}


- (CGFloat)cornerRadius {
    return 10;
}

- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(400) + kSafeAreaBottomHeight);
}

- (PanModalHeight)shortFormHeight {
    return [self longFormHeight];
}

- (BOOL)qyParm_anchorModalToLongForm {
    return NO;
}

- (BOOL)shouldRespondToPanModalGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer {
    CGPoint loc = [panGestureRecognizer locationInView:self];
    return !CGRectContainsPoint(self.frame, loc);
}


@end

