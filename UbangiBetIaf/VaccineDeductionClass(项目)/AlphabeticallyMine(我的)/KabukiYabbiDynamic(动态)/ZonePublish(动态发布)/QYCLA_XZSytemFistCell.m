
#import "QYCLA_XZSytemFistCell.h"
#import "QYCLA_SystemBaseLayout.h"
#import "QYCLA_SystemBaseModel.h"

@interface XZDefaultColumn : UIView

@property (strong, nonatomic) UILabel *ttvoice_sweet_newtt_leftLabel;

@property (strong, nonatomic) UIView *ttvoice_sweet_newtt_lineView;

@end

@implementation XZDefaultColumn

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.ttvoice_sweet_newtt_leftLabel = [[UILabel alloc] init];
    self.ttvoice_sweet_newtt_leftLabel.textColor = YZEColor(0x222222);
    self.ttvoice_sweet_newtt_leftLabel.font = YZEGlobleRegularFont(16);
    [self addSubview:self.ttvoice_sweet_newtt_leftLabel];
    
    UIImageView *ttvoice_sweet_newtt_rightImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:NewTiantong(((char []) {195, 201, 197, 196, 245, 216, 195, 205, 194, 222, 0}))]];

    [self addSubview:ttvoice_sweet_newtt_rightImgView];
    
    [self.ttvoice_sweet_newtt_leftLabel mas_makeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.centerY.equalTo(self);
        make.left.offset(YZE_ScaleWidth(16));
    }];
    
    [ttvoice_sweet_newtt_rightImgView mas_makeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.centerY.equalTo(self);
        make.right.offset(-YZE_ScaleWidth(16));
    }];
    
    self.ttvoice_sweet_newtt_lineView = [[UIView alloc] init];
    self.ttvoice_sweet_newtt_lineView.backgroundColor = YZEColor(0xF5F5F5);
    [self addSubview:self.ttvoice_sweet_newtt_lineView];
    
    [self.ttvoice_sweet_newtt_lineView mas_makeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.bottom.right.equalTo(self);
        make.left.equalTo(self.ttvoice_sweet_newtt_leftLabel);
        make.height.offset(1);
    }];
}

@end

@interface QYCLA_XZSytemFistCell ()

@property (strong, nonatomic) UILabel *ttvoice_sweet_newtt_timeLabel;

@property (strong, nonatomic) UIView *ttvoice_sweet_newtt_bgView;

@property (strong, nonatomic) UIView *bottomView;

@property (strong, nonatomic) UIImageView *ttvoice_sweet_newtt_headerImgView;

@property (strong, nonatomic) NSMutableArray *ttvoice_sweet_newtt_arrs;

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
    
    UILabel *ttvoice_sweet_newtt_timeLabel = [[UILabel alloc] init];
    ttvoice_sweet_newtt_timeLabel.textColor = YZETextColor999999;
    ttvoice_sweet_newtt_timeLabel.font = YZEGlobleRegularFont(12);
    [self.contentView addSubview:ttvoice_sweet_newtt_timeLabel];
    self.ttvoice_sweet_newtt_timeLabel = ttvoice_sweet_newtt_timeLabel;
    
    self.ttvoice_sweet_newtt_bgView = [[UIView alloc] init];
    self.ttvoice_sweet_newtt_bgView.backgroundColor = [UIColor whiteColor];
    [self.contentView addSubview:self.ttvoice_sweet_newtt_bgView];
    
    
    self.ttvoice_sweet_newtt_headerImgView = [[UIImageView alloc] init];
    self.ttvoice_sweet_newtt_headerImgView.userInteractionEnabled = true;
    [self.ttvoice_sweet_newtt_bgView addSubview:self.ttvoice_sweet_newtt_headerImgView];
    
    self.bottomView = [[UIView alloc] init];
    [self.ttvoice_sweet_newtt_bgView addSubview:self.bottomView];
    
    
    [self.ttvoice_sweet_newtt_timeLabel mas_makeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.centerX.equalTo(self.contentView);
        make.top.offset(YZEGlobalMargin15);
    }];
    
    [self.ttvoice_sweet_newtt_bgView mas_makeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.top.equalTo(self.ttvoice_sweet_newtt_timeLabel.mas_bottom).offset(YZEGlobalMargin16);
        make.left.offset(YZEGlobalMargin16);
        make.bottom.right.offset(-YZEGlobalMargin16);
    }];
    
    
    [self.ttvoice_sweet_newtt_headerImgView mas_makeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.ttvoice_sweet_newtt_bgView);
        make.height.offset(YZE_ScaleWidth(0));
    }];
    
    [self.bottomView mas_makeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.top.equalTo(self.ttvoice_sweet_newtt_headerImgView.mas_bottom);
        make.left.right.bottom.equalTo(self.ttvoice_sweet_newtt_bgView);
    }];
    
    
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    [self.ttvoice_sweet_newtt_bgView ttvoiceFc_cornerAllCornersWithCornerRadius:8];
}

- (void)ttvoiceFc_setCellDataWithLayout:(QYCLA_SystemBaseLayout *)layout {
    self.ttvoice_sweet_newtt_timeLabel.text = [layout.ttvoice_sweet_newtt_baseModel.update_time ttvoiceFc_returnDateFromTimeStamp];
    
    [self.bottomView removeAllSubviews];
    MJWeakSelf;
    [layout.ttvoice_sweet_newtt_baseModel.jsonArr enumerateObjectsUsingBlock:^(XZSystemModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if ([obj.show_type isEqualToString:NewTiantong(((char []) {195, 199, 203, 205, 207, 0}))]) {

            [weakSelf.ttvoice_sweet_newtt_headerImgView mas_updateConstraints:^(KPLBACAS_MASConstraintMaker *make) {
                make.height.offset(YZE_ScaleWidth(90));
            }];
            [weakSelf.ttvoice_sweet_newtt_headerImgView ttvoiceFc_setImgageWithUrl:obj.show_info];
            
            [weakSelf.ttvoice_sweet_newtt_headerImgView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
                
                if (weakSelf.ttvoice_sweet_newtt_callBack) {
                    weakSelf.ttvoice_sweet_newtt_callBack(layout.ttvoice_sweet_newtt_baseModel.jsonArr[idx]);
                }
            }]];
            
        } else {
            XZDefaultColumn *view = [[XZDefaultColumn alloc] init];
            view.ttvoice_sweet_newtt_leftLabel.text = obj.show_info;
            [weakSelf.bottomView addSubview:view];
            
            if (idx == layout.ttvoice_sweet_newtt_baseModel.jsonArr.count - 1) {
                view.ttvoice_sweet_newtt_lineView.hidden = true;
            } else {
                view.ttvoice_sweet_newtt_lineView.hidden = false;
            }
            
            
            [view addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
                if (weakSelf.ttvoice_sweet_newtt_callBack) {
                    weakSelf.ttvoice_sweet_newtt_callBack(layout.ttvoice_sweet_newtt_baseModel.jsonArr[idx]);
                }
            }]];
        }
    }];
    
    [weakSelf.bottomView.subviews mas_remakeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        
    }];
    
    [weakSelf.bottomView.subviews mas_distributeViewsAlongAxis:(MASAxisTypeVertical) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
    
    [weakSelf.bottomView.subviews mas_makeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.width.equalTo(self.bottomView);
    }];
}

- (NSMutableArray *)ttvoice_sweet_newtt_arrs {
    if (!_ttvoice_sweet_newtt_arrs) {
        _ttvoice_sweet_newtt_arrs = @[].mutableCopy;
    }
    return _ttvoice_sweet_newtt_arrs;
}

@end
