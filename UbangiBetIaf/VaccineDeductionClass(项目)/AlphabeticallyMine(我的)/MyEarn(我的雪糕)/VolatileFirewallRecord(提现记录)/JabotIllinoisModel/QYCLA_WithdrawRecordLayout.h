
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_WithdrawRecordModel;

@interface YZEWithdrawRecordTableViewModel : NSObject

@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *subtitle;
@property (nonatomic, strong) NSValue *qyParm_titleSizeValue;
@property (nonatomic, strong) NSValue *qyParm_subTitleSizeValue;
@property (nonatomic, assign) CGFloat cellHeight;
@end


@interface QYCLA_WithdrawRecordLayout : NSObject

@property (nonatomic, assign, readonly) CGRect qyParm_containerLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_titleLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_moneyLayout;
@property (nonatomic, assign, readonly) CGRect tableViewLayout;

@property (nonatomic, assign, readonly) CGFloat cellHeight;

@property (nonatomic, strong, readonly) NSMutableArray *tableViewArray;

@property (nonatomic, strong) QYCLA_WithdrawRecordModel *qyParm_recordModel;

- (void)qyFunc_layoutWithModel:(QYCLA_WithdrawRecordModel *)qyParm_recordModel;

@end

NS_ASSUME_NONNULL_END
