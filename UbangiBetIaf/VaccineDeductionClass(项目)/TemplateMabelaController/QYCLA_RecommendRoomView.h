
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface WQWRecommendModel : NSObject
@property (nonatomic ,copy)NSString * user_gender;
@property (nonatomic ,copy)NSString * room_name;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * room_id;
@property (nonatomic ,copy)NSString * room_cover;
@end


@interface QYCLA_RecommendRoomView : UIView
@property(nonatomic, strong) NSArray *dataArray;
@end

NS_ASSUME_NONNULL_END
