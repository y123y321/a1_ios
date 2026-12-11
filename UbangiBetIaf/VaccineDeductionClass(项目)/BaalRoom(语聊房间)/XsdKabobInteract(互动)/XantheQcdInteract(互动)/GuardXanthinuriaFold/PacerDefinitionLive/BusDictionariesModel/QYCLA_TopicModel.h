
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface WQWTopicCategoryModel : NSObject
@property(nonatomic, strong) NSString *room_topic_category_id;
@property(nonatomic, strong) NSString *room_topic_category_title;
@end

@interface QYCLA_TopicModel : NSObject

@property(nonatomic, strong) NSString *room_topic_id;
@property(nonatomic, strong) NSString *room_topic_content;
 @property(nonatomic, strong) NSString *selected;
@end

NS_ASSUME_NONNULL_END
