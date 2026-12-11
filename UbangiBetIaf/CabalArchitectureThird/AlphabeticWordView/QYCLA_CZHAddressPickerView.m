
#import "QYCLA_CZHAddressPickerView.h"


#define TOOLBAR_BUTTON_WIDTH kScaleWidth(65)

typedef NS_ENUM(NSInteger, CZHAddressPickerViewButtonType) {
    CZHAddressPickerViewButtonTypeCancle,
    CZHAddressPickerViewButtonTypeSure
};

typedef NS_ENUM(NSInteger, CZHAddressPickerViewType) {
    CZHAddressPickerViewTypeProvince = 1,
    CZHAddressPickerViewTypeCity,
    CZHAddressPickerViewTypeArea
};

@interface QYCLA_CZHAddressPickerView ()<UIPickerViewDelegate, UIPickerViewDataSource>
@property (nonatomic, assign) NSInteger qyParm_columnCount;
@property (nonatomic, weak) UIView *qyParm_containView;
@property(nonatomic, strong) UIPickerView * pickerView;
@property(nonatomic, strong) NSArray * qyParm_provinceArray;
@property(nonatomic, strong) NSArray * qyParm_cityArray;
@property(nonatomic, strong) NSArray * qyParm_areaArray;
@property(nonatomic, strong) NSArray * dataSource;
@property(nonatomic, assign) NSInteger qyParm_selectProvinceIndex;
@property (nonatomic, assign) CZHAddressPickerViewType showType;
@property(nonatomic, copy) NSString * qyParm_selectProvince;
@property(nonatomic, copy) NSString * qyParm_selectCity;
@property(nonatomic, copy) NSString * qyParm_selectArea;
@property (nonatomic, copy) void (^qyParm_provinceBlock)(NSString *province);
@property (nonatomic, copy) void (^qyParm_cityBlock)(NSString *province, NSString *city);
@property (nonatomic, copy) void (^qyParm_areaBlock)(NSString *province, NSString *city, NSString *qyParm_area);
@end


@implementation QYCLA_CZHAddressPickerView




+ (instancetype)provincePickerViewWithProvinceBlock:(void(^)(NSString *province))qyParm_provinceBlock {
    return [QYCLA_CZHAddressPickerView addressPickerViewWithProvince:nil city:nil qyParm_area:nil qyParm_provinceBlock:qyParm_provinceBlock qyParm_cityBlock:nil qyParm_areaBlock:nil showType:CZHAddressPickerViewTypeProvince];
}




+ (instancetype)cityPickerViewWithCityBlock:(void(^)(NSString *province, NSString *city))qyParm_cityBlock {
    return [QYCLA_CZHAddressPickerView addressPickerViewWithProvince:nil city:nil qyParm_area:nil qyParm_provinceBlock:nil qyParm_cityBlock:qyParm_cityBlock qyParm_areaBlock:nil showType:CZHAddressPickerViewTypeCity];
}




+ (instancetype)areaPickerViewWithAreaBlock:(void(^)(NSString *province, NSString *city, NSString *qyParm_area))qyParm_areaBlock {
    return [QYCLA_CZHAddressPickerView addressPickerViewWithProvince:nil city:nil qyParm_area:nil qyParm_provinceBlock:nil qyParm_cityBlock:nil qyParm_areaBlock:qyParm_areaBlock showType:CZHAddressPickerViewTypeArea];
}




+ (instancetype)provincePickerViewWithProvince:(NSString *)province qyParm_provinceBlock:(void(^)(NSString *province))qyParm_provinceBlock {
    return [QYCLA_CZHAddressPickerView addressPickerViewWithProvince:province city:nil qyParm_area:nil qyParm_provinceBlock:qyParm_provinceBlock qyParm_cityBlock:nil qyParm_areaBlock:nil showType:CZHAddressPickerViewTypeProvince];
}




+ (instancetype)cityPickerViewWithProvince:(NSString *)province city:(NSString *)city qyParm_cityBlock:(void(^)(NSString *province, NSString *city))qyParm_cityBlock {
    return [QYCLA_CZHAddressPickerView addressPickerViewWithProvince:province city:city qyParm_area:nil qyParm_provinceBlock:nil qyParm_cityBlock:qyParm_cityBlock qyParm_areaBlock:nil showType:CZHAddressPickerViewTypeCity];
}




+ (instancetype)areaPickerViewWithProvince:(NSString *)province city:(NSString *)city qyParm_area:(NSString *)qyParm_area qyParm_areaBlock:(void(^)(NSString *province, NSString *city, NSString *qyParm_area))qyParm_areaBlock {
    return [QYCLA_CZHAddressPickerView addressPickerViewWithProvince:province city:city qyParm_area:qyParm_area qyParm_provinceBlock:nil qyParm_cityBlock:nil qyParm_areaBlock:qyParm_areaBlock showType:CZHAddressPickerViewTypeArea];
}




+ (instancetype)addressPickerViewWithProvince:(NSString *)province city:(NSString *)city qyParm_area:(NSString *)qyParm_area qyParm_provinceBlock:(void(^)(NSString *province))qyParm_provinceBlock qyParm_cityBlock:(void(^)(NSString *province, NSString *city))qyParm_cityBlock qyParm_areaBlock:(void(^)(NSString *province, NSString *city, NSString *qyParm_area))qyParm_areaBlock  showType:(CZHAddressPickerViewType)showType{
    
    QYCLA_CZHAddressPickerView *_view = [[QYCLA_CZHAddressPickerView alloc] init];
    
    _view.showType = showType;
    
    _view.qyParm_selectProvince = province;
    
    _view.qyParm_selectCity = city;
    
    _view.qyParm_selectArea = qyParm_area;
    
    _view.qyParm_provinceBlock = qyParm_provinceBlock;
    
    _view.qyParm_cityBlock = qyParm_cityBlock;
    
    _view.qyParm_areaBlock = qyParm_areaBlock;
    
    [_view ml_getData];
    
    [_view showView];
    
    return _view;
    
}



- (instancetype)init {
    if (self = [super init]) {
        
        [self ml_setView];

    }
    return self;
}



- (void)ml_setView {
    
    self.frame = CGRectMake(0, 0, kWidth, kHeight);
    
    UIView *qyParm_containView = [[UIView alloc] init];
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
    CGFloat cancleButtonW = [@"取消" qyFunc_sizeWithFont:kGlobelMediumFont(14)].width + kScaleWidth(20);
    CGFloat cancleButtonH = toolBar.height;
    CGRect cancleButtonF = CGRectMake(cancleButtonX, cancleButtonY, cancleButtonW, cancleButtonH);
    
    UIButton *qyParm_cancleButton = [UIButton qyFunc_navigationbarButtonWithTarget:self action:@selector(buttonClick:) titleColor:kTitleColor999 titleFont:kGlobelMediumFont(14) title:@"取消"];
    qyParm_cancleButton.frame = cancleButtonF;
    qyParm_cancleButton.tag = CZHAddressPickerViewButtonTypeCancle;
    [toolBar addSubview:qyParm_cancleButton];
    
    
    CGFloat sureButtonY = 0;
    CGFloat sureButtonW = [@"确定" qyFunc_sizeWithFont:kGlobelMediumFont(14)].width + kScaleWidth(20);
    CGFloat sureButtonX = toolBar.width - sureButtonW;
    CGFloat sureButtonH = toolBar.height;
    CGRect sureButtonF = CGRectMake(sureButtonX, sureButtonY, sureButtonW, sureButtonH);
    UIButton *qyParm_sureButton = [UIButton qyFunc_navigationbarButtonWithTarget:self action:@selector(buttonClick:) titleColor:kThemeColor titleFont:kGlobelMediumFont(14) title:@"确定"];
    qyParm_sureButton.frame = sureButtonF;
    qyParm_sureButton.tag = CZHAddressPickerViewButtonTypeSure;
    [toolBar addSubview:qyParm_sureButton];
    
    
    UIPickerView *pickerView = [[UIPickerView alloc] init];
    pickerView.backgroundColor = kColor(0xffffff);
    pickerView.frame = CGRectMake(0, toolBar.bottom, kWidth, qyParm_containView.height - toolBar.height);
    pickerView.delegate = self;
    pickerView.dataSource = self;
    [qyParm_containView addSubview:pickerView];
    self.pickerView = pickerView;
    
}

- (void)ml_getData {
    NSString * path = [[NSBundle mainBundle] pathForResource:kHMD("city") ofType:kHMD("plist")];

    self.dataSource = [NSArray arrayWithContentsOfFile:path];
    
    NSMutableArray * tempArray = [NSMutableArray array];
    
    for (NSDictionary * tempDic in self.dataSource) {
        
        for (int i = 0; i < tempDic.allKeys.count; i ++) {
            [tempArray addObject:tempDic.allKeys[i]];
        }
        
    }
    self.qyParm_provinceArray = [tempArray copy];
    self.qyParm_cityArray = [self getCityNamesFromProvinceIndex:0];
    self.qyParm_areaArray = [self getAreaNamesFromProvinceIndex:0 cityIndex:0];

    if (self.showType == CZHAddressPickerViewTypeCity && !self.qyParm_selectProvince.isNotBlank && self.qyParm_selectCity.isNotBlank) {
        
        
    } else {
        if (!self.qyParm_selectProvince.length) {
            self.qyParm_selectProvince = [self.qyParm_provinceArray firstObject];
        }
        if (!self.qyParm_selectCity.length) {
            self.qyParm_selectCity = [self.qyParm_cityArray firstObject];
        }
        if (!self.qyParm_selectArea.length) {
            self.qyParm_selectArea = [self.qyParm_areaArray firstObject];
        }
    }
    
    
    

    NSInteger provinceIndex = 0;
    NSInteger cityIndex = 0;
    NSInteger areaIndex = 0;

    if (self.showType == CZHAddressPickerViewTypeCity && !self.qyParm_selectProvince.isNotBlank) {
        
        for (NSInteger p = 0; p < self.qyParm_provinceArray.count; p++) {
            
            self.qyParm_cityArray = [self getCityNamesFromProvinceIndex:p];
            
            for (NSInteger c = 0; c < self.qyParm_cityArray.count; c++) {
                if ([self.qyParm_cityArray[c] isEqualToString:self.qyParm_selectCity]) {
                    self.qyParm_selectProvinceIndex = p;
                    provinceIndex = p;
                    cityIndex = c;
                }
            }
        }
        
        
    } else {
        for (NSInteger p = 0; p < self.qyParm_provinceArray.count; p++) {
            if ([self.qyParm_provinceArray[p] isEqualToString:self.qyParm_selectProvince]) {
                self.qyParm_selectProvinceIndex = p;
                provinceIndex = p;
                self.qyParm_cityArray = [self getCityNamesFromProvinceIndex:p];
                
                for (NSInteger c = 0; c < self.qyParm_cityArray.count; c++) {
                    if ([self.qyParm_cityArray[c] isEqualToString:self.qyParm_selectCity]) {
                        cityIndex = c;
                        self.qyParm_areaArray = [self getAreaNamesFromProvinceIndex:p cityIndex:c];
                        
                        for (NSInteger a = 0; a < self.qyParm_areaArray.count; a++) {
                            if ([self.qyParm_areaArray[a] isEqualToString:self.qyParm_selectArea]) {
                                areaIndex = a;
                            }
                        }
                    }
                }
            }
        }
    }

    if (self.showType == CZHAddressPickerViewTypeProvince) {
        
        [self.pickerView selectRow:provinceIndex inComponent:0 animated:YES];
    } else if (self.showType == CZHAddressPickerViewTypeCity) {
        self.qyParm_cityArray = [self getCityNamesFromProvinceIndex:provinceIndex];
        [self.pickerView selectRow:provinceIndex inComponent:0 animated:YES];
        [self.pickerView selectRow:cityIndex inComponent:1 animated:YES];
    } else if (self.showType == CZHAddressPickerViewTypeArea) {
        self.qyParm_cityArray = [self getCityNamesFromProvinceIndex:provinceIndex];
        self.qyParm_areaArray = [self getAreaNamesFromProvinceIndex:provinceIndex cityIndex:cityIndex];
        [self.pickerView selectRow:provinceIndex inComponent:0 animated:YES];
        [self.pickerView selectRow:cityIndex inComponent:1 animated:YES];
        [self.pickerView selectRow:areaIndex inComponent:2 animated:YES];
    }

}

- (NSArray *)getAreaNamesFromProvinceIndex:(NSInteger)provinceIndex cityIndex:(NSInteger)cityIndex
{

    NSDictionary * tempDic = [self.dataSource[provinceIndex] objectForKey:self.qyParm_provinceArray[provinceIndex]];
    NSArray * array = [NSArray array];
    
    NSDictionary * dic = tempDic.allValues[cityIndex];
    array = [dic objectForKey:self.qyParm_cityArray[cityIndex]];
    
    return array;
}
- (NSArray *)getCityNamesFromProvinceIndex:(NSInteger)provinceIndex
{
    NSDictionary * tempDic = [self.dataSource[provinceIndex] objectForKey:self.qyParm_provinceArray[provinceIndex]];
    NSMutableArray * qyParm_cityArray = [NSMutableArray array];
    for (NSDictionary * valueDic in tempDic.allValues) {
        
        for (int i = 0; i < valueDic.allKeys.count; i ++) {
            [qyParm_cityArray addObject:valueDic.allKeys[i]];
        }
    }
    return [qyParm_cityArray copy];
}

- (void)buttonClick:(UIButton *)sender {
    
    [self hideView];
    
    if (sender.tag == CZHAddressPickerViewButtonTypeSure) {
        
        if (_qyParm_provinceBlock) {
            _qyParm_provinceBlock(self.qyParm_selectProvince);
        }
        if (_qyParm_cityBlock) {
            _qyParm_cityBlock(self.qyParm_selectProvince, self.qyParm_selectCity);
        }
        if (_qyParm_areaBlock) {
            _qyParm_areaBlock(self.qyParm_selectProvince, self.qyParm_selectCity, self.qyParm_selectArea);
        }
    }
}


- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView
{
    return self.qyParm_columnCount;
}

- (NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component
{
    if (component == 0) {
        return self.qyParm_provinceArray.count;
    }else if (component == 1){
        return self.qyParm_cityArray.count;
    }else if (component == 2){
        return self.qyParm_areaArray.count;
    }
    return 0;
}

- (UIView *)pickerView:(UIPickerView *)pickerView viewForRow:(NSInteger)row forComponent:(NSInteger)component reusingView:(UIView *)view
{
    UILabel * label = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, self.frame.size.width / 3, 30)];
    label.adjustsFontSizeToFitWidth = YES;
    label.textAlignment = NSTextAlignmentCenter;
    if (component == 0) {
        label.text = self.qyParm_provinceArray[row];
    }else if (component == 1){
        label.text = self.qyParm_cityArray[row];
    }else if (component == 2){
        label.text = self.qyParm_areaArray[row];
    }
    return label;
}

- (void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component
{
    if (component == 0) {
        self.qyParm_selectProvinceIndex = row;
        
        if (self.showType == CZHAddressPickerViewTypeProvince) {
            self.qyParm_selectProvince = self.qyParm_provinceArray[row];
            self.qyParm_selectCity = @"";

            self.qyParm_selectArea = @"";

        } else if (self.showType == CZHAddressPickerViewTypeCity) {
            self.qyParm_cityArray = [self getCityNamesFromProvinceIndex:row];
            [self.pickerView reloadComponent:1];
            [self.pickerView selectRow:0 inComponent:1 animated:YES];
            
            self.qyParm_selectProvince = self.qyParm_provinceArray[row];
            self.qyParm_selectCity = self.qyParm_cityArray[0];
            self.qyParm_selectArea = @"";

        } else if (self.showType == CZHAddressPickerViewTypeArea) {
            
            self.qyParm_cityArray = [self getCityNamesFromProvinceIndex:row];
            self.qyParm_areaArray = [self getAreaNamesFromProvinceIndex:row cityIndex:0];
            
            [self.pickerView reloadComponent:1];
            [self.pickerView selectRow:0 inComponent:1 animated:YES];
            [self.pickerView reloadComponent:2];
            [self.pickerView selectRow:0 inComponent:2 animated:YES];
            
            self.qyParm_selectProvince = self.qyParm_provinceArray[row];
            self.qyParm_selectCity = self.qyParm_cityArray[0];
            self.qyParm_selectArea = self.qyParm_areaArray[0];
        }
    }else if (component == 1){
        
        if (self.showType == CZHAddressPickerViewTypeCity) {
            
            self.qyParm_selectCity = self.qyParm_cityArray[row];
            self.qyParm_selectArea = @"";

        } else if (self.showType == CZHAddressPickerViewTypeArea) {
            
            self.qyParm_areaArray = [self getAreaNamesFromProvinceIndex:self.qyParm_selectProvinceIndex cityIndex:row];
            [self.pickerView reloadComponent:2];
            [self.pickerView selectRow:0 inComponent:2 animated:YES];
            self.qyParm_selectCity = self.qyParm_cityArray[row];
            self.qyParm_selectArea = self.qyParm_areaArray[0];
        }
    }else if (component == 2){
        
        if (self.showType == CZHAddressPickerViewTypeArea) {
            self.qyParm_selectArea = self.qyParm_areaArray[row];
        }
    }
}


- (CGFloat)pickerView:(UIPickerView *)pickerView rowHeightForComponent:(NSInteger)component
{
    return 40.0;
}




- (void)showView {
    [[UIApplication sharedApplication].keyWindow addSubview:self];
    
    self.backgroundColor = [UIColor clearColor];
    
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = kRGBColor(0x000000, 0.3);
        self.qyParm_containView.bottom = kHeight;
    }];
}

- (void)hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = [UIColor clearColor];
        self.qyParm_containView.top = kHeight;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)setShowType:(CZHAddressPickerViewType)showType {
    _showType = showType;
    self.qyParm_columnCount = showType;
    
    [self.pickerView reloadAllComponents];
}



- (NSArray *)dataSource
{
    if (!_dataSource) {
        _dataSource = [NSArray array];
    }
    return _dataSource;
}


- (NSArray *)qyParm_provinceArray
{
    if (!_qyParm_provinceArray) {
        _qyParm_provinceArray = [NSArray array];
    }
    return _qyParm_provinceArray;
}

- (NSArray *)qyParm_cityArray
{
    if (!_qyParm_cityArray) {
        _qyParm_cityArray = [NSArray array];
    }
    return _qyParm_cityArray;
}

- (NSArray *)qyParm_areaArray
{
    if (!_qyParm_areaArray) {
        _qyParm_areaArray = [NSArray array];
    }
    return _qyParm_areaArray;
}

@end
