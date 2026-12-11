
#import "QYCLA_XZSkillSegmentView.h"
#import "QYCLA_PublicLabel.h"
#import "LEEAlert.h"

@interface QYCLA_XZSkillSegmentView ()<UIPickerViewDelegate, UIPickerViewDataSource>

@property (strong, nonatomic) UIPickerView *pickerView;

@property (copy, nonatomic) NSString *title;

@end

@implementation QYCLA_XZSkillSegmentView

- (instancetype)init {
    if (self == [super init]) {
        self.frame = CGRectMake(0, 0, kWidth, kScaleWidth(220));
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    
    UIView *titleView = [[UIView alloc] init];
    titleView.backgroundColor = [UIColor whiteColor];
    [self addSubview:titleView];
    
    UIButton *canleBtn = [[UIButton alloc] init];
    [canleBtn setTitle:@"取消" forState:(UIControlStateNormal)];
    [canleBtn setTitleColor:kTitleColor999 forState:(UIControlStateNormal)];
    canleBtn.titleLabel.font = kGlobelRegularFont(16);
    [canleBtn addTarget:self action:@selector(selectedAction:) forControlEvents:(UIControlEventTouchUpInside)];
    [titleView addSubview:canleBtn];
    
    UIButton *qdBtn = [[UIButton alloc] init];
    [qdBtn setTitle:@"确定" forState:(UIControlStateNormal)];
    [qdBtn setTitleColor:kThemeColor2 forState:(UIControlStateNormal)];
    qdBtn.titleLabel.font = kGlobelRegularFont(16);
    [qdBtn addTarget:self action:@selector(selectedAction:) forControlEvents:(UIControlEventTouchUpInside)];
    [titleView addSubview:qdBtn];
    
    QYCLA_PublicLabel *titleLabel = [[QYCLA_PublicLabel alloc] init];
    titleLabel.text = @"选择段位";
    titleLabel.font = [UIFont systemFontOfSize:17];
    [titleView addSubview:titleLabel];
    
    
    
    [titleView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self);
        make.height.offset(kScaleWidth(65));
    }];
    
    [canleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(24));
        make.top.offset(kScaleWidth(20));
    }];
    
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(canleBtn).multipliedBy(0.9);
        make.centerX.equalTo(titleView);
    }];
    
    [qdBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(kScaleWidth(-24));
        make.top.equalTo(canleBtn);
    }];
    
    
    _pickerView = [[UIPickerView alloc] init];
    _pickerView.backgroundColor = [UIColor whiteColor];
    _pickerView.delegate = self;
    _pickerView.dataSource = self;
    [self addSubview:_pickerView];
    
    
    [_pickerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(titleView.mas_bottom).offset(-kScaleWidth(20));
        make.left.right.bottom.equalTo(self);
    }];
    
}

- (void)setDataArr:(NSArray *)dataArr {
    _dataArr = dataArr;
    [self.pickerView reloadAllComponents];
}

- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView {
    return 1;
}
- (NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component {
    return self.dataArr.count;
}
- (NSString *)pickerView:(UIPickerView *)pickerView titleForRow:(NSInteger) row forComponent:(NSInteger)component {
    
    return self.dataArr[row];
}

- (CGFloat)pickerView:(UIPickerView *)pickerView rowHeightForComponent:(NSInteger)component {
    return kScaleWidth(45);
}

- (UIView *)pickerView:(UIPickerView *)pickerView viewForRow:(NSInteger)row forComponent:(NSInteger)component reusingView:(UIView *)view{
    
    QYCLA_PublicLabel* pickerLabel = (QYCLA_PublicLabel*)view;
    if (!pickerLabel){
        pickerLabel = [[QYCLA_PublicLabel alloc] init];
        [pickerLabel setTextAlignment:NSTextAlignmentCenter];
        [pickerLabel setBackgroundColor:[UIColor clearColor]];
        pickerLabel.font = [UIFont systemFontOfSize:16];
    }
    pickerLabel.text = [self pickerView:pickerView titleForRow:row forComponent:component];
    
    ((UIView *)[self.pickerView.subviews objectAtIndex:1]).hidden = YES;
    ((UIView *)[self.pickerView.subviews objectAtIndex:2]).hidden = YES;
    
    return pickerLabel;
}


- (void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component {
    self.title = self.dataArr[row];
}



- (void)selectedAction:(UIButton *)sender {
    
    if ([sender.currentTitle isEqualToString:@"取消"]) {
        [LEEAlert closeWithCompletionBlock:nil];
    } else {
      if (_qyParm_cilkAction) {
          
          _qyParm_cilkAction(self.title);
          
          [LEEAlert closeWithCompletionBlock:nil];
      }
    }
}



@end
