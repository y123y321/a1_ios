
#import "QYCLA_XZListSeletedView.h"
#import "QYCLA_PublicLabel.h"
#import "QYCLA_SkillModel.h"
#import "LEEAlert.h"

@interface XZListSeletedBaseCell : UITableViewCell

@property (nonatomic, strong) QYCLA_PublicLabel *qyParm_leftLabel;

@property (nonatomic, strong) UIImageView *qyParm_rigthImgView;

@property (nonatomic, strong) QYCLA_SkillModel *model;

@end

@implementation XZListSeletedBaseCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    _qyParm_leftLabel = [[QYCLA_PublicLabel alloc] init];
    _qyParm_leftLabel.font = [UIFont systemFontOfSize:14];
    [self.contentView addSubview:_qyParm_leftLabel];
    
    
    _qyParm_rigthImgView = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("tkSeleted")]];

    [self.contentView addSubview:_qyParm_rigthImgView];
    
    
    [_qyParm_leftLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.left.offset(25);
    }];
    
    [_qyParm_rigthImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(_qyParm_leftLabel);
        make.right.offset(-25);
    }];
    
    UIView *qyParm_lineView = [[UIView alloc] init];
    qyParm_lineView.backgroundColor = kLineAlphaColor(1);
    [self.contentView addSubview:qyParm_lineView];
    
    [qyParm_lineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.contentView);
        make.height.offset(1);
    }];
}

- (void)setModel:(QYCLA_SkillModel *)model {
    _model = model;
    _qyParm_leftLabel.text = !model.title.isNotBlank ? model.skill_name : model.title;
    _qyParm_rigthImgView.hidden = !model.isSeleted;
}

@end


@interface QYCLA_XZListSeletedView()<UITableViewDelegate, UITableViewDataSource,UIPickerViewDataSource,UIPickerViewDelegate>

@property (strong, nonatomic) QYCLA_PublicLabel *titleLabel;
@property (strong, nonatomic) QYCLA_PublicLabel *qyParm_voiceLabel;

@property (strong, nonatomic) UIButton *qyParm_leftBtn;
@property (strong, nonatomic) UIButton *qyParm_rigthBtn;

@property (strong, nonatomic) UIView *titleView;

@property (strong, nonatomic) UITableView *tableView;

@property (strong, nonatomic) UIPickerView *pickerView;

@property (strong, nonatomic) NSMutableArray *qyParm_timeData;

@property (copy, nonatomic) NSString *one;

@property (copy, nonatomic) NSString *qyParm_two;

@property (copy, nonatomic) NSString *qyParm_three;

@property (assign, nonatomic) NSInteger index;



@property (strong, nonatomic) NSMutableArray *qyParm_toDayTime;
@property (strong, nonatomic) NSMutableArray *qyParm_yesTerDayTime;
@property (strong, nonatomic) NSMutableArray *qyParm_defaultDayTime;

@end

@implementation QYCLA_XZListSeletedView

- (instancetype)initWithTitle:(NSString *)title isShowVoicTitle:(BOOL)qyParm_isShow {
    if (self == [super init]) {
        [self setupUI];
        
        if (!qyParm_isShow) {
            _qyParm_voiceLabel.hidden = YES;
            _qyParm_leftBtn.hidden = YES;
            _qyParm_rigthBtn.hidden = YES;
            
        }
        _titleLabel.text = title;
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
    titleLabel.font = [UIFont systemFontOfSize:14];
    [titleView addSubview:titleLabel];
    
    QYCLA_PublicLabel *viceTitleLabel = [[QYCLA_PublicLabel alloc] init];
    viceTitleLabel.font = [UIFont systemFontOfSize:11];
    viceTitleLabel.textColor = kTitleColor999;
    [titleView addSubview:viceTitleLabel];
    
    [titleView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self);
        make.height.offset(kScaleWidth(60));
    }];
    
    [canleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(24));
        make.top.offset(kScaleWidth(20));
    }];
    
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(canleBtn).multipliedBy(0.9);
        make.centerX.equalTo(titleView);
    }];
    
    [viceTitleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(titleLabel);
        make.top.equalTo(titleLabel.mas_bottom).offset(17);
    }];
    
    [qdBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(kScaleWidth(-24));
        make.top.equalTo(canleBtn);
    }];
    
    
    _tableView = [[UITableView alloc] initWithFrame:CGRectZero style:(UITableViewStylePlain)];
    _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    _tableView.delegate = self;
    _tableView.dataSource = self;
    [_tableView registerClass:[XZListSeletedBaseCell class] forCellReuseIdentifier:kHMD("XZListSeletedBaseCell")];


    [self addSubview:_tableView];
    
    [_tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(titleView.mas_bottom);
        make.left.right.bottom.equalTo(self);
    }];
    
    _pickerView = [[UIPickerView alloc] init];
    _pickerView.backgroundColor = [UIColor whiteColor];
    _pickerView.delegate = self;
    _pickerView.dataSource = self;
    _pickerView.hidden = YES;
    [self addSubview:_pickerView];
    
    
    [_pickerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(titleView.mas_bottom);
        make.left.right.bottom.equalTo(self);
    }];
    
    _titleLabel = titleLabel;
    _qyParm_voiceLabel = viceTitleLabel;
    _qyParm_leftBtn = canleBtn;
    _qyParm_rigthBtn = qdBtn;
    _titleView = titleView;
}

- (void)setDatas:(NSArray *)datas {
    _datas = datas;
    [self.tableView reloadData];
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    XZListSeletedBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("XZListSeletedBaseCell")];


    cell.model = _datas[indexPath.row];
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return _datas.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    [_datas enumerateObjectsUsingBlock:^(QYCLA_SkillModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        obj.isSeleted = idx == indexPath.row ? YES : NO;
        if (idx == indexPath.row) {
            _index = indexPath.row;
            if (_qyParm_SeletedCallBack) {
                _qyParm_SeletedCallBack(obj.title);
                
            }
        }
    }];
    
    [tableView reloadData];
}


- (void)getTimeDate {
    
    [self qyParm_toDayTime];
    NSArray *arr = [[NSString  qyFunc_returnCurrentDateHHMM] componentsSeparatedByString:@":"];




    NSInteger hour = [[arr firstObject] intValue];
    
    for (int i = 0; i < 24; i++) {
        NSString *str = @(i).stringValue;
        if (i < 10) {
            str = kstrForMat(@"0", str);




        }
        [self.qyParm_yesTerDayTime addObject:str];
        
        if (i > hour) {
            [self.qyParm_toDayTime addObject:str];
        }
    }
    
    NSString *toDay = [NSString qyFunc_returnCurrentDate];
    NSString *ysterDay = [toDay GetTomorrowDay:toDay];
    
    toDay = kstrForMat(@"今天 ", [NSString qyFunc_weekdayStringWithDate:toDay]);
    ysterDay = kstrForMat(@"明天 ", [NSString qyFunc_weekdayStringWithDate:ysterDay]);
    
    NSArray *fistArr = @[toDay,ysterDay];
    NSArray *lastArr = @[@"00",@"15",@"30",@"45",@"59"];




    [self.qyParm_timeData addObjectsFromArray: @[fistArr,self.qyParm_toDayTime,lastArr]];
    
    if (self.qyParm_toDayTime.count == 0) {
        [self.qyParm_timeData removeAllObjects];
        [self.qyParm_timeData addObjectsFromArray:@[@[ysterDay],self.qyParm_yesTerDayTime,lastArr]];
    }
    
    [self.pickerView reloadAllComponents];
    [self pickerView:_pickerView didSelectRow:0 inComponent:0];
    [self pickerView:_pickerView didSelectRow:0 inComponent:1];
    [self pickerView:_pickerView didSelectRow:0 inComponent:2];
    [self selectedAction:_qyParm_rigthBtn];
    
    _tableView.hidden = YES;
    _pickerView.hidden = NO;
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
    
    QYCLA_PublicLabel* pickerLabel = (QYCLA_PublicLabel*)view;
    if (!pickerLabel){
        pickerLabel = [[QYCLA_PublicLabel alloc] init];
        [pickerLabel setTextAlignment:NSTextAlignmentCenter];
        [pickerLabel setBackgroundColor:[UIColor clearColor]];
        pickerLabel.font = [UIFont systemFontOfSize:16];
    }
    pickerLabel.text = [self pickerView:pickerView titleForRow:row forComponent:component];
    if (component == 0) {
        NSArray *title = [pickerLabel.text componentsSeparatedByString:@" "];




        NSMutableAttributedString *maTitleString = [[NSMutableAttributedString alloc] initWithString:title.firstObject];
        NSString *aa = title[1];
        CGFloat aaW = 12*aa.length + 6;
        UILabel *aaL = [UILabel new];
        aaL.frame = CGRectMake(0, 0, aaW*3, 16*3);
        aaL.text = aa;
        aaL.font = [UIFont systemFontOfSize:10*3];
        aaL.textColor = [UIColor whiteColor];
        aaL.backgroundColor = kThemeColor2;
        aaL.clipsToBounds = YES;
        aaL.layer.cornerRadius = 8*3;
        aaL.textAlignment = NSTextAlignmentCenter;
        UIImage *image = [self imageWithUIView:aaL];
        NSTextAttachment *qyParm_attach = [[NSTextAttachment alloc] init];
        qyParm_attach.bounds = CGRectMake(0, -2.5, aaW, 16); 
        qyParm_attach.image = image;
        NSAttributedString * imageStr = [NSAttributedString attributedStringWithAttachment:qyParm_attach];
        [maTitleString insertAttributedString:imageStr atIndex:2];
        pickerLabel.attributedText = maTitleString;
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
            if (_qyParm_toDayTime.count != 0) {
                [self.qyParm_timeData replaceObjectAtIndex:1 withObject:row == 0 ? _qyParm_toDayTime : _qyParm_yesTerDayTime];
                [pickerView reloadComponent:1];
                [self pickerView:pickerView didSelectRow:0 inComponent:1];
                [self pickerView:pickerView didSelectRow:0 inComponent:2];
            }
            break;
        case 1:
            self.qyParm_two = selFood;
            break;
        case 2:
            self.qyParm_three = selFood;
            break;
        default:
            break;
    }
}

- (void)selectedAction:(UIButton *)sender {
    
    if ([sender.currentTitle isEqualToString:@"取消"]) {
        [LEEAlert closeWithCompletionBlock:nil];
    } else {
        
        [LEEAlert closeWithCompletionBlock:nil];
        if (self.datas != nil || self.datas.count != 0) {
            QYCLA_SkillModel *obj = self.datas[_index];
            if (!obj.title.isNotBlank) {
                if (_qyParm_SkillModelCallBack) {
                    _qyParm_SkillModelCallBack(_index);
                    [LEEAlert closeWithCompletionBlock:nil];
                }
            }
            return;
        }
        
        
        NSString *toDay = [NSString qyFunc_returnCurrentDate];
        NSString *ysterDay = [toDay GetTomorrowDay:toDay];
        NSString *seletedStr = [_one isEqualToString:@"今天"] ? toDay : ysterDay;
        NSString *dateStr = [NSString stringWithFormat:@"%@ %@:%@",seletedStr,_qyParm_two,_qyParm_three];
        NSInteger qyParm_timeTamp = [NSString qyFunc_timeSwitchTimestamp:dateStr andFormatter:kHMD("yyyy-MM-dd HH:mm")];


        NSString *seletedTime = [NSString stringWithFormat:@"%@ %@:%@:00",seletedStr,_qyParm_two,_qyParm_three];
        
        NSArray *timeArr = [_one componentsSeparatedByString:@" "];




        
        NSString *defaultStr = [NSString stringWithFormat:@"%@（%@）%@:%@",timeArr.firstObject,[NSString qyFunc_weekdayStringWithDate:seletedStr],_qyParm_two,_qyParm_three];
        
        if (_qyParm_timeCallBack) {
            _qyParm_timeCallBack(defaultStr, qyParm_timeTamp,seletedTime);
        }
    }
}

- (NSMutableArray *)qyParm_toDayTime {
    if (!_qyParm_toDayTime) {
        _qyParm_toDayTime = [@[] mutableCopy];
        _qyParm_yesTerDayTime = [@[] mutableCopy];
        _qyParm_timeData = [@[] mutableCopy];
    }
    return _qyParm_toDayTime;
}

@end
