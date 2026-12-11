
#import "QYCLA_CZHDatePickerView.h"



#define TOOLBAR_BUTTON_WIDTH kScaleWidth(65)
#define FORMAT @"yyyy-MM-dd"
typedef NS_ENUM(NSInteger, CZHDatePickerViewButtonType) {
    CZHDatePickerViewButtonTypeCancle,
    CZHDatePickerViewButtonTypeSure
};

#import "QYCLA_CZHDatePickerView.h"

@interface QYCLA_CZHDatePickerView ()
@property (nonatomic, weak) UIView *qyParm_containView;
@property (nonatomic, weak) UIDatePicker *qyParm_datePickerView;
@property (nonatomic, copy) void (^qyParm_dateBlock)(NSString *dateString, NSString *zodiac);
@property (nonatomic, strong) NSString *qyParm_currentDate;
@end

static QYCLA_CZHDatePickerView *_view = nil;
@implementation QYCLA_CZHDatePickerView



+ (instancetype)sharePickerViewWithCurrentDate:(NSString *)qyParm_currentDate DateBlock:(void (^)(NSString *dateString, NSString *zodiac))qyParm_dateBlock {
    
    _view = [[QYCLA_CZHDatePickerView alloc] init];
    _view.qyParm_dateBlock = qyParm_dateBlock;
    _view.qyParm_currentDate = qyParm_currentDate;
    [_view czh_setDate];
    [_view ttz_showView];
    return _view;
}


- (instancetype)init {
    if (self = [super init]) {
        
        [self czh_setUpView];
        
    }
    return self;
}


- (void)czh_setUpView {
    
    self.frame = CGRectMake(0, 0, kWidth, kHeight);
    
    UIView *qyParm_containView = [[UIView alloc] init];
    qyParm_containView.backgroundColor = [UIColor whiteColor];
    qyParm_containView.frame = CGRectMake(0, kHeight, kWidth, kScaleWidth(270));
    [self addSubview:qyParm_containView];
    self.qyParm_containView = qyParm_containView;
    
    
    UIView *toolBar = [[UIView alloc] init];
    toolBar.frame = CGRectMake(0, 0, kWidth, kScaleWidth(50));
    toolBar.backgroundColor = kColor(0xffffff);
    [qyParm_containView addSubview:toolBar];
    
    CALayer *line = [[CALayer alloc] init];
    line.frame = CGRectMake(0, toolBar.bottom - 0.5, kWidth, 0.5);
    line.backgroundColor = kColor(0xdfdfdf).CGColor;
    [qyParm_containView.layer addSublayer:line];
    
    
    CGFloat cancleButtonX = 0;
    CGFloat cancleButtonY = 0;
    CGFloat cancleButtonW = [@"取消" qyFunc_sizeWithFont:kGlobelRegularFont(14)].width + kScaleWidth(20);
    CGFloat cancleButtonH = toolBar.height;
    CGRect cancleButtonF = CGRectMake(cancleButtonX, cancleButtonY, cancleButtonW, cancleButtonH);
    
    UIButton *qyParm_cancleButton = [UIButton qyFunc_navigationbarButtonWithTarget:self action:@selector(buttonClick:) titleColor:kTitleColor999 titleFont:kGlobelMediumFont(14) title:@"取消"];
    qyParm_cancleButton.frame = cancleButtonF;
    qyParm_cancleButton.tag = CZHDatePickerViewButtonTypeCancle;
    [toolBar addSubview:qyParm_cancleButton];
    
    
    CGFloat sureButtonY = 0;
    CGFloat sureButtonW = [@"确定" qyFunc_sizeWithFont:kGlobelMediumFont(14)].width + kScaleWidth(20);
    CGFloat sureButtonX = toolBar.width - sureButtonW;
    CGFloat sureButtonH = toolBar.height;
    CGRect sureButtonF = CGRectMake(sureButtonX, sureButtonY, sureButtonW, sureButtonH);
    UIButton *qyParm_sureButton = [UIButton qyFunc_navigationbarButtonWithTarget:self action:@selector(buttonClick:) titleColor:kThemeColor titleFont:kGlobelRegularFont(14) title:@"确定"];
    qyParm_sureButton.frame = sureButtonF;
    qyParm_sureButton.tag = CZHDatePickerViewButtonTypeSure;
    [toolBar addSubview:qyParm_sureButton];
    
    
    UIDatePicker *qyParm_datePickerView = [[UIDatePicker alloc] init];
    qyParm_datePickerView.backgroundColor = kColor(0xffffff);
    qyParm_datePickerView.datePickerMode=UIDatePickerModeDate;
    
    if (@available(iOS 13.4, *)) {
        qyParm_datePickerView.locale = [[NSLocale alloc] initWithLocaleIdentifier:kHMD("zh_CN")];

        qyParm_datePickerView.preferredDatePickerStyle = UIDatePickerStyleWheels;
    }
    
    
    qyParm_datePickerView.frame = CGRectMake(0, toolBar.bottom, kWidth, qyParm_containView.height - toolBar.height);
    [qyParm_datePickerView addTarget:self action:@selector(dateChanged:) forControlEvents:UIControlEventValueChanged];
    [qyParm_containView addSubview:qyParm_datePickerView];
    self.qyParm_datePickerView = qyParm_datePickerView;
    
    
    
    
    
}

- (void)czh_setDate {
    
    
    
    NSCalendar *calendar = [[NSCalendar alloc] initWithCalendarIdentifier:NSCalendarIdentifierGregorian];
    
    NSDate *qyParm_currentDate = [NSDate date];
    
    NSDateComponents *comps = [[NSDateComponents alloc] init];
    
    [comps setYear:-5];
    
    NSDate *maxDate = [calendar dateByAddingComponents:comps toDate:qyParm_currentDate options:0];
    self.qyParm_datePickerView.maximumDate = maxDate;
    
    [comps setYear:-99];
    
    NSDate *minDate = [calendar dateByAddingComponents:comps toDate:qyParm_currentDate options:0];
    self.qyParm_datePickerView.minimumDate = minDate;
    
    if (self.qyParm_currentDate.length <=0 || [self.qyParm_currentDate containsString:@"00"]) {

        self.qyParm_datePickerView.date = maxDate;
    } else {
        NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
        [dateFormatter setDateFormat:FORMAT];
        NSDate *date = [dateFormatter dateFromString:self.qyParm_currentDate];
        self.qyParm_datePickerView.date = date;
    }
}

- (void)dateChanged:(UIDatePicker *)pickerView {
    kLog(@"===%@", pickerView.date);
}

- (void)buttonClick:(UIButton *)sender {
    
    [self ttz_hideView];
    
    if (sender.tag == CZHDatePickerViewButtonTypeSure) {
        
        NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
        [dateFormatter setDateFormat:FORMAT];
        NSString *strDate = [dateFormatter stringFromDate:self.qyParm_datePickerView.date];
        
        
        [dateFormatter setDateFormat:@"MM"];

        NSString *month = [dateFormatter stringFromDate:self.qyParm_datePickerView.date];
        
        [dateFormatter setDateFormat:@"dd"];

        NSString *day = [dateFormatter stringFromDate:self.qyParm_datePickerView.date];
        
        NSString *zodic = [self czh_getZodicWithMonth:[month integerValue] day:[day integerValue]];
        
        if (_qyParm_dateBlock) {
            _qyParm_dateBlock(strDate, zodic);
        }
    }
}




- (NSString *)czh_getZodicWithMonth:(NSInteger)month day:(NSInteger)day{
    
    NSString *astroString = @"魔羯水瓶双鱼白羊金牛双子巨蟹狮子处女天秤天蝎射手魔羯";
    NSString *astroFormat = kHMD("102123444543");

    NSString *result;
    if (month<1||month>12||day<1||day>31){
        
        return @"日期格式有误";
    }
    if(month==2 && day>29){
        return @"错误日期格式!!";
    }
    else if(month==4 || month==6 || month==9 || month==11) {
        
        if (day>30) {
            return @"错误日期格式!!!";
            
        }
        
    }
    
    result=[NSString stringWithFormat:@"%@",[astroString substringWithRange:NSMakeRange(month*2-(day < [[astroFormat substringWithRange:NSMakeRange((month-1), 1)] intValue] - (-19))*2,2)]];
    return [NSString stringWithFormat:@"%@座",result];
    
    
}


- (void)ttz_showView {
    [[UIApplication sharedApplication].keyWindow addSubview:self];
    
    self.backgroundColor = [UIColor clearColor];
    
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = kRGBColor(0x000000, 0.3);
        self.qyParm_containView.bottom = kHeight;
    }];
}

- (void)ttz_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = [UIColor clearColor];
        self.qyParm_containView.top = kHeight;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}




- (BOOL)willDealloc {
    return NO;
}

@end
