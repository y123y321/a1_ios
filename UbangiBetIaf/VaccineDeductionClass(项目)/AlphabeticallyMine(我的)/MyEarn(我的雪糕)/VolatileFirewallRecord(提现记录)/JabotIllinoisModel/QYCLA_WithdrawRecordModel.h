



typedef NS_ENUM(NSInteger, YZEWithdrawRecordStatus) {
    
    YZEWithdrawRecordProcessing,
    
    YZEWithdrawRecordSuccess,
    
    YZEWithdrawRecordFail
};

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WithdrawRecordModel : NSObject
@property (nonatomic, assign) YZEWithdrawRecordStatus withdrawStatus;
@property (nonatomic, copy) NSString *status;
@property (nonatomic, copy) NSString *remark;
@property (nonatomic, copy) NSString *detail;
@property (nonatomic, copy) NSString *category;
@property (nonatomic, copy) NSString *check_time;
@property (nonatomic, copy) NSString *user_withdraw_account;
@property (nonatomic, copy) NSString *create_time;
@property (nonatomic, copy) NSString *user_realname;
@property (nonatomic, copy) NSString *consume;
@property (nonatomic, copy) NSString *money;
@property (nonatomic, copy) NSString *service_charge;
@end




NS_ASSUME_NONNULL_END
