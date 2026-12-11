
#import "QYCLA_NewSeletedView.h"
#import "QYCLA_PublicLabel.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_SkillModel.h"

@interface QYCLA_NewSeletedView ()<UIPickerViewDataSource,UIPickerViewDelegate>

@property (strong, nonatomic) UIPickerView *pickerView;

@property (strong, nonatomic) NSMutableArray *titles;

@property (assign, nonatomic) NSInteger index;

@end

@implementation QYCLA_NewSeletedView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.backgroundColor = [UIColor whiteColor];
    
    _pickerView = [[UIPickerView alloc] init];
    _pickerView.backgroundColor = [UIColor whiteColor];
    _pickerView.delegate = self;
    _pickerView.dataSource = self;
    [self addSubview:_pickerView];
    
    
    [_pickerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(35));
        make.left.right.equalTo(self);
        make.height.offset(kScaleWidth(160));
    }];
    
    
    QYCLA_GradientButton *qyParm_exchangeButton = [[QYCLA_GradientButton alloc] init];
    qyParm_exchangeButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_exchangeButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_exchangeButton addTarget:self action:@selector(cilkAction) forControlEvents:UIControlEventTouchUpInside];
    qyParm_exchangeButton.layer.masksToBounds = true;
    qyParm_exchangeButton.layer.cornerRadius = kScaleWidth(20);
    [qyParm_exchangeButton setTitle:@"完成" forState:UIControlStateNormal];
    [qyParm_exchangeButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [self addSubview:qyParm_exchangeButton];
    
    [qyParm_exchangeButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(_pickerView.mas_bottom).offset(kScaleWidth(40));
        make.centerX.equalTo(self);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(240), kScaleWidth(40)));
    }];
    
    
}

- (void)cilkAction {
    
    
    if (_seletedIndex) {
        _seletedIndex(_index);
    }
    
    [self qyFunc_dismissAnimated:true completion:nil];
    
}


- (void)setDatas:(NSArray *)datas {
    _datas = datas;
    
    [datas enumerateObjectsUsingBlock:^(QYCLA_SkillModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [self.titles addObject:obj.skill_name];
    }];
    
    [self.pickerView reloadAllComponents];
}

- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView {
    return 1;
}
- (NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component {
    return self.titles.count;
}
- (NSString *)pickerView:(UIPickerView *)pickerView titleForRow:(NSInteger) row forComponent:(NSInteger)component {
    return self.titles[row];

}

- (CGFloat)pickerView:(UIPickerView *)pickerView rowHeightForComponent:(NSInteger)component {
    return kScaleWidth(54);
}

- (UIView *)pickerView:(UIPickerView *)pickerView viewForRow:(NSInteger)row forComponent:(NSInteger)component reusingView:(UIView *)view{
    
    QYCLA_PublicLabel* pickerLabel = (QYCLA_PublicLabel*)view;
    if (!pickerLabel){
        pickerLabel = [[QYCLA_PublicLabel alloc] init];
        [pickerLabel setTextAlignment:NSTextAlignmentCenter];
        [pickerLabel setBackgroundColor:[UIColor clearColor]];
        pickerLabel.font = kGlobelRegularFont(16);
        pickerLabel.textColor = kTitleColor222;
    }
    pickerLabel.text = self.titles[row];

    return pickerLabel;
}


- (void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component{
    _index = row;
}



- (CGFloat)cornerRadius {
    return kScaleWidth(18);
}

- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(314) + kSafeAreaBottomHeight);
}

- (PanModalHeight)shortFormHeight {
    return [self longFormHeight];
}

- (BOOL)anchorModalToLongForm {
    return NO;
}

- (BOOL)shouldRespondToPanModalGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer {
    CGPoint loc = [panGestureRecognizer locationInView:self];
    return !CGRectContainsPoint(self.frame, loc);
}


- (NSMutableArray *)titles {
    if (!_titles) {
        _titles = @[].mutableCopy;
    }
    return _titles;
}

@end
