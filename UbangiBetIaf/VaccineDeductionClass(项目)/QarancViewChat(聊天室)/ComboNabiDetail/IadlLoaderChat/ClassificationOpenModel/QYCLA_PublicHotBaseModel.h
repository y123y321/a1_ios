



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_PublicHeadlineModel;
@interface QYCLA_PublicHotBaseModel : NSObject

@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) NSString *top_msg_coin;
@property (nonatomic, strong) QYCLA_PublicHeadlineModel *top_msg;

@end



NS_ASSUME_NONNULL_END
