



typedef NS_ENUM(NSInteger, YZEMyEarningType) {
    YZEMyEarningOther,
    YZEMyEarningGift,
    YZEMyEarningShare,
    YZEMyEarningWithdraw
};

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyEarningModel : NSObject
@property (nonatomic, assign) YZEMyEarningType type;
@property (nonatomic, copy) NSString *imageName;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *subTitle;
@property (nonatomic, copy) void (^clickHandler)(NSIndexPath *indexPath);

@end

NS_ASSUME_NONNULL_END
