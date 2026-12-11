



#import <Foundation/Foundation.h>
#import "QYCLA_ShareBaseModel.h"
NS_ASSUME_NONNULL_BEGIN
@class YZEMyShareRuleModel;
@interface QYCLA_MyShareModel : NSObject

@property (nonatomic, copy) NSString *activity_title;
@property (nonatomic, copy) NSString *user_cash;
@property (nonatomic, copy) NSString *user_invite_total;
@property (nonatomic, strong) QYCLA_ShareBaseModel *share;
@property (nonatomic, strong) NSArray <YZEMyShareRuleModel *>* rule;
@end


@interface YZEMyShareRuleModel : NSObject
@property (nonatomic, copy) NSString *content;
@end

NS_ASSUME_NONNULL_END
