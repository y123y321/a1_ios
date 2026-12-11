



#import "QYCLA_SettingBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SwitchBaseModel : QYCLA_SettingBaseModel

@property (nonatomic, strong) NSString *technician_id;

@property (nonatomic, assign) BOOL isNotEnabel;
@property (nonatomic, assign) BOOL isOn;
@property (nonatomic, copy) void (^swicthHandler)(QYCLA_SwitchBaseModel *model, BOOL isOn);

@end

NS_ASSUME_NONNULL_END
