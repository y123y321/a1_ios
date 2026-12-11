
#import "QYCLA_WithdrawRecordLayout.h"
#import "QYCLA_WithdrawRecordModel.h"

@implementation YZEWithdrawRecordTableViewModel



@end

@implementation QYCLA_WithdrawRecordLayout

- (void)qyFunc_layoutWithModel:(QYCLA_WithdrawRecordModel *)qyParm_recordModel {
    self.qyParm_recordModel = qyParm_recordModel;
    
    CGFloat containerX = kMargin16;
    CGFloat containerW = kWidth - containerX * 2;

    CGFloat titleX = 0;
    CGFloat titleY = kScaleWidth(22);
    CGFloat titleW = containerW - titleX * 2;
    CGFloat qyParm_titleH = kScaleWidth(16);
    _qyParm_titleLayout = CGRectMake(titleX, titleY, titleW, qyParm_titleH);
    
    
    CGFloat moneyX = titleX;
    CGFloat moneyY = CGRectGetMaxY(_qyParm_titleLayout) + kScaleWidth(8);
    CGFloat moneyW = titleW;
    CGFloat moneyH = kScaleWidth(21);
    _qyParm_moneyLayout = CGRectMake(moneyX, moneyY, moneyW, moneyH);
 
    CGFloat tableViewX = titleX;
    CGFloat tableViewY = CGRectGetMaxY(_qyParm_moneyLayout) + kScaleWidth(23);
    CGFloat tableViewW = titleW;
    CGFloat tableViewH = 0;
    
    
    _tableViewArray = [NSMutableArray array];
 
    CGFloat serviceHeight =  [self qyFunc_heightWithTitle:@"服务费用" subtitle:[NSString stringWithFormat:@"¥ %@", qyParm_recordModel.service_charge]];
    tableViewH += serviceHeight;
    
    NSString *typeSubtitle;
    if ([qyParm_recordModel.category isEqualToString:kHMD("dot")]) {

        typeSubtitle = @"礼物收益提现";
        
    } else if ([qyParm_recordModel.category isEqualToString:kHMD("cash")]) {

        typeSubtitle = @"推广收益提现";
    }
    
    CGFloat typeHeight = [self qyFunc_heightWithTitle:@"提现类型" subtitle:typeSubtitle];
    tableViewH += typeHeight;

    CGFloat timeHeight =  [self qyFunc_heightWithTitle:@"提现时间" subtitle:[qyParm_recordModel.create_time qyFunc_returnDateFromTimeStamp]];
    tableViewH += timeHeight;
 
    if (qyParm_recordModel.withdrawStatus != YZEWithdrawRecordProcessing) {
        
        CGFloat processHeight =  [self qyFunc_heightWithTitle:@"处理时间" subtitle:[qyParm_recordModel.check_time qyFunc_returnDateFromTimeStamp]];
        tableViewH += processHeight;
    }
    
     
     

    CGFloat statusHeight = [self qyFunc_heightWithTitle:@"提现状态" subtitle:qyParm_recordModel.detail];
    tableViewH += statusHeight;
    
    if (qyParm_recordModel.remark.isNotBlank) {
        CGFloat reasonHeight = [self qyFunc_heightWithTitle:@"拒绝原因" subtitle:qyParm_recordModel.remark];
        tableViewH += reasonHeight;
    }

    _tableViewLayout = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
    
 
    CGFloat containerY = kMargin15;
    CGFloat containerH = CGRectGetMaxY(_tableViewLayout) + kScaleWidth(17);
    _qyParm_containerLayout = CGRectMake(containerX, containerY, containerW, containerH);
    
    _cellHeight = CGRectGetMaxY(_qyParm_containerLayout);
    
}


- (CGFloat)qyFunc_heightWithTitle:(NSString *)title subtitle:(NSString *)subtitle {
    
    YZEWithdrawRecordTableViewModel *model = [[YZEWithdrawRecordTableViewModel alloc] init];
    model.title = title;
    model.subtitle = subtitle;
   
    
    CGFloat maxWidth = kWidth - kMargin16 * 2 - kScaleWidth(100) - kMargin16;
    UIFont *font = kGlobelMediumFont(14);
    
    CGSize qyParm_titleSize = [model.title qyFunc_sizeWithFont:font maxW:kScaleWidth(100) - kMargin16];
    model.qyParm_titleSizeValue = [NSValue valueWithCGSize:qyParm_titleSize];
    
    
    CGSize subTilteize = [model.subtitle qyFunc_sizeWithFont:font maxW:maxWidth];
    model.qyParm_subTitleSizeValue = [NSValue valueWithCGSize:subTilteize];
    
    
    [_tableViewArray addObject:model];
    
    
    model.cellHeight = MAX(subTilteize.height, qyParm_titleSize.height) + kScaleWidth(13);

    return model.cellHeight;
}

@end
