
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface YZEActivityModel : NSObject

@property (nonatomic ,copy)NSString * activity_name;
@property (nonatomic ,copy)NSString * activity_icon;
@property (nonatomic ,copy)NSString * activity_target_category_id;
@property (nonatomic ,copy)NSString * activity_in_list_img;
@property (nonatomic ,copy)NSString * activity_end_time;
@property (nonatomic ,copy)NSString * activity_share_url;
@property (nonatomic ,copy)NSString * activity_target_info;
@property (nonatomic ,copy)NSString * share_flg;
@property (nonatomic ,copy)NSString * activity_id;
@property (nonatomic ,copy)NSString * activity_category;
@property (nonatomic ,copy)NSString * activity_start_time;

@end


@interface QYCLA_ActivityView : UIView

- (void)qyFunc_setActivityDataWithArray:(NSArray *)array;

@end

NS_ASSUME_NONNULL_END
