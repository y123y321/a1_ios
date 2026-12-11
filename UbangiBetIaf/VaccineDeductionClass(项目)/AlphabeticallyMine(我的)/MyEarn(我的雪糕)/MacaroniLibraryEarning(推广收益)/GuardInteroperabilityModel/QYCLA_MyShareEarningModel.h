



#import <Foundation/Foundation.h>

typedef NS_ENUM(NSInteger, YZEMyShareEarningType) {
    YZEMyShareEarningOther,
    YZEMyShareEarningWithdraw,
    YZEMyShareEarningRegist,
    YZEMyShareEarningRecharge,
    YZEMyShareEarningExchange,
    YZEMyShareEarningReturn
};

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyShareEarningModel : NSObject

@property (nonatomic, assign) YZEMyShareEarningType category_id;
@property (nonatomic, copy) NSString *cash;
@property (nonatomic, copy) NSString *category_name;
@property (nonatomic, copy) NSString *create_time;

@end

NS_ASSUME_NONNULL_END
