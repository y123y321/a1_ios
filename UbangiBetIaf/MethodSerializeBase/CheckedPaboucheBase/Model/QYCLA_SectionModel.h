



#import <Foundation/Foundation.h>
#import "QYCLA_SettingBaseLayout.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SectionModel : NSObject
@property (nonatomic, strong) NSString *headTitle;
@property (nonatomic, strong) NSString *footTitle;
@property (nonatomic, assign) CGFloat headHeight;
@property (nonatomic, assign) CGFloat footHeight;
@property (nonatomic, strong) NSArray <QYCLA_SettingBaseLayout *>*items;
@end

NS_ASSUME_NONNULL_END
