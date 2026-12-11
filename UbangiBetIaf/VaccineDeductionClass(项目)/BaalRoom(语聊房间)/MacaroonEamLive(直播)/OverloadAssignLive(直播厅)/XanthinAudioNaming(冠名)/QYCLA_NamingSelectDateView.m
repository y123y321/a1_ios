
#import "QYCLA_NamingSelectDateView.h"

#import "WHC_AutoLayout.h"
#import "LEEAlert.h"



@interface QYCLA_NamingSelectDateView()<UIPickerViewDataSource,UIPickerViewDelegate>

@property (strong, nonatomic) UILabel *qyParm_rightTitleLabel;

@property (strong, nonatomic) UIButton *qyParm_agreeBtn;


@property (strong, nonatomic) UIPickerView *pickerView;
@property (strong, nonatomic) NSMutableArray *qyParm_timeData;

@property (copy, nonatomic) NSString *one;
@property (assign, nonatomic) NSInteger index;
@property (strong, nonatomic) NSMutableArray *qyParm_toDayTime;
@property (strong, nonatomic) NSMutableArray *qyParm_yesTerDayTime;

@end

@implementation QYCLA_NamingSelectDateView

- (instancetype)init{
    if (self == [super init]) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    
    UIView *titleView = [[UIView alloc] init];
    titleView.backgroundColor = [UIColor whiteColor];
    [self addSubview:titleView];
    titleView.whc_LeftSpace(0).whc_TopSpace(5).whc_RightSpace(0).whc_Height(kScaleWidth(40));
    
    UILabel *qyParm_leftLab = [UILabel new];
    qyParm_leftLab.text = @"冠名结束时间";
    qyParm_leftLab.textColor = kTitleColor222;
    [titleView addSubview:qyParm_leftLab];
    qyParm_leftLab.whc_CenterY(0).whc_CenterX(0);
    
    UILabel *qyParm_rightLab = [UILabel new];
    qyParm_rightLab.text = @"";




    qyParm_rightLab.textColor = kThemeColor;
    qyParm_rightLab.font = kGlobelRegularFont(14);
    [titleView addSubview:qyParm_rightLab];
    qyParm_rightLab.whc_CenterY(0).whc_RightSpace(kMargin16);
    self.qyParm_rightTitleLabel = qyParm_rightLab;

    
    
    
    _pickerView = [[UIPickerView alloc] init];
    _pickerView.backgroundColor = [UIColor whiteColor];
    _pickerView.delegate = self;
    _pickerView.dataSource = self;
    [self addSubview:_pickerView];
    
    
    [_pickerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(titleView.mas_bottom);
        make.left.right.bottom.equalTo(self);
    }];
    _pickerView.whc_TopSpaceToView(0, titleView).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(kIsiPhoneX?25:20);
    
    
    
    UIButton *qdBtn = [[UIButton alloc] init];
    [qdBtn setTitle:@"确认" forState:(UIControlStateNormal)];
    [qdBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    [qdBtn setBackgroundColor:kThemeColor];
    qdBtn.titleLabel.font = kGlobelRegularFont(16);
    [qdBtn addTarget:self action:@selector(selectedAction:) forControlEvents:(UIControlEventTouchUpInside)];
    [self addSubview:qdBtn];
    qdBtn.whc_BottomSpace(5).whc_CenterX(0).whc_Size(kScaleWidth(242), 40);
    kCornerViewBorderRadius(qdBtn, 20, 0, [UIColor clearColor]);
    
    
    [self getTimeDate];
}




- (void)getTimeDate {
    [self qyParm_toDayTime];
    
    
    NSArray *fistArr = @[@"小时",@"天数"];
    [self.qyParm_timeData addObjectsFromArray: @[fistArr,self.qyParm_toDayTime]];
    
    
    [self.pickerView reloadAllComponents];
    [self pickerView:_pickerView didSelectRow:0 inComponent:0];
    [self pickerView:_pickerView didSelectRow:0 inComponent:1];
}

- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView {
    return self.qyParm_timeData.count;
}
- (NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component {
    return [self.qyParm_timeData[component] count];
}
- (NSString *)pickerView:(UIPickerView *)pickerView titleForRow:(NSInteger) row forComponent:(NSInteger)component {
    
    return self.qyParm_timeData[component][row];
}

- (CGFloat)pickerView:(UIPickerView *)pickerView rowHeightForComponent:(NSInteger)component {
    return kScaleWidth(45);
}

- (UIView *)pickerView:(UIPickerView *)pickerView viewForRow:(NSInteger)row forComponent:(NSInteger)component reusingView:(UIView *)view{
    
    UILabel* pickerLabel = (UILabel*)view;
    if (!pickerLabel){
        pickerLabel = [[UILabel alloc] init];
        [pickerLabel setTextAlignment:NSTextAlignmentCenter];
        [pickerLabel setBackgroundColor:[UIColor clearColor]];
        pickerLabel.font = [UIFont systemFontOfSize:16];
    }
    pickerLabel.text = [self pickerView:pickerView titleForRow:row forComponent:component];
    if (component == 0) {

    }
    return pickerLabel;
}

- (UIImage*) imageWithUIView:(UIView*) view{
    UIGraphicsBeginImageContext(view.bounds.size);
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    [view.layer renderInContext:ctx];
    UIImage* tImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return tImage;
}

- (void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component {
    NSString *selFood = self.qyParm_timeData[component][row];
    switch (component) {
        case 0:
            self.one = selFood;
            [self.qyParm_timeData replaceObjectAtIndex:1 withObject:row == 0 ? _qyParm_toDayTime : _qyParm_yesTerDayTime];
            [pickerView reloadComponent:1];
            [self pickerView:pickerView didSelectRow:0 inComponent:1];
            break;
        case 1:{
            if ([selFood isEqualToString:@"永久"]) {
                [self.qyParm_rightTitleLabel setText:@"永久"];
                if (self.qyParm_timeCallBack) {
                self.qyParm_timeCallBack(@"-1");




                }
            }else{
                if ([self.one isEqualToString:@"小时"]) {
                    NSString *time = [NSString qyFunc_returnCurrentDateHHMM];
                    NSArray *timeAr = [time componentsSeparatedByString:@":"];




                    NSInteger selecTime = [timeAr[0] integerValue]+[selFood integerValue];
                    if (selecTime>23) {
                        NSString *timestr = [NSString qyFunc_getCurrentTimeStamp];
                        NSInteger nowTime = [timestr integerValue] + [timeAr[0] integerValue]*3600;
                        [self.qyParm_rightTitleLabel setText:[@(nowTime).stringValue qyFunc_returnDateFromTimeStampByNaming]];
                    }else{
                        [self.qyParm_rightTitleLabel setText:[NSString stringWithFormat:@"%@:%@",@(selecTime).stringValue,timeAr[1]]];
                    }
                    if (self.qyParm_timeCallBack) {
                        self.qyParm_timeCallBack(selFood);
                    }
                }else{
                    NSString *timestr = [NSString qyFunc_getCurrentTimeStamp];
                    NSInteger nowTime = [timestr integerValue] + [selFood integerValue]*24*3600;
                    [self.qyParm_rightTitleLabel setText:[@(nowTime).stringValue qyFunc_returnDateFromTimeStampByNaming]];
                    if (self.qyParm_timeCallBack) {
                    self.qyParm_timeCallBack(@([selFood integerValue]*24).stringValue);
                    }
                }
            }
        }
            break;
        default:
            break;
    }
}

- (void)selectedAction:(UIButton *)sender {
    [LEEAlert closeWithCompletionBlock:nil];

    if (self.qyParm_sureClick) {
        self.qyParm_sureClick();
    }
        
        


}

- (NSMutableArray *)qyParm_toDayTime {
    if (!_qyParm_toDayTime) {
        NSMutableArray *arr = [NSMutableArray array];
        for (NSInteger i = 1; i<25; i++) {
            [arr addObject:[NSString stringWithFormat:@"%@",@(i).stringValue]];
        }
        _qyParm_toDayTime = arr;
        _qyParm_yesTerDayTime = [@[@"1",@"2",@"3",@"60",@"永久"]mutableCopy];
        _qyParm_timeData = [@[] mutableCopy];
    }
    return _qyParm_toDayTime;
}

@end

