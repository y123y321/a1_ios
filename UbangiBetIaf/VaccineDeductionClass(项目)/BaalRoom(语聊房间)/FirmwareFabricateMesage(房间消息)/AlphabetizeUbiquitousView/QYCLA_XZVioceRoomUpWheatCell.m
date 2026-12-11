
#import "QYCLA_XZVioceRoomUpWheatCell.h"
#import "QYCLA_GradientView.h"

@interface QYCLA_XZVioceRoomUpWheatCell ()

@property (nonatomic, strong) QYCLA_XZUpWheatLayout *layout;
@property (nonatomic, weak) QYCLA_GradientView *qyParm_bubbleView;

@property (nonatomic, strong) UIImageView *qyParm_leftImgView;

@property (nonatomic, strong) UILabel *qyParm_contentLab;

@property (nonatomic, strong) UIButton *qyParm_upBtn;

@end

@implementation QYCLA_XZVioceRoomUpWheatCell


+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_XZVioceRoomUpWheatCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZVioceRoomUpWheatCell")];


    
    if (!cell) {
        cell = [[QYCLA_XZVioceRoomUpWheatCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:kHMD("FIVEFIVECLAS_XZVioceRoomUpWheatCell")];


    }
    return cell;
}


- (void)qyFunc_setUpCell {
    
    MJWeakSelf;
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tap)]];

    QYCLA_GradientView *qyParm_bubbleView = [[QYCLA_GradientView alloc] init];
    qyParm_bubbleView.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_bubbleView.qyParm_gradientColorArrays = @[kColor(0x17DDFF),kColor(0x56BEFF)];
    [self.contentView addSubview:qyParm_bubbleView];
    self.qyParm_bubbleView = qyParm_bubbleView;
    
    [qyParm_bubbleView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        if (!weakSelf.layout.qyParm_pk_content.isNotBlank) return;
        [QYCLA_MGJRouter openURL:kHMD("xz_/openPKAction") withUserInfo:@{kHMD("index"):@"1"} completion:nil];




    }]];

    
    [qyParm_bubbleView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(223), kScaleWidth(28)));
        make.left.equalTo(self.contentView).offset(kMargin15);
    }];
    
    
    UIImageView *qyParm_leftImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("mesg_icon_notice")]];

    self.qyParm_leftImgView = qyParm_leftImgView;

    [qyParm_bubbleView addSubview:qyParm_leftImgView];
    
    [qyParm_leftImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(qyParm_bubbleView);
        make.left.offset(8);
    }];
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"上麦可以和主播互动哦~";
    titleLabel.textColor = kColor(0xffffff);
    titleLabel.font = kGlobelRegularFont(12);
    [qyParm_bubbleView addSubview:titleLabel];
    
    self.qyParm_contentLab = titleLabel;
    
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_leftImgView.mas_right).offset(8);
        make.centerY.equalTo(qyParm_bubbleView);
        make.right.offset(-20);
    }];
    
    
    UIButton *qyParm_upBtn = [[UIButton alloc] init];
    [qyParm_upBtn setTitle:@" 立即上麦" forState:(UIControlStateNormal)];
    [qyParm_upBtn setTitleColor:kColor(0x56BEFF) forState:(UIControlStateNormal)];
    [qyParm_upBtn setBackgroundColor:[UIColor whiteColor]];
    qyParm_upBtn.titleLabel.font = kGlobelRegularFont(10);
    
    [qyParm_upBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        if (weakSelf.layout.qyParm_pk_content.isNotBlank) return;
        [QYCLA_MGJRouter openURL:qyParm_XZUpWheat];
    }];
    
    
    self.qyParm_upBtn = qyParm_upBtn;
    
    [qyParm_bubbleView addSubview:qyParm_upBtn];
    
    [qyParm_upBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(qyParm_bubbleView);
        make.right.offset(-8);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(52), kScaleWidth(16)));
    }];
    
    [qyParm_upBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(8)];
}

- (void)qyFunc_tap {
    
}


- (void)qyFunc_setCellDataWithLayout:(QYCLA_XZUpWheatLayout *)layout {
    self.layout = layout;
    
    if (!layout.qyParm_pk_content.isNotBlank) return;
    
    self.qyParm_leftImgView.image = [[QYCLA_Image qyFunc_imageNamed:kHMD("icon_PK")] imageByResizeToSize:CGSizeMake(kScaleWidth(18), kScaleWidth(18))];

    self.qyParm_contentLab.text = layout.qyParm_pk_content;
    [self.qyParm_upBtn setImage:kIMAGEMake(kHMD("icon_into")) forState:(UIControlStateNormal)];

    [self.qyParm_upBtn setTitle:@"" forState:(UIControlStateNormal)];




    [self.qyParm_upBtn setBackgroundColor:[UIColor clearColor]];
    
    [self.qyParm_upBtn mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-8);
        make.centerY.equalTo(self.qyParm_bubbleView);
    }];
}

- (void)layoutSubviews {
    [super layoutSubviews];

    
    [self.qyParm_bubbleView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
}



@end
