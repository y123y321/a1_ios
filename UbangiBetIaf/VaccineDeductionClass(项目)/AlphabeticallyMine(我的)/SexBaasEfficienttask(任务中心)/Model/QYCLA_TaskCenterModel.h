




#import "QYCLA_SigninBaseModel.h"
#import "QYCLA_ShareBaseModel.h"
NS_ASSUME_NONNULL_BEGIN
@class YZETaskCenterListModel;
@interface QYCLA_TaskCenterModel : QYCLA_SigninBaseModel
@property (nonatomic, copy) NSString *user_score;
@property (nonatomic, assign) NSInteger daily_task_finished_count;
@property (nonatomic, assign) NSInteger once_task_finished_count;
@property (nonatomic, assign) NSInteger once_task_total_count;
@property (nonatomic, strong) NSArray <YZETaskCenterListModel *>*once_task_list;
@property (nonatomic, strong) NSArray <YZETaskCenterListModel *>*daily_task_list;
@property (nonatomic, strong) QYCLA_ShareBaseModel *share;

@property (nonatomic, copy) NSString *exchange_rule;
@property (nonatomic, strong) NSArray <NSDictionary *>*exchange_star;

@end

@interface YZETaskCenterListModel : NSObject
@property (nonatomic, copy) NSString *task_id;
@property (nonatomic, copy) NSString *task_done_num;
@property (nonatomic, copy) NSString *task_finish_times;
@property (nonatomic, copy) NSString *reward_flg;
@property (nonatomic, copy) NSString *task_reward_score;
@property (nonatomic, copy) NSString *task_type;
@property (nonatomic, copy) NSString *task_flg;
@property (nonatomic, copy) NSString *task_name;
@end

NS_ASSUME_NONNULL_END
