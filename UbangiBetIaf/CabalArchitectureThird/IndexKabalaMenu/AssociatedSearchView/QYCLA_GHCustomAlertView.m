
#import "QYCLA_GHCustomAlertView.h"
#import "UIView+NewTT_Extension.h"
#import "GHDropMenuHeader.h"

#define kKeyWindow [UIApplication sharedApplication].keyWindow

@interface QYCLA_GHCustomAlertView()
@property (nonatomic , strong) UIDatePicker *qyParm_picker;
@property (nonatomic , copy) NSString *time;

@end
@implementation QYCLA_GHCustomAlertView
- (void)setQyParm_alertTitle:(NSString *)qyParm_alertTitle {
    _qyParm_alertTitle = qyParm_alertTitle;
    self.title.text = qyParm_alertTitle;
    self.title.width = [self sizeWithText:qyParm_alertTitle font:[UIFont systemFontOfSize:16] maxSize:CGSizeMake(MAXFLOAT, 36)].width;
}

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self setupDefault];
    }
    return self;
}

- (instancetype)init {
    if (self == [super init]) {
        [self setupDefault];
    }
    return self;

}
- (void)respondToTapGesture:(UITapGestureRecognizer *)ges {
    [self dismiss];
}

- (void)setupDefault {
    self.frame = [UIApplication sharedApplication].keyWindow.bounds;
    self.backgroundColor = [UIColor colorWithRed:0 green:0 blue:0 alpha:102.0/255];
    self.layer.opacity = 0.0;
    self.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    
    [self addSubview:self.contentView];
    [self.contentView addSubview:self.line];
    [self.contentView addSubview:self.title];
    [self.contentView addSubview:self.cancel];
    [self.contentView addSubview:self.qyParm_sure];
    [self.contentView addSubview:self.qyParm_picker];
}

- (void)show {
    [kKeyWindow addSubview:self];
    [self setCenter:kKeyWindow.center];
    [kKeyWindow bringSubviewToFront:self];
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        [self.layer setOpacity:1.0];

        if (self.qyParm_positionType == GHCustomAlertViewPositionType_bottom) {
            self.contentView.frame = CGRectMake(0, kGHScreenHeight - self.qyParm_alertHeight, kGHScreenWidth, self.qyParm_alertHeight);
        } else if (self.qyParm_positionType == GHCustomAlertViewPositionType_center) {
            self.contentView.frame = CGRectMake(0, (kGHScreenHeight - self.qyParm_alertHeight)*0.5, kGHScreenWidth, self.qyParm_alertHeight);
        } else if (self.qyParm_positionType == GHCustomAlertViewPositionType_top) {
            self.contentView.frame = CGRectMake(0, 0, kGHScreenWidth, self.qyParm_alertHeight);
        }
 
    } completion:^(BOOL finished) {
        if (self.showFinish) {
            self.showFinish();
        }
    }];
}

- (void)dismiss {
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseIn animations:^{
        if (self.qyParm_positionType == GHCustomAlertViewPositionType_bottom) {
            self.contentView.frame = CGRectMake(0, kGHScreenHeight, kGHScreenWidth, self.qyParm_alertHeight);
        } else if (self.qyParm_positionType == GHCustomAlertViewPositionType_center) {
            self.contentView.frame = CGRectMake(0, kGHScreenHeight, kGHScreenWidth, self.qyParm_alertHeight);
        } else if (self.qyParm_positionType == GHCustomAlertViewPositionType_top) {
            self.contentView.frame = CGRectMake(0, -self.qyParm_alertHeight, kGHScreenWidth, self.qyParm_alertHeight);
        }
    } completion:^(BOOL finished) {
        [self.layer setOpacity:0.0];

        [self removeFromSuperview];
        if (self.qyParm_dimissFinish) {
            self.qyParm_dimissFinish();
        }
    }];
}

- (void)clickButton: (UIButton *)button {
    [self dismiss];
    if (self.time.length == 0) {
        self.time = [self timeDateToString:self.qyParm_picker.date];
    }
    if (self.qyParm_timeBlock) {
        self.qyParm_timeBlock(self.time);
    }
}

- (NSString *)timeDateToString:(NSDate *)date{
    
    NSDateFormatter *dateFormat = [[NSDateFormatter alloc]init];
    
    [dateFormat setDateFormat:@"yyyy-MM-dd"];
    
    NSString *string = [dateFormat stringFromDate:date];
    
    return string;
}

- (void)dateChange:(UIDatePicker *)date{
    self.time = [self timeDateToString:date.date];
}

- (CGSize)sizeWithText:(NSString *)text font:(UIFont *)font maxSize:(CGSize)maxSize {
    NSDictionary *qyParm_attrs = @{NSFontAttributeName : font};
    return [text boundingRectWithSize:maxSize options:NSStringDrawingUsesLineFragmentOrigin attributes:qyParm_attrs context:nil].size;
}

- (UIButton *)qyParm_sure {
    if (_qyParm_sure == nil) {
        _qyParm_sure = [[UIButton alloc]initWithFrame:CGRectMake(kGHScreenWidth - 15 - 60, 4, 60, 36)];
        [_qyParm_sure setTitle:@"确定" forState:UIControlStateNormal];
        [_qyParm_sure setTitleColor:[UIColor lightGrayColor] forState:UIControlStateNormal];
        [_qyParm_sure addTarget:self action:@selector(clickButton:) forControlEvents:UIControlEventTouchUpInside];
        _qyParm_sure.tag = GHCustomAlertViewButtonType_sure;
        _qyParm_sure.layer.masksToBounds = YES;
        _qyParm_sure.layer.borderWidth = 0.5;
        _qyParm_sure.layer.borderColor = [UIColor lightGrayColor].CGColor;
        _qyParm_sure.layer.cornerRadius = 5;
        _qyParm_sure.titleLabel.font = [UIFont systemFontOfSize:16];

    }
    return _qyParm_sure;
}
- (UIButton *)cancel {
    if (_cancel == nil) {
        _cancel = [[UIButton alloc]initWithFrame:CGRectMake(15, 4, 60, 36)];
        [_cancel setTitle:@"取消" forState:UIControlStateNormal];
        [_cancel setTitleColor:[UIColor lightGrayColor] forState:UIControlStateNormal];
        [_cancel addTarget:self action:@selector(clickButton:) forControlEvents:UIControlEventTouchUpInside];
        _cancel.tag = GHCustomAlertViewButtonType_cancel;
        _cancel.layer.masksToBounds = YES;
        _cancel.layer.borderWidth = 0.5;
        _cancel.layer.borderColor = [UIColor lightGrayColor].CGColor;
        _cancel.layer.cornerRadius = 5;
        _cancel.titleLabel.font = [UIFont systemFontOfSize:16];

    }
    return _cancel;
}

- (UILabel *)title {
    if (_title == nil) {
        _title = [[UILabel alloc]initWithFrame:CGRectMake((kGHScreenWidth - 200 ) *0.5, 4, 200, 36)];
        _title.text = self.qyParm_alertTitle;
        _title.font = [UIFont systemFontOfSize:16];
        _title.textAlignment = NSTextAlignmentCenter;
    }
    return _title;
}

- (UIView *)line {
    if (_line == nil) {
        _line = [[UIView alloc]initWithFrame:CGRectMake(0, 44, kGHScreenWidth, 0.5)];
        _line.backgroundColor = [UIColor lightGrayColor];
    }
    return _line;
}
- (UIView *)contentView {
    if (_contentView == nil) {
        _contentView = [[UIView alloc]initWithFrame:CGRectMake(0, kGHScreenHeight, kGHScreenWidth, self.qyParm_alertHeight)];
        _contentView.backgroundColor =[UIColor whiteColor];
        _contentView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleTopMargin;
    }
    return _contentView;
}
- (UIDatePicker *)qyParm_picker {
    if (_qyParm_picker == nil) {
        _qyParm_picker = [[UIDatePicker alloc]initWithFrame:CGRectMake(0, 44, kGHScreenWidth, 220 - 44)];
        [_qyParm_picker setLocale:[[NSLocale alloc]initWithLocaleIdentifier:kHMD("zh_Hans_CN")]];

        [_qyParm_picker setCalendar:[NSCalendar currentCalendar]];
        [_qyParm_picker setDate:[NSDate date]];
        _qyParm_picker.datePickerMode = UIDatePickerModeDate;
        [_qyParm_picker addTarget:self action:@selector(dateChange:)forControlEvents:UIControlEventValueChanged];
    }
    return _qyParm_picker;
}

@end
