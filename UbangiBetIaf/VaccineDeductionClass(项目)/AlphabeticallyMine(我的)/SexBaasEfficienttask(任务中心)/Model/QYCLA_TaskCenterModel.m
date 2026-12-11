



#import "QYCLA_TaskCenterModel.h"

@implementation QYCLA_TaskCenterModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    
    return @{kHMD("daily_task_list") : [YZETaskCenterListModel class],

             @"once_task_list" : [YZETaskCenterListModel class],
             @"signin_config" : [YZESigninConfigBaseModel class]
    };
  
}

@end


@implementation YZETaskCenterListModel


@end
