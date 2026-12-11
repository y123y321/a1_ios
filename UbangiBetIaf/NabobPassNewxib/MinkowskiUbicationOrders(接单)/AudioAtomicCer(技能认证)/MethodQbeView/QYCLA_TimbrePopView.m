
#import "QYCLA_TimbrePopView.h"
#import "TTTagView.h"
#import "QYCLA_CommonRequestManager.h"

@interface QYCLA_TimbrePopView ()

@property (strong, nonatomic) TTTagView *tagView;
@property(nonatomic, assign) BOOL isSound;
@end

@implementation QYCLA_TimbrePopView

- (instancetype)init:(BOOL)isSound {
    if (self == [super init]) {
        [self initUI:isSound];
    }
    return self;
}





- (void)setSelectData:(NSArray *)selectData{
    
    NSMutableArray *seletedArr = @[].mutableCopy;
    NSString *str = [QYCLA_UserDefaults qyFunc_getUserModel].user_sound_type;
    if (!self.isSound) {
        str = [QYCLA_UserDefaults qyFunc_getUserModel].user_profession;
    }
    if (str == nil) {
        str = @"";

    }
    [[str componentsSeparatedByString:@","] enumerateObjectsUsingBlock:^(NSString * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {


        [seletedArr addObject:[NSString stringWithFormat:@" %@ ",obj]];
    }];
    self.tagView.ffPF_defaultSelectTags = seletedArr;
    
    UIButton *btn = [self viewWithTag:100];
    btn.userInteractionEnabled = seletedArr > 0;

    
    [selectData enumerateObjectsUsingBlock:^(NSString * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [self.tagView FFPf_addTag:[NSString stringWithFormat:@" %@ ",obj]];
    }];
}

- (void)initUI:(BOOL)isSound {
    self.isSound = isSound;
    self.backgroundColor = [UIColor whiteColor];
    
    UILabel *tipLab = [[UILabel alloc] init];
    tipLab.text = isSound?@"音色":@"职业";
    tipLab.textColor = kTitleColor222;
    tipLab.font = kGlobelMediumFont(16);
    [self addSubview:tipLab];
    
    [tipLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kMargin16);
        make.centerX.equalTo(self);
    }];
    
    MJWeakSelf;
    UIButton *canleBtn = [[UIButton alloc] init];
    [canleBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [weakSelf qyFunc_dismissAnimated:true completion:nil];
    }];
    [canleBtn setImage:kIMAGEMake(kHMD("icon_cancel-2")) forState:(UIControlStateNormal)];

    [self addSubview:canleBtn];
    
    [canleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(tipLab);
        make.right.offset(-kMargin20);
    }];
    
    
    UILabel *tipLab2 = [[UILabel alloc] init];
    tipLab2.text = isSound?@"请选择你的音色":@"请选择你的职业";
    tipLab2.textColor = kTitleColor666;
    tipLab2.font = kGlobelRegularFont(14);
    [self addSubview:tipLab2];
    
    [tipLab2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(tipLab.mas_bottom).offset(kMargin16);
        make.left.offset(kMargin16);
    }];
    
    
    self.tagView = [[TTTagView alloc] init];
    self.tagView.ffPF_isCilk = true;
    self.tagView.cornerRadius = kScaleWidth(14);
    self.tagView.ffPF_tagTextColor = kTitleColor999;
    self.tagView.ffPF_tagSelectedTextColor = kWhiteColor;
    self.tagView.ffPF_tagFont = kGlobelRegularFont(11);
    self.tagView.ffPF_tagSelectedFont = kGlobelRegularFont(11);
    self.tagView.ffPF_tagsArray = @[];
    self.tagView.lineSpacing = kScaleWidth(16);
    self.tagView.ffPF_itemSpacing = kScaleWidth(23);
    self.tagView.ffPF_tagBorderColor = kColor(0xCCCBD0);
    self.tagView.ffPF_tagSelectedBorderColor = [UIColor clearColor];
    self.tagView.ffPF_tagBackgroundColor = kWhiteColor;
    self.tagView.ffPF_tagSelectedBackgroundColor = kThemeColor;
    [self addSubview:self.tagView];
    
    
    [self.tagView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(tipLab2.mas_bottom).offset(kMargin16);
        make.left.offset(kScaleWidth(12));
        make.width.offset(kWidth -kScaleWidth(24));
    }];
    
    
    UIButton *saveBtn = [[UIButton alloc] init];
    saveBtn.tag = 100;
    [saveBtn setTitle:@"保存" forState:(UIControlStateNormal)];
    saveBtn.titleLabel.font = kGlobelMediumFont(14);
    saveBtn.backgroundColor = kThemeColor;
    [saveBtn addTarget:self action:@selector(seletdAction) forControlEvents:(UIControlEventTouchUpInside)];
    [saveBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    [self addSubview:saveBtn];
    
    [saveBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.equalTo(self.tagView.mas_bottom).offset(kMargin20);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(223), kScaleWidth(40)));
    }];
    
    kCornerViewBorderRadius(saveBtn, kScaleWidth(20), 0, [UIColor clearColor]);
    
    
    self.tagView.ffPF_cilkAction = ^(NSString * _Nonnull text) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            if (weakSelf.tagView.ffPF_selectTags.count<=0) {
                saveBtn.backgroundColor = kColor(0xACACAC);
                saveBtn.userInteractionEnabled = false;
            } else {
                saveBtn.backgroundColor = kThemeColor;
                saveBtn.userInteractionEnabled = true;
            }
        });
    };
}

- (void)seletdAction {
    
    NSMutableArray *datas = @[].mutableCopy;
    [self.tagView.ffPF_selectTags enumerateObjectsUsingBlock:^(NSString *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [datas addObject:[obj stringByReplacingOccurrencesOfString:@" " withString:@""]];


    }];
    
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:@{self.isSound?kHMD("user_sound_type"):kHMD("user_profession"):[datas componentsJoinedByString:@","]} qySucHandler:^{

        [weakSelf qyFunc_dismissAnimated:true completion:nil];
        if (weakSelf.cilkAction) {
            weakSelf.cilkAction();
        }
        [Toast showTipsViewWithString:@"已保存"];
    }otherHandler:^{
        [weakSelf qyFunc_dismissAnimated:true completion:nil];
    }];
    
}


- (CGFloat)cornerRadius {
    return 10;
}

- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, [self viewWithTag:100].bottom + kSafeAreaBottomHeight+10);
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

- (BOOL)showDragIndicator{
    return NO;
}

@end
