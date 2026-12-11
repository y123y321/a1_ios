
#import "QYCLA_MyWithdrawSpecificationView.h"

@interface QYCLA_MyWithdrawSpecificationView ()
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) YYLabel *ttvoice_sweet_newtt_newtt_detailLabel;
@end

@implementation QYCLA_MyWithdrawSpecificationView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = YZEColor(0xffffff);
        [self ttvoiceFc_setUpView];
        
    }
    return self;
}

- (void)ttvoiceFc_setUpView {
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"提现说明";
    titleLabel.font = YZEGlobleRegularFont(14);
    titleLabel.textColor = YZEColor(0x333333);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    YYLabel *ttvoice_sweet_newtt_detailLabel = [[YYLabel alloc] init];
    [self addSubview:ttvoice_sweet_newtt_detailLabel];
    self.ttvoice_sweet_newtt_detailLabel = ttvoice_sweet_newtt_detailLabel;
    
    NSMutableAttributedString *detailString = [[NSMutableAttributedString alloc] initWithString:@"1、请输入提现账号对应的真实姓名，并保证真实有效。\n2、因真实姓名与提现账号不符或账号无效等导致提现不到账的情况，后果自负。\n3、提现手续费从到账金额中扣除。"];
    detailString.font = YZEGlobleRegularFont(12);
    detailString.color = YZEColor(0x333333);
    
    ttvoice_sweet_newtt_detailLabel.textLayout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(YZE_ScaleWidth(343), MAXFLOAT)] text:detailString];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat titleLabelX = YZEGlobalMargin16;
    CGFloat titleLabelY = YZE_ScaleWidth(43);
    CGFloat titleLabelW = YZE_ScaleWidth(343);
    CGFloat titleLabelH = YZE_ScaleWidth(16);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
 
    CGFloat detailLabelX = YZEGlobalMargin16;
    CGFloat detailLabelY = self.titleLabel.bottom;
    CGFloat detailLabelW = self.ttvoice_sweet_newtt_detailLabel.textLayout.textBoundingSize.width;
    CGFloat detailLabelH = self.ttvoice_sweet_newtt_detailLabel.textLayout.textBoundingSize.height;
    self.ttvoice_sweet_newtt_detailLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);
}

@end
