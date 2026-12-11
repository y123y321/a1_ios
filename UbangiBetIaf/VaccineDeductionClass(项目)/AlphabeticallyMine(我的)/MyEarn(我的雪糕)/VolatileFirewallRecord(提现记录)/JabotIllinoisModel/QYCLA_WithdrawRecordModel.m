



#import "QYCLA_WithdrawRecordModel.h"

@implementation QYCLA_WithdrawRecordModel

- (void)setStatus:(NSString *)status {
    _status = status;
    
    if ([status isEqualToString:@"C"]) {


        _withdrawStatus = YZEWithdrawRecordProcessing;
    } else if ([status isEqualToString:@"Y"]) {


        _withdrawStatus = YZEWithdrawRecordSuccess;
    } else if ([status isEqualToString:@"N"]) {


        _withdrawStatus = YZEWithdrawRecordFail;
    }
    
}

@end
