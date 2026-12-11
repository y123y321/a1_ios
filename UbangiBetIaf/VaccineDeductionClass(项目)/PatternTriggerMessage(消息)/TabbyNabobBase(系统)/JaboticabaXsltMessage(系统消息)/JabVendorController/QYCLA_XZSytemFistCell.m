
#import "QYCLA_XZSytemFistCell.h"
#import "QYCLA_SystemBaseLayout.h"
#import "QYCLA_SystemBaseModel.h"

@interface XZDefaultColumn : UIView

@property (strong, nonatomic) UILabel *qyParm_leftLabel;

@property (strong, nonatomic) UIView *qyParm_lineView;

@end

@implementation XZDefaultColumn

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.qyParm_leftLabel = [[UILabel alloc] init];
    self.qyParm_leftLabel.textColor = kColor(0x2b273a);
    self.qyParm_leftLabel.font = kGlobelRegularFont(16);
    [self addSubview:self.qyParm_leftLabel];
    
    UIImageView *qyParm_rightImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("icon_right")]];

    [self addSubview:qyParm_rightImgView];
 
    [self.qyParm_leftLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self);
        make.left.offset(kScaleWidth(16));
    }];
    
    [qyParm_rightImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self);
        make.right.offset(-kScaleWidth(16));
    }];
    
    self.qyParm_lineView = [[UIView alloc] init];
    self.qyParm_lineView.backgroundColor = kColor(0xf4f5fa);
    [self addSubview:self.qyParm_lineView];
    
    [self.qyParm_lineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.right.equalTo(self);
        make.left.equalTo(self.qyParm_leftLabel);
        make.height.offset(1);
    }];
}

@end

@interface QYCLA_XZSytemFistCell ()

@property (strong, nonatomic) UILabel *qyParm_timeLabel;

@property (strong, nonatomic) UIView *qyParm_bgView;

@property (strong, nonatomic) UIView *bottomView;

@property (strong, nonatomic) UIImageView *qyParm_headerImgView;

@property (strong, nonatomic) NSMutableArray *qyParm_arrs;

@end

@implementation QYCLA_XZSytemFistCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.backgroundColor = [UIColor clearColor];
    self.contentView.backgroundColor = [UIColor clearColor];
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textColor = kTitleColor999;
    qyParm_timeLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    self.qyParm_bgView = [[UIView alloc] init];
    self.qyParm_bgView.backgroundColor = [UIColor whiteColor];
    [self.contentView addSubview:self.qyParm_bgView];
    
    
    self.qyParm_headerImgView = [[UIImageView alloc] init];
    self.qyParm_headerImgView.userInteractionEnabled = true;
    [self.qyParm_bgView addSubview:self.qyParm_headerImgView];
    
    self.bottomView = [[UIView alloc] init];
    [self.qyParm_bgView addSubview:self.bottomView];
    
    
    [self.qyParm_timeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.contentView);
        make.top.offset(kMargin15);
    }];
    
    [self.qyParm_bgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_timeLabel.mas_bottom).offset(kMargin16);
        make.left.offset(kMargin16);
        make.bottom.right.offset(-kMargin16);
    }];
    
    
    [self.qyParm_headerImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.qyParm_bgView);
        make.height.offset(kScaleWidth(0));
    }];
    
    [self.bottomView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_headerImgView.mas_bottom);
        make.left.right.bottom.equalTo(self.qyParm_bgView);
    }];
    
    
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    [self.qyParm_bgView qyFunc_cornerAllCornersWithCornerRadius:8];
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_SystemBaseLayout *)layout {
    self.qyParm_timeLabel.text = [layout.qyParm_baseModel.update_time qyFunc_returnDateFromTimeStamp];
    
    [self.bottomView removeAllSubviews];
    MJWeakSelf;
    [layout.qyParm_baseModel.jsonArr enumerateObjectsUsingBlock:^(XZSystemModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if ([obj.show_type isEqualToString:kHMD("image")]) {

            [weakSelf.qyParm_headerImgView mas_updateConstraints:^(MASConstraintMaker *make) {
                make.height.offset(kScaleWidth(90));
            }];
            [weakSelf.qyParm_headerImgView qyFunc_setImageWithUrl:obj.show_info];
            
            [weakSelf.qyParm_headerImgView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
                
                if (weakSelf.qyParm_callBack) {
                    weakSelf.qyParm_callBack(layout.qyParm_baseModel.jsonArr[idx]);
                }
            }]];
            
        } else {
            XZDefaultColumn *view = [[XZDefaultColumn alloc] init];
            view.qyParm_leftLabel.text = obj.show_info;
            [weakSelf.bottomView addSubview:view];
            
            if (idx == layout.qyParm_baseModel.jsonArr.count - 1) {
                view.qyParm_lineView.hidden = true;
            } else {
                view.qyParm_lineView.hidden = false;
            }
            
            
            [view addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
                if (weakSelf.qyParm_callBack) {
                    weakSelf.qyParm_callBack(layout.qyParm_baseModel.jsonArr[idx]);
                }
            }]];
        }
    }];
    
    [weakSelf.bottomView.subviews mas_remakeConstraints:^(MASConstraintMaker *make) {
        
    }];
    
    [weakSelf.bottomView.subviews mas_distributeViewsAlongAxis:(MASAxisTypeVertical) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
    
    [weakSelf.bottomView.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.equalTo(self.bottomView);
    }];
}

- (NSMutableArray *)qyParm_arrs {
    if (!_qyParm_arrs) {
        _qyParm_arrs = @[].mutableCopy;
    }
    return _qyParm_arrs;
}

@end
